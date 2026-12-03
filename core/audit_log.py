import json
from datetime import datetime, timezone

def create_audit_entry(actor: str, action: str, target: str, success: bool = True) -> str:
    entry = {
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "actor": actor,
        "action": action,
        "target": target,
        "status": "SUCCESS" if success else "FAILED"
    }
    return json.dumps(entry)

# Szybki test w sandboxie
logs = [
    create_audit_entry("przerail7", "CREATE_BRANCH", "feat/core-modules"),
    create_audit_entry("ablutd2-sketch", "MERGE_PR", "main"),
    create_audit_entry("system", "DELETE_PROTECTED", "main", success=False)
]

for line in logs:
    print(line)
