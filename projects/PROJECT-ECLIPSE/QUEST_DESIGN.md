# PROJECT ECLIPSE — Quest Design Guide

## Quest structure
Each quest should define:
- Unique identifier.
- Title and short description.
- Start conditions.
- Ordered or optional objectives.
- Completion conditions.
- Reward definition.
- Failure, cancellation, and restart behavior.
- Dialogue and location references.

## Objective types
- Reach a location.
- Interact with a character or object.
- Collect a specified objective item.
- Complete an encounter.
- Deliver or report information.

## Player experience
Keep objectives specific and visible. Explain changes when a quest updates. Avoid losing progress silently.

## Testing
- [ ] Start conditions work.
- [ ] Objectives update in the correct order.
- [ ] Repeated interactions do not duplicate rewards.
- [ ] Disconnect and rejoin behavior is defined.
- [ ] Rewards are validated by the server.
- [ ] Completion and replay behavior are clear.
