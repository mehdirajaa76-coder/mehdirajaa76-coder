--!strict
-- A small token-bucket limiter. Create and use it on the server.
-- This is a throttle, not a substitute for validating the requested action.

local RateLimiter = {}
RateLimiter.__index = RateLimiter

type Bucket = {
    tokens: number,
    updatedAt: number,
}

export type Limiter = {
    _capacity: number,
    _refillPerSecond: number,
    _buckets: {[string]: Bucket},
    Allow: (self: Limiter, key: string, cost: number?, now: number?) -> boolean,
    Forget: (self: Limiter, key: string) -> (),
}

function RateLimiter.new(capacity: number, refillPerSecond: number): Limiter
    assert(capacity > 0, "capacity must be positive")
    assert(refillPerSecond >= 0, "refillPerSecond must be non-negative")

    return setmetatable({
        _capacity = capacity,
        _refillPerSecond = refillPerSecond,
        _buckets = {},
    }, RateLimiter) :: any
end

function RateLimiter.Allow(self: Limiter, key: string, cost: number?, now: number?): boolean
    local requestedCost = cost or 1
    assert(requestedCost > 0, "cost must be positive")
    if requestedCost > self._capacity then
        return false
    end

    local currentTime = now or os.clock()
    local bucket = self._buckets[key]

    if bucket == nil then
        bucket = { tokens = self._capacity, updatedAt = currentTime }
        self._buckets[key] = bucket
    end

    local elapsed = math.max(0, currentTime - bucket.updatedAt)
    bucket.tokens = math.min(self._capacity, bucket.tokens + elapsed * self._refillPerSecond)
    bucket.updatedAt = currentTime

    if bucket.tokens < requestedCost then
        return false
    end

    bucket.tokens -= requestedCost
    return true
end

function RateLimiter.Forget(self: Limiter, key: string)
    self._buckets[key] = nil
end

return RateLimiter
