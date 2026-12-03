-- Prosty router komend dla bota tekstowego
local Commands = {}

Commands["ping"] = function(args)
    return "Pong! Bot dziala poprawnie."
end

Commands["roll"] = function(args)
    local max = tonumber(args[1]) or 100
    math.randomseed(os.time())
    return "Wylosowano: " .. tostring(math.random(1, max))
end

Commands["help"] = function(args)
    return "Dostepne komendy: !ping, !roll [max], !help"
end

-- Funkcja parsujaca wiadomosc uzytkownika
local function handleMessage(message)
    if message:sub(1, 1) ~= "!" then return nil end

    local parts = {}
    for word in message:sub(2):gmatch("%S+") do
        table.insert(parts, word)
    end

    local cmdName = parts[1]
    table.remove(parts, 1)

    if Commands[cmdName] then
        return Commands[cmdName](parts)
    else
        return "Nieznana komenda: !" .. tostring(cmdName)
    end
end

-- Test w sandboxie
print(handleMessage("!ping"))
print(handleMessage("!roll 20"))
print(handleMessage("!nie_ma_takiej"))
