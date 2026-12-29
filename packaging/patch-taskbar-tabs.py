#!/usr/bin/env python3
"""Patch Zen's Taskbar Tabs runtime to reload the profile registry on demand.

External launchers such as zen-omarchy-webapp add a Taskbar Tab entry to a
profile while Zen may already be running. Firefox loads taskbartabs.json only
at startup, so the -taskbar-tab command line handler must reload it before
falling back to creating a random-ID duplicate.
"""

import subprocess
import sys
import tempfile
from pathlib import Path

FILES = (
    "TaskbarTabs.sys.mjs",
    "TaskbarTabsCmd.sys.mjs",
    "TaskbarTabsRegistry.sys.mjs",
)

PATCHES = (
    (
        "TaskbarTabsRegistry.sys.mjs",
        """  countTaskbarTabs() {
    return this.#taskbarTabs.length;
  }
""",
        """  countTaskbarTabs() {
    return this.#taskbarTabs.length;
  }

  /**
   * Waits for pending storage writes to finish.
   *
   * @returns {Promise<void>}
   */
  flush() {
    return this.#storage.flush();
  }
""",
    ),
    (
        "TaskbarTabsRegistry.sys.mjs",
        """  save(aRegistry) {
    this.#saveQueue = this.#saveQueue
""",
        """  /**
   * Resolves once every queued write has finished.
   *
   * @returns {Promise<void>}
   */
  flush() {
    return this.#saveQueue;
  }

  save(aRegistry) {
    this.#saveQueue = this.#saveQueue
""",
    ),
    (
        "TaskbarTabs.sys.mjs",
        """  async waitUntilReady() {
    await this.#ready;
  }

  async getTaskbarTab(...args) {
""",
        """  async waitUntilReady() {
    await this.#ready;
  }

  /**
   * Re-reads the profile registry from disk. External launchers can add a
   * Taskbar Tab while the browser is running; reloading makes that entry
   * visible to the command line handler.
   */
  async reloadRegistry() {
    await this.#ready;
    await this.#registry.flush();
    this.#registry = await initRegistry();
    this.#updateMetrics();
  }

  async getTaskbarTab(...args) {
""",
    ),
    (
        "TaskbarTabsCmd.sys.mjs",
        """  let taskbarTab;
  try {
    taskbarTab = await lazy.TaskbarTabs.getTaskbarTab(aContext.id);

    lazy.logConsole.debug(
      `Found Taskbar Tab matching the flag "-taskbar-tab ${aContext.id}"`
    );
  } catch (e) {
    lazy.logConsole.debug(
      `Taskbar Tab for ID ${aContext.id} doesn't exist, reconstructing it.`
    );

    if (!Object.hasOwn(aContext, "userContextId")) {
      lazy.logConsole.error(
        "Expected -container flag, but found none. Using the default container."
      );

      aContext.userContextId =
        Services.scriptSecurityManager.DEFAULT_USER_CONTEXT_ID;
    }

    ({ taskbarTab } = await lazy.TaskbarTabs.findOrCreateTaskbarTab(
      aContext.url,
      aContext.userContextId
    ));
  }
""",
        """  let taskbarTab;
  try {
    taskbarTab = await lazy.TaskbarTabs.getTaskbarTab(aContext.id);

    lazy.logConsole.debug(
      `Found Taskbar Tab matching the flag "-taskbar-tab ${aContext.id}"`
    );
  } catch (e) {
    // A launcher such as zen-omarchy-webapp can register a Taskbar Tab in the
    // profile while this browser is already running. Reload before treating
    // the ID as unknown, otherwise Firefox would create a random-ID duplicate.
    await lazy.TaskbarTabs.reloadRegistry();
    try {
      taskbarTab = await lazy.TaskbarTabs.getTaskbarTab(aContext.id);
      lazy.logConsole.debug(
        `Found Taskbar Tab matching the flag "-taskbar-tab ${aContext.id}" after reload`
      );
    } catch (reloadError) {
      lazy.logConsole.debug(
        `Taskbar Tab for ID ${aContext.id} doesn't exist, reconstructing it.`
      );

      if (!Object.hasOwn(aContext, "userContextId")) {
        lazy.logConsole.error(
          "Expected -container flag, but found none. Using the default container."
        );

        aContext.userContextId =
          Services.scriptSecurityManager.DEFAULT_USER_CONTEXT_ID;
      }

      ({ taskbarTab } = await lazy.TaskbarTabs.findOrCreateTaskbarTab(
        aContext.url,
        aContext.userContextId
      ));
    }
  }
""",
    ),
)


def patch(root: Path, name: str, old: str, new: str) -> None:
    path = root / name
    text = path.read_text(encoding="utf-8")
    if new in text:
        return
    if text.count(old) != 1:
        raise SystemExit(f"patch-taskbar-tabs: {name} anchor not found")
    path.write_text(text.replace(old, new), encoding="utf-8")


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: patch-taskbar-tabs.py <omni.ja>", file=sys.stderr)
        return 2
    jar = Path(sys.argv[1])
    if not jar.is_file():
        print(f"patch-taskbar-tabs: runtime archive not found: {jar}", file=sys.stderr)
        return 1
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        folder = root / "moz-src/browser/components/taskbartabs"
        folder.mkdir(parents=True)
        for name in FILES:
            member = f"moz-src/browser/components/taskbartabs/{name}"
            data = subprocess.check_output(["unzip", "-p", str(jar), member])
            (folder / name).write_bytes(data)
        for name, old, new in PATCHES:
            patch(folder, name, old, new)
        subprocess.run(
            [
                "zip",
                "-q",
                str(jar),
                *(f"moz-src/browser/components/taskbartabs/{name}" for name in FILES),
            ],
            cwd=root,
            check=True,
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
