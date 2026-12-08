--!strict
-- Manual smoke tests. Run in a Luau environment after adjusting module paths
-- to match the folder structure used by your test runner.

local MathUtil = require(script.Parent.Parent.src.MathUtil)
local TableUtil = require(script.Parent.Parent.src.TableUtil)
local Validation = require(script.Parent.Parent.src.Validation)
local Cooldown = require(script.Parent.Parent.src.Cooldown)
local RateLimiter = require(script.Parent.Parent.src.RateLimiter)
local PlayerDataSchema = require(script.Parent.Parent.src.PlayerDataSchema)

assert(MathUtil.Clamp(12, 0, 10) == 10)
assert(MathUtil.Lerp(0, 10, 0.5) == 5)
assert(MathUtil.Round(3.14159, 2) == 3.14)

assert(TableUtil.Contains({"a", "b"}, "b"))
assert(not TableUtil.Contains({"a", "b"}, "c"))
assert(TableUtil.Count({a = 1, b = 2}) == 2)

assert(Validation.IsFiniteNumber(5))
assert(not Validation.IsFiniteNumber(math.huge))
assert(Validation.IsIntegerInRange(3, 1, 5))
assert(not Validation.IsIntegerInRange(3.5, 1, 5))
assert(Validation.IsNonEmptyString("quest-01", 20))

local cooldown = Cooldown.new()
assert(cooldown:Start("dash", 2, 10))
assert(not cooldown:IsReady("dash", 11))
assert(cooldown:Remaining("dash", 11) == 1)
assert(cooldown:IsReady("dash", 12))

local limiter = RateLimiter.new(2, 1)
assert(limiter:Allow("player-1", 1, 0))
assert(limiter:Allow("player-1", 1, 0))
assert(not limiter:Allow("player-1", 1, 0))
assert(limiter:Allow("player-1", 1, 1))

local defaultData = PlayerDataSchema.CreateDefault()
assert(PlayerDataSchema.IsValid(defaultData))
defaultData.Credits = -1
assert(not PlayerDataSchema.IsValid(defaultData))

print("Roblox Luau starter-kit smoke tests passed.")
