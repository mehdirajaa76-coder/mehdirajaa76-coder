# PROJECT ECLIPSE — NPC Behavior Plan

## NPC categories
- Residents: ambient activity and optional dialogue.
- Quest characters: mission information and progression.
- Vendors: clearly described services and transactions.
- Enemies: encounter behavior with readable states.
- Allies: contextual support and story interactions.

## Suggested behavior states
Idle → Observe → Navigate → Interact → React → Return to Idle.

Enemy behavior may use additional states such as Alert, Approach, Defend, Attack, Recover, and Retreat. Transitions should be driven by validated game state and clear conditions.

## Quality principles
- Avoid characters becoming permanently stuck.
- Handle missing paths and interrupted interactions.
- Keep navigation and decision updates efficient.
- Make behavior legible to players.
- Test crowded scenes and simultaneous NPC activity.

All states above are proposed design guidance until implemented and tested in Roblox Studio.
