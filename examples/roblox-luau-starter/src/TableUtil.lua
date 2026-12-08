--!strict
local TableUtil = {}

function TableUtil.ShallowCopy<T>(source: {[any]: T}): {[any]: T}
    local result = {}
    for key, value in pairs(source) do
        result[key] = value
    end
    return result
end

function TableUtil.Contains<T>(source: {T}, target: T): boolean
    for _, value in ipairs(source) do
        if value == target then
            return true
        end
    end
    return false
end

function TableUtil.Count(source: {[any]: any}): number
    local count = 0
    for _ in pairs(source) do
        count += 1
    end
    return count
end

return table.freeze(TableUtil)
