from pathlib import Path
import platform

def get_version_info() -> dict:
    version_file = Path("VERSION")
    version = version_file.read_text(encoding="utf-8").strip() if version_file.exists() else "1.2.0"

    return {
        "project": "Sandbox",
        "version": version,
        "python": platform.python_version(),
        "os": platform.system(),
        "maintainers": ["ablutd2-sketch", "przerail7"]
    }

if __name__ == "__main__":
    info = get_version_info()
    print(f"=== {info['project']} v{info['version']} ===")
    print(f"Srodowisko: Python {info['python']} ({info['os']})")
    print(f"Autorzy:    {', '.join(info['maintainers'])}")
