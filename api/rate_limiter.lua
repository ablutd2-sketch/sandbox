-- Prosty licznik zapytan (Rate Limiter) dla jednego uzytkownika
local RateLimiter = {
    requests = {},
    maxRequests = 5,
    windowSeconds = 60
}

function RateLimiter:isAllowed(userId, currentTime)
    local user = self.requests[userId]

    if not user or (currentTime - user.startTime) >= self.windowSeconds then
        self.requests[userId] = { count = 1, startTime = currentTime }
        return true
    end

    if user.count < self.maxRequests then
        user.count = user.count + 1
        return true
    end

    return false
end

for i = 1, 7 do
    print("Zapytanie " .. i .. ":", RateLimiter:isAllowed("user_1", 1000 + i))
end
