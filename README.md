# Infra

GitOps infrastructure for my applications: Helm charts, Argo CD projects,
and the automation that ties them together.

## Layout
- `apps/` — application definitions
- `helm/` — Helm charts
- `argocd/projects/` — Argo CD project definitions
- `infra/` — supporting infrastructure
- `.github/workflows/` — CI workflows
- `Makefile` — common local commands (run `make help`)

## How it works
<!-- TODO: what cluster/cloud this targets, how Argo CD syncs apps from
this repo, and how a new app gets added. -->
