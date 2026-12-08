# PROJECT ECLIPSE — Testing Checklist

Use this checklist during real Roblox Studio testing. Check an item only after performing the test and recording the result.

## Test session details

- Date:
- Roblox Studio version:
- Place / build tested:
- Device or emulator:
- Tester:
- Build or commit reference:

## Startup and basic stability

- [ ] The place opens without blocking errors.
- [ ] The player can join and spawn correctly.
- [ ] The camera behaves as expected.
- [ ] The player can move and interact with the experience.
- [ ] The Output window has been reviewed for errors and warnings.

## Controls and player systems

- [ ] Keyboard and mouse controls respond correctly.
- [ ] Mobile or gamepad controls are checked if supported.
- [ ] Movement transitions do not leave the character stuck.
- [ ] Ability inputs do not trigger unexpectedly.
- [ ] UI feedback matches the actual player state.

## World and missions

- [ ] Spawn points are reachable and safe.
- [ ] Important paths and doors work.
- [ ] Mission objectives can be understood.
- [ ] Interactions work at the intended distance.
- [ ] Respawning does not break progression.

## Performance and presentation

- [ ] A low-end device or suitable emulator has been considered.
- [ ] Large effects do not make the experience unusable.
- [ ] UI remains readable at supported resolutions.
- [ ] Audio and visual effects do not continue after they should stop.

## Results

Record each issue with reproduction steps, expected result, actual result, and severity. Do not mark the build as release-ready until critical issues have been addressed and the relevant tests repeated.
