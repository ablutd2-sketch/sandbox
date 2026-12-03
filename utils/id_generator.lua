-- Generator losowych identyfikatorow (np. do sesji lub testowych rekordow)
math.randomseed(os.time())

local function generateId(length)
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local id = {}

    for i = 1, length do
        local randIndex = math.random(1, #chars)
        id[i] = chars:sub(randIndex, randIndex)
    end

    return table.concat(id)
end

-- Szybki test w sandboxie
print("Krotkie ID (8 znakow):", generateId(8))
print("Token sesji (24 znaki):", "tok_" .. generateId(24))
