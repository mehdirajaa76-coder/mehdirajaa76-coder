--!strict
-- Names are centralized here so UI hints and client input code can stay consistent.
-- Input should be read on the client; the server must validate resulting actions.

local InputBindings = {
    Sprint = "LeftShift",
    Crouch = "LeftControl",
    LightAttack = "MouseButton1",
    HeavyAttack = "MouseButton2",
    Interact = "E",
    AbilityOne = "Q",
    AbilityTwo = "R",
}

return table.freeze(InputBindings)
