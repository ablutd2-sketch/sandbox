from datetime import datetime, timezone

def evaluate_health(services: dict[str, bool]) -> dict:
    all_healthy = all(services.values())
    degraded = [name for name, ok in services.items() if not ok]

    return {
        "status": "HEALTHY" if all_healthy else "DEGRADED",
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "total_services": len(services),
        "issues": degraded
    }

# Szybki test w sandboxie
system_state = {
    "api_gateway": True,
    "discord_webhook": True,
    "cache_engine": True,
    "worker_pool": False
}

print(evaluate_health(system_state))
