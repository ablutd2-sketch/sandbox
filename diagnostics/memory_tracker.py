class MemoryTracker:
    def __init__(self, limit_mb: int):
        self.limit_mb = limit_mb
        self.allocations: dict[str, float] = {}

    def allocate(self, module_name: str, size_mb: float) -> bool:
        current_total = sum(self.allocations.values())
        if current_total + size_mb > self.limit_mb:
            return False
        self.allocations[module_name] = self.allocations.get(module_name, 0.0) + size_mb
        return True

    def report(self) -> str:
        used = sum(self.allocations.values())
        percent = (used / self.limit_mb) * 100
        return f"Zuzycie pamieci: {used:.1f} / {self.limit_mb} MB ({percent:.1f}%)"

# Szybki test w sandboxie
tracker = MemoryTracker(limit_mb=512)
print("Alokacja cache (128 MB):", tracker.allocate("storage/lru_cache", 128.0))
print("Alokacja puli (256 MB): ", tracker.allocate("src/thread_pool", 256.0))
print("Alokacja bufora (200 MB):", tracker.allocate("core/ring_buffer", 200.0))
print(tracker.report())
