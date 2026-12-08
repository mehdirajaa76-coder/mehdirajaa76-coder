--!strict
-- Store one cooldown timestamp per string key.

local Cooldown = {}
Cooldown.__index = Cooldown

export type CooldownManager = {
    _expiresAt: {[string]: number},
    IsReady: (self: CooldownManager, key: string, now: number?) -> boolean,
    Start: (self: CooldownManager, key: string, duration: number, now: number?) -> boolean,
    Remaining: (self: CooldownManager, key: string, now: number?) -> number,
    Clear: (self: CooldownManager, key: string) -> (),
}

function Cooldown.new(): CooldownManager
    return setmetatable({
        _expiresAt = {},
    }, Cooldown) :: any
end

function Cooldown.IsReady(self: CooldownManager, key: string, now: number?): boolean
    local currentTime = now or os.clock()
    return currentTime >= (self._expiresAt[key] or 0)
end

function Cooldown.Start(self: CooldownManager, key: string, duration: number, now: number?): boolean
    assert(duration >= 0, "duration must be non-negative")
    local currentTime = now or os.clock()

    if not self:IsReady(key, currentTime) then
        return false
    end

    self._expiresAt[key] = currentTime + duration
    return true
end

function Cooldown.Remaining(self: CooldownManager, key: string, now: number?): number
    local currentTime = now or os.clock()
    return math.max(0, (self._expiresAt[key] or 0) - currentTime)
end

function Cooldown.Clear(self: CooldownManager, key: string)
    self._expiresAt[key] = nil
end

return Cooldown
