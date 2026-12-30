#!/usr/bin/env python3
"""Add Zen Omarchy web-app actions to Zen's command palette.

Zen's command palette is powered by modules/ZenUBGlobalActions.sys.mjs in
browser/omni.ja. The actions call the browser-side helpers defined in
omarchy-shortcuts.js; the English labels live in zen-command-palette.ftl with
an in-module fallback so other locales still show readable action names.
"""

import subprocess
import sys
import tempfile
from pathlib import Path

MODULE = "modules/ZenUBGlobalActions.sys.mjs"
FTL = "localization/en-US/browser/zen-command-palette.ftl"

ACTIONS_ANCHOR = """  {
    l10nId: "zen-action-print",
    command: "cmd_print",
    icon: "chrome://browser/skin/zen-icons/print.svg",
    isAvailable: window => {
      return isNotEmptyTab(window);
    },
  },
];
"""

ACTIONS_PATCH = """  {
    l10nId: "zen-action-print",
    command: "cmd_print",
    icon: "chrome://browser/skin/zen-icons/print.svg",
    isAvailable: window => {
      return isNotEmptyTab(window);
    },
  },
  {
    l10nId: "zen-action-install-omarchy-webapp",
    command: window => window.omarchyInstallCurrentWebApp?.(),
    icon: "chrome://browser/skin/zen-icons/plus.svg",
    isAvailable: window => {
      const uri = window.gBrowser?.currentURI;
      return !!uri && (uri.schemeIs("http") || uri.schemeIs("https"));
    },
  },
  {
    l10nId: "zen-action-manage-omarchy-webapps",
    command: window => window.omarchyOpenWebAppManager?.(),
    icon: "chrome://browser/skin/zen-icons/extension.svg",
  },
];
"""

LABEL_ANCHOR = """const labels = new Map();
"""

LABEL_PATCH = """const labels = new Map();

const fallbackActionLabels = {
  "zen-action-install-omarchy-webapp": "Install as Omarchy Web App",
  "zen-action-manage-omarchy-webapps": "Manage Omarchy Web Apps",
};
"""

RETURN_ANCHOR = """  return label;
}

export const globalActions = globalActionsTemplate.map(action => ({
"""

RETURN_PATCH = """  return label || fallbackActionLabels[l10nId] || "";
}

export const globalActions = globalActionsTemplate.map(action => ({
"""

FTL_ADDITION = """

zen-action-install-omarchy-webapp = Install as Omarchy Web App
zen-action-manage-omarchy-webapps = Manage Omarchy Web Apps
"""


def patch_text(text, old, new, label):
    if new in text:
        return text
    if text.count(old) != 1:
        raise SystemExit(f"patch-command-palette: {label} anchor not found")
    return text.replace(old, new, 1)


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: patch-command-palette.py <browser/omni.ja>", file=sys.stderr)
        return 2
    jar = Path(sys.argv[1])
    if not jar.is_file():
        print(f"patch-command-palette: runtime archive not found: {jar}", file=sys.stderr)
        return 1
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        for member in (MODULE, FTL):
            target = root / member
            target.parent.mkdir(parents=True, exist_ok=True)
            data = subprocess.check_output(["unzip", "-p", str(jar), member])
            target.write_bytes(data)

        module_path = root / MODULE
        module = module_path.read_text(encoding="utf-8")
        module = patch_text(module, ACTIONS_ANCHOR, ACTIONS_PATCH, "actions")
        module = patch_text(module, LABEL_ANCHOR, LABEL_PATCH, "fallback labels")
        module = patch_text(module, RETURN_ANCHOR, RETURN_PATCH, "label return")
        module_path.write_text(module, encoding="utf-8")

        ftl_path = root / FTL
        ftl = ftl_path.read_text(encoding="utf-8")
        for key in (
            "zen-action-install-omarchy-webapp",
            "zen-action-manage-omarchy-webapps",
        ):
            if f"{key} =" not in ftl:
                ftl += f"{key} = " + (
                    "Install as Omarchy Web App"
                    if key.endswith("webapp")
                    else "Manage Omarchy Web Apps"
                ) + "\n"
        ftl_path.write_text(ftl, encoding="utf-8")

        subprocess.run(
            ["zip", "-q", str(jar), MODULE, FTL],
            cwd=root,
            check=True,
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
