-- Implementacja struktury danych Stos (LIFO - Last In, First Out)
local Stack = {}
Stack.__index = Stack

function Stack.new()
    return setmetatable({ items = {} }, Stack)
end

function Stack:push(value)
    table.insert(self.items, value)
end

function Stack:pop()
    return table.remove(self.items)
end

function Stack:peek()
    return self.items[#self.items]
end

-- Szybki test w sandboxie
local s = Stack.new()
s:push("Warstwa_1")
s:push("Warstwa_2")
s:push("Warstwa_3")

print("Na szczycie stosu:", s:peek())
print("Zdjeto ze stosu:  ", s:pop())
print("Teraz na szczycie:", s:peek())
