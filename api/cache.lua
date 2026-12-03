-- Prosty system Cache z czasem wygasania (TTL) dla odpowiedzi API
local ApiCache = {
    store = {},
    defaultTtl = 30 -- czas zycia wpisu w sekundach
}

function ApiCache:set(key, data, currentTime, ttl)
    self.store[key] = {
        data = data,
        expiresAt = currentTime + (ttl or self.defaultTtl)
    }
end

function ApiCache:get(key, currentTime)
    local entry = self.store[key]
    if not entry then
        return nil, "MISS (brak w cache)"
    end

    if currentTime > entry.expiresAt then
        self.store[key] = nil
        return nil, "EXPIRED (wygaslo)"
    end

    return entry.data, "HIT (pobrano z cache)"
end

-- Szybki test w sandboxie
ApiCache:set("/users/101", "{ name: 'admin_dev' }", 1000, 60)

print(ApiCache:get("/users/101", 1020)) -- HIT
print(ApiCache:get("/users/101", 1070)) -- EXPIRED
