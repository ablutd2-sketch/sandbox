-- Implementacja struktury danych Kolejka (FIFO - First In, First Out)
local Queue = {}
Queue.__index = Queue

function Queue.new()
    return setmetatable({ items = {}, first = 1, last = 0 }, Queue)
end

function Queue:enqueue(value)
    self.last = self.last + 1
    self.items[self.last] = value
end

function Queue:dequeue()
    if self.first > self.last then
        return nil
    end
    local value = self.items[self.first]
    self.items[self.first] = nil
    self.first = self.first + 1
    return value
end

function Queue:size()
    return self.last - self.first + 1
end

-- Szybki test w sandboxie
local q = Queue.new()
q:enqueue("Zadanie_1: Synchronizacja")
q:enqueue("Zadanie_2: Walidacja")
q:enqueue("Zadanie_3: Zapis")

print("Rozmiar kolejki:", q:size())
print("Pobrano:", q:dequeue())
print("Pozostalo w kolejce:", q:size())
