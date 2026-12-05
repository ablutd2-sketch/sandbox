-- Funkcje interpolacji i wygładzania wartości liczbowych
local Interpolator = {}

function Interpolator.clamp(val, minVal, maxVal)
    return math.max(minVal, math.min(maxVal, val))
end

function Interpolator.lerp(a, b, t)
    t = Interpolator.clamp(t, 0.0, 1.0)
    return a + (b - a) * t
end

function Interpolator.smoothstep(edge0, edge1, x)
    local t = Interpolator.clamp((x - edge0) / (edge1 - edge0), 0.0, 1.0)
    return t * t * (3.0 - 2.0 * t)
end

-- Szybki test w sandboxie
print("Lerp (0 -> 100, t=0.25): ", Interpolator.lerp(0, 100, 0.25))
print("Clamp (150, 0..100):      ", Interpolator.clamp(150, 0, 100))
print("Smoothstep (0..10, x=5):  ", Interpolator.smoothstep(0, 10, 5))
