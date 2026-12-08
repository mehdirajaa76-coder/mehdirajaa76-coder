# PROJECT ECLIPSE — Performance Guidelines

## Target
Maintain a responsive experience across a range of supported devices. Define measurable targets after establishing a representative test place and device set.

## Practical checks
- Profile before optimizing.
- Avoid unnecessary per-frame work.
- Disconnect event connections when no longer needed.
- Reuse effects carefully and clean them up.
- Keep remote communication purposeful and validated.
- Use streaming and sensible asset sizes for large environments.
- Test particle, lighting, and animation load on lower-end devices.

## Measurement log
For each test, record:
- Device and graphics settings.
- Scene and player count.
- Average and worst observed frame rate.
- Memory and network observations.
- Reproduction steps for any slowdown.

Do not claim performance improvements without measurements from repeatable tests.
