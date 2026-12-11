import difflib

def summarize_diff(old_text: str, new_text: str) -> None:
    old_lines = old_text.splitlines()
    new_lines = new_text.splitlines()

    diff = list(difflib.unified_diff(old_lines, new_lines, fromfile="v1.2.1", tofile="v1.3.0", lineterm=""))
    if not diff:
        print("Brak roznic miedzy wersjami.")
        return

    for line in diff:
        print(line)

# Szybki test w sandboxie
v_old = "app=Sandbox\nversion=1.2.1\nmodules=12"
v_new = "app=Sandbox\nversion=1.3.0\nmodules=16\nci=enabled"

summarize_diff(v_old, v_new)
