--!strict
local MathUtil = {}

function MathUtil.Clamp(value: number, minimum: number, maximum: number): number
    assert(minimum <= maximum, "minimum must not exceed maximum")
    return math.max(minimum, math.min(maximum, value))
end

function MathUtil.Lerp(from: number, to: number, alpha: number): number
    local t = MathUtil.Clamp(alpha, 0, 1)
    return from + (to - from) * t
end

function MathUtil.Round(value: number, decimalPlaces: number?): number
    local places = decimalPlaces or 0
    local factor = 10 ^ places
    return math.floor(value * factor + 0.5) / factor
end

return table.freeze(MathUtil)
