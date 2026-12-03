# Prosty system zdarzen (Event Bus)
class EventBus:
    def __init__(self):
        self.listeners = {}

    def subscribe(self, event_name: str, callback):
        self.listeners.setdefault(event_name, []).append(callback)

    def emit(self, event_name: str, data=None):
        for callback in self.listeners.get(event_name, []):
            callback(data)

# Szybki test w sandboxie
bus = EventBus()

bus.subscribe("new_commit", lambda user: print(f"[LOG] Nowy commit od: {user}"))
bus.subscribe("new_commit", lambda user: print(f"[DISCORD] Wysylam powiadomienie dla {user}!"))

bus.emit("new_commit", "przerail7")
