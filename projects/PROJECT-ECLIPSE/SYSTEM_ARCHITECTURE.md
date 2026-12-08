# PROJECT ECLIPSE — System Architecture Notes

This is a proposed high-level architecture for planning. It is not a description of verified existing scripts.

## Suggested system boundaries

- **Player:** character state, movement, input, respawn.
- **Abilities:** ability definitions, cooldown rules, validation, feedback.
- **Combat:** damage rules, hit validation, enemy encounters.
- **NPC:** interaction, dialogue, navigation, behavior state.
- **Quest:** objectives, progress, rewards, persistence.
- **World:** districts, spawn locations, interactable objects.
- **UI:** HUD, menus, notifications, accessibility settings.
- **Environment:** lighting, weather, ambient audio.
- **Persistence:** validated player progress and settings.

## Roblox security principles

- The server must validate important gameplay actions and rewards.
- The client should request actions, not decide authoritative outcomes.
- Never trust client-supplied currency, damage, inventory, or quest completion.
- Validate remote event arguments and apply rate limits.
- Keep secrets and private credentials out of source control.

## Implementation sequence

Start with one small vertical slice. Add a system only when its interfaces, ownership, failure cases, and tests are understood.
