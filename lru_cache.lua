-- Prosty bufor LRU (Least Recently Used) o stalym limicie pojemnosci
local LRUCache = {}
LRUCache.__index = LRUCache

function LRUCache.new(capacity)
    return setmetatable({
        capacity = capacity,
        order = {},
        values = {}
    }, LRUCache)
end

function LRUCache:put(key, value)
    if not self.values[key] and #self.order >= self.capacity then
        local oldest = table.remove(self.order, 1)
        self.values[oldest] = nil
        print("[LRU] Usunieto najstarszy klucz:", oldest)
    end
    self.values[key] = value
    table.insert(self.order, key)
end

function LRUCache:get(key)
    return self.values[key]
end

-- Szybki test w sandboxie
local cache = LRUCache.new(2)
cache:put("plik_A", 1024)
cache:put("plik_B", 2048)
cache:put("plik_C", 4096) -- Wypycha plik_A

print("Czy plik_A nadal jest?", tostring(cache:get("plik_A")))
print("Rozmiar plik_C:      ", cache:get("plik_C"))
