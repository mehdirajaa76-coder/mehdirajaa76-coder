# Roblox Luau Starter Kit

A small, dependency-free collection of example modules for Roblox projects.

## Contents

- `src/GameConfig.lua` — centralized, editable gameplay defaults.
- `src/Cooldown.lua` — per-key cooldown tracking.
- `src/RateLimiter.lua` — simple server-side request throttling.
- `src/MathUtil.lua` — common numeric helpers.
- `src/TableUtil.lua` — safe table-copy and lookup helpers.
- `src/InputBindings.lua` — shared keyboard binding names.
- `src/PlayerDataSchema.lua` — default player data and schema version.
- `src/Validation.lua` — basic type and range validation.
- `tests/ModuleTests.lua` — lightweight manual assertions.

## Use in Roblox Studio

These are source examples stored in GitHub. They are **not automatically installed** in a Roblox place. Create matching ModuleScripts in Studio, paste the corresponding source, and require them from the appropriate server or client scripts.

Keep authority-sensitive checks (currency, damage, inventory, rewards, cooldown enforcement) on the server. Treat every client request as untrusted input. Persist player data with Roblox DataStoreService from server-side code and handle failures.

## Running the checks

The test file is a standalone Luau script intended to run in a Luau environment. It uses assertions and does not require live Roblox services.
