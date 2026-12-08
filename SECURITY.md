# Security Policy

## Scope
This repository currently contains public project documentation. If code or game systems are added later, report security concerns responsibly.

## Reporting
Do not publish exploitable details, passwords, API keys, access tokens, private account data, or personal information in a public issue.

Use GitHub's private vulnerability reporting feature if it is enabled for this repository. Otherwise, contact the repository owner through a private channel available on their public profile.

## Development principles
- Keep secrets out of Git.
- Validate important actions on the server.
- Treat client input as untrusted.
- Restrict remote event arguments and request rates.
- Review third-party assets and dependencies before use.
- Remove credentials immediately if they are accidentally exposed, and rotate them.

## Current limitation
This policy is a starting point for the repository and is not a claim that a formal security response team or private reporting process is staffed.
