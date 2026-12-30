#!/usr/bin/env python3
"""Offline smoke tests for Zen Omarchy helpers and theme rendering."""
from __future__ import annotations

import json
import os
import runpy
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
WEBAPP = runpy.run_path(str(REPO / "bin/zen-omarchy-webapp"))


class WebAppTests(unittest.TestCase):
    def test_url_normalization_requires_http(self):
        normalize = WEBAPP["normalize_url"]
        self.assertEqual(normalize("example.com"), "https://example.com")
        self.assertEqual(normalize("http://localhost:3000/app"), "http://localhost:3000/app")
        for invalid in ("", "javascript:alert(1)", "file:///etc/passwd", "https://a b"):
            with self.assertRaises(ValueError):
                normalize(invalid)

    def test_url_scope_checks_path_and_port(self):
        in_scope = WEBAPP["url_in_scope"]
        self.assertTrue(in_scope("https://example.com/app/page", "https://example.com/app"))
        self.assertTrue(in_scope("http://example.com/", "https://example.com"))
        self.assertFalse(in_scope("https://example.com/application", "https://example.com/app"))
        self.assertTrue(in_scope("http://localhost:3000/app/x", "http://localhost:3000/app"))
        self.assertFalse(in_scope("http://localhost:3001/app/x", "http://localhost:3000/app"))
        self.assertFalse(in_scope("https://example.com/app/x", "https://other.example/app"))

    def test_desktop_entry_round_trip(self):
        with tempfile.TemporaryDirectory() as tmp:
            old_data_home = os.environ.get("XDG_DATA_HOME")
            os.environ["XDG_DATA_HOME"] = tmp
            try:
                url = "https://example.com/app/path?q=%20a&x=1"
                path = WEBAPP["write_desktop_entry"](
                    "My App", url, "my-app", "chrome-example.com__app-Default"
                )
                entry = WEBAPP["parse_desktop"](path)
                self.assertEqual(entry["name"], "My App")
                self.assertEqual(entry["url"], url)
                self.assertEqual(entry["startup_wm_class"], "chrome-example.com__app-Default")
                self.assertTrue(entry["managed"])
                self.assertEqual(entry["icon"], "my-app")
            finally:
                if old_data_home is None:
                    os.environ.pop("XDG_DATA_HOME", None)
                else:
                    os.environ["XDG_DATA_HOME"] = old_data_home


    def test_install_and_remove_cli(self):
        with tempfile.TemporaryDirectory() as tmp:
            home = Path(tmp) / "home"
            profile = home / ".config/zen/test.Default"
            profile.mkdir(parents=True)
            (profile / "times.json").write_text("{}", encoding="utf-8")
            icon = Path(tmp) / "app.svg"
            icon.write_text(
                '<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64">'
                '<rect width="64" height="64" fill="#123456"/></svg>',
                encoding="utf-8",
            )
            env = os.environ.copy()
            env.update(
                HOME=str(home),
                XDG_CONFIG_HOME=str(home / ".config"),
                XDG_DATA_HOME=str(home / ".local/share"),
                XDG_STATE_HOME=str(home / ".local/state"),
                ZEN_OMARCHY_NOTIFY="0",
            )
            command = [sys.executable, str(REPO / "bin/zen-omarchy-webapp")]
            install = subprocess.run(
                command
                + ["install", "https://example.com/app", "--name", "Test App", "--icon", str(icon), "--json"],
                env=env,
                text=True,
                capture_output=True,
            )
            self.assertEqual(install.returncode, 0, install.stderr)
            installed = json.loads(install.stdout)
            self.assertTrue(installed["ok"])
            self.assertEqual(installed["name"], "Test App")
            self.assertTrue(Path(installed["desktop"]).is_file())

            registry = json.loads(
                (profile / "taskbartabs/taskbartabs.json").read_text(encoding="utf-8")
            )
            self.assertEqual(registry["taskbarTabs"][0]["startUrl"], "https://example.com/app")
            self.assertTrue(
                (home / ".local/share/icons/hicolor/scalable/apps/test-app.svg").is_file()
            )

            route = subprocess.run(
                command + ["route", "--print-only", "https://example.com/app/page"],
                env=env,
                text=True,
                capture_output=True,
            )
            self.assertEqual(route.returncode, 0, route.stderr)
            self.assertEqual(json.loads(route.stdout)["name"], "Test App")

            outside = subprocess.run(
                command + ["route", "--print-only", "https://example.com/other"],
                env=env,
                text=True,
                capture_output=True,
            )
            self.assertEqual(outside.returncode, 1)

            remove = subprocess.run(
                command + ["remove", "Test App", "--json"],
                env=env,
                text=True,
                capture_output=True,
            )
            self.assertEqual(remove.returncode, 0, remove.stderr)
            self.assertFalse(Path(installed["desktop"]).exists())
            registry = json.loads(
                (profile / "taskbartabs/taskbartabs.json").read_text(encoding="utf-8")
            )
            self.assertEqual(registry["taskbarTabs"], [])

    def test_manifest_icon_prefers_png_with_size(self):
        parse_size = WEBAPP["parse_icon_size"]
        self.assertEqual(parse_size({"sizes": "128x128 32x32"}), 128)
        self.assertEqual(parse_size({"sizes": "any"}), 0)


class ThemeTests(unittest.TestCase):
    def test_renderer_outputs_complete_css(self):
        with tempfile.TemporaryDirectory() as tmp:
            home = Path(tmp)
            state = home / ".local/state/omarchy/current/theme"
            state.mkdir(parents=True)
            (state / "colors.toml").write_text('background = "#120d0a"\n', encoding="utf-8")
            (state / "shell.toml").write_text("", encoding="utf-8")
            themed = home / ".config/omarchy/themed"
            themed.mkdir(parents=True)
            for name in ("zen-userchrome.css.tpl", "zen-usercontent.css.tpl"):
                shutil.copy(REPO / "share" / name, themed / name)

            bin_dir = home / "bin"
            bin_dir.mkdir()
            fixture = REPO / "tests/fixtures/colors.tsv"
            color_cmd = bin_dir / "omarchy-theme-color"
            color_cmd.write_text(f'#!/bin/sh\ncat "{fixture}"\n', encoding="utf-8")
            color_cmd.chmod(0o755)
            match_cmd = bin_dir / "fc-match"
            match_cmd.write_text("#!/bin/sh\nprintf 'Test Mono\\n'\n", encoding="utf-8")
            match_cmd.chmod(0o755)

            env = os.environ.copy()
            env.pop("HYPRLAND_INSTANCE_SIGNATURE", None)
            env["HOME"] = tmp
            env["XDG_CONFIG_HOME"] = str(home / ".config")
            env["XDG_STATE_HOME"] = str(home / ".local/state")
            env["PATH"] = f"{bin_dir}:{env.get('PATH', '/usr/bin:/bin')}"
            result = subprocess.run(
                [sys.executable, str(REPO / "bin/zen-omarchy-theme")],
                env=env,
                text=True,
                capture_output=True,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            chrome = (state / "zen-userchrome.css").read_text(encoding="utf-8")
            content = (state / "zen-usercontent.css").read_text(encoding="utf-8")
            self.assertNotIn("{{", chrome)
            self.assertNotIn("{{", content)
            self.assertIn("#120d0a", chrome)
            self.assertIn("Test Mono", chrome)
            self.assertIn("omarchy-remote:newtab:start", content)

    def test_policies_json_is_valid(self):
        policies = json.loads((REPO / "packaging/policies.json").read_text(encoding="utf-8"))
        self.assertTrue(policies["policies"]["EnableTrackingProtection"]["Value"])
        self.assertFalse(policies["policies"]["EnableTrackingProtection"]["Locked"])


if __name__ == "__main__":
    unittest.main(verbosity=2)
