# Architecture Notes

## Virtual Environment Mapping
Primary target: full Termux environment + associated shells + external service surfaces (IFTTT, Google, GitHub, cookie stores, profile artifacts).

Output format: YAML or JSON under `env-map/`.
Public deploy version must strip secrets and personal identifiers.

## Auth Surfaces
- Google-Auth-App-13
- GitHub OAuth / PAT
- IFTTT account + applets / webhooks
- Future: cookie audit + shell identity bridges

## Deploy
GitHub Pages (or equivalent) under `deploy/`.
Public pages show redacted environment map and technical process documentation only.

## Constraints
- No private court records in the public repo unless deliberately redacted and intentional.
- No live credentials in any committed file.
- All mapping scripts must support dry-run / redaction mode.
