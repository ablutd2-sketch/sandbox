from pathlib import PurePosixPath

CATEGORY_MAP = {
    ".cpp": "C++ Source",
    ".c": "C Source",
    ".py": "Python Script",
    ".lua": "Lua Script",
    ".rb": "Ruby Script",
    ".jsx": "React Component",
    ".hlsl": "Shader"
}

def inspect_path(raw_path: str) -> dict:
    p = PurePosixPath(raw_path)
    return {
        "file": p.name,
        "folder": str(p.parent),
        "extension": p.suffix,
        "category": CATEGORY_MAP.get(p.suffix, "Other")
    }

# Szybki test w sandboxie
samples = ["storage/kv_store.cpp", "ui/StatusCard.jsx", "shaders/scanline.hlsl"]
for item in samples:
    print(inspect_path(item))
