-- Prosty profiler zliczajacy wywolania i czas pracy wybranych funkcji
local Profiler = { stats = {} }

function Profiler.measure(name, fn, ...)
    local t0 = os.clock()
    local result = fn(...)
    local dt = (os.clock() - t0) * 1000

    local entry = Profiler.stats[name] or { calls = 0, totalMs = 0 }
    entry.calls = entry.calls + 1
    entry.totalMs = entry.totalMs + dt
    Profiler.stats[name] = entry

    return result
end

function Profiler.summary()
    print("=== RAPORT PROFILERA (LUA) ===")
    for name, s in pairs(Profiler.stats) do
        print(string.format("%-20s | Wywolania: %d | Czas laczny: %.3f ms", name, s.calls, s.totalMs))
    end
end

-- Szybki test w sandboxie
local function heavyLoop(n)
    local sum = 0
    for i = 1, n do sum = sum + i end
    return sum
end

Profiler.measure("heavyLoop", heavyLoop, 100000)
Profiler.measure("heavyLoop", heavyLoop, 250000)
Profiler.summary()
