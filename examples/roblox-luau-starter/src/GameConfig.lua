--!strict
-- Centralized defaults for the PROJECT ECLIPSE prototype.
-- Tune these values during playtesting; validate important actions on the server.

local GameConfig = {
    SchemaVersion = 1,

    Movement = {
        WalkSpeed = 16,
        SprintSpeed = 24,
        CrouchSpeed = 8,
    },

    Energy = {
        Maximum = 100,
        RegenerationPerSecond = 8,
    },

    Combat = {
        LightAttackCooldown = 0.45,
        HeavyAttackCooldown = 1.2,
    },
}

return table.freeze(GameConfig)
