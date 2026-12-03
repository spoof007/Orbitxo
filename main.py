"""Orbit application entry point.

Keep this file small: its only jobs are loading settings, creating Qt,
applying the theme, and showing the dashboard.
"""

import json
import re
import sys
from pathlib import Path

from PySide6.QtWidgets import QApplication

from interface.dashboard import Dashboard
from interface.theme import build_stylesheet


PROJECT_DIRECTORY = Path(__file__).resolve().parent


def load_settings() -> dict:
    """Read the easy-to-edit settings file and return it as a dictionary."""
    settings_path = PROJECT_DIRECTORY / "settings.json"
    with settings_path.open("r", encoding="utf-8") as settings_file:
        if settings_path.stat().st_size > 16384:
            raise ValueError('settings.json exceeds 16 KiB')
        settings = json.load(settings_file)
    for key in ('primary_color', 'secondary_color', 'background_color', 'panel_color', 'alert_color'):
        if not isinstance(settings.get(key), str) or not re.fullmatch(r'#[0-9a-fA-F]{6}', settings[key]):
            raise ValueError(f'{key} must be a six-digit hex color')
    if type(settings.get('maximum_rows')) is not int or not 100 <= settings['maximum_rows'] <= 10000:
        raise ValueError('maximum_rows must be an integer from 100 to 10000')
    return settings


# Create the Qt application, apply the theme, then enter the event loop.
def main() -> int:
    settings = load_settings()
    app = QApplication(sys.argv)
    app.setApplicationName(settings["app_name"])
    app.setStyleSheet(build_stylesheet(settings))

    window = Dashboard(settings)
    window.show()
    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())

