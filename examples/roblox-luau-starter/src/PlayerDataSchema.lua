--!strict
-- Data template only. Actual saving/loading must be implemented on the server
-- with DataStoreService, retries, pcall, and schema migration.

local PlayerDataSchema = {}

PlayerDataSchema.Version = 1

function PlayerDataSchema.CreateDefault()
    return {
        SchemaVersion = PlayerDataSchema.Version,
        Level = 1,
        Experience = 0,
        Credits = 0,
        UnlockedAbilities = {},
        CompletedQuests = {},
        Settings = {
            MusicEnabled = true,
            EffectsEnabled = true,
        },
    }
end

function PlayerDataSchema.IsValid(data: any): boolean
    if type(data) ~= "table" then
        return false
    end

    if data.SchemaVersion ~= PlayerDataSchema.Version then
        return false
    end

    if type(data.Level) ~= "number" or data.Level < 1 then
        return false
    end

    if type(data.Experience) ~= "number" or data.Experience < 0 then
        return false
    end

    if type(data.Credits) ~= "number" or data.Credits < 0 then
        return false
    end

    return type(data.UnlockedAbilities) == "table"
        and type(data.CompletedQuests) == "table"
        and type(data.Settings) == "table"
end

return PlayerDataSchema
