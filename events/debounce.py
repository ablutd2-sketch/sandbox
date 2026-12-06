class Debouncer:
    def __init__(self, cooldown_ms: int):
        self.cooldown_ms = cooldown_ms
        self.last_triggered: dict[str, int] = {}

    def should_trigger(self, event_key: str, current_time_ms: int) -> bool:
        last_time = self.last_triggered.get(event_key)
        if last_time is None or (current_time_ms - last_time) >= self.cooldown_ms:
            self.last_triggered[event_key] = current_time_ms
            return True
        return False

# Szybki test w sandboxie
debouncer = Debouncer(cooldown_ms=500)
timestamps = [1000, 1200, 1450, 1600, 2200]

for ts in timestamps:
    allowed = debouncer.should_trigger("sync_repo", ts)
    print(f"Czas {ts}ms -> Wykonac? {allowed}")
