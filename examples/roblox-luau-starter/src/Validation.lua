--!strict
-- Use these checks on the server before processing client-provided values.

local Validation = {}

function Validation.IsFiniteNumber(value: any): boolean
    return type(value) == "number"
        and value == value
        and value ~= math.huge
        and value ~= -math.huge
end

function Validation.IsIntegerInRange(value: any, minimum: number, maximum: number): boolean
    return Validation.IsFiniteNumber(value)
        and value % 1 == 0
        and value >= minimum
        and value <= maximum
end

function Validation.IsNonEmptyString(value: any, maximumLength: number): boolean
    return type(value) == "string"
        and #value > 0
        and #value <= maximumLength
end

return table.freeze(Validation)
