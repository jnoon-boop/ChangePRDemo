# ChangePRDemo — SharePoint Document Gateway

Demo repository for the **Salesforce Change Request → GitHub pull-request** integration.

This repo stands in for the deployable artifact a Change Request governs: a small
service (the *SharePoint Document Gateway*) whose configuration a change edits.
In the demo, an approved Change Request raises a pull request against this repo,
and the CR record page tracks the PR through
**Planned → PR Raised → Reviewed → Approved → Merged**.

## Layout

| Path | What |
|---|---|
| `deploy/config.yaml` | Gateway runtime config — the file a change edits (connection pool / timeouts) |
| `deploy/rollback.sh` | Rollback script referenced by the CR rollback beat |
| `CHANGELOG.md` | Human-readable change history |

## How a change ships (demo narrative)

1. A Change Request is raised and approved in Salesforce.
2. From the CR, the agent/operator raises a **pull request** from a feature branch into `main`.
3. The PR is reviewed and merged — in production this triggers the deployment pipeline;
   status flows back onto the Change Request in real time.

> Demo data only. Hostnames and values are illustrative.

Raise PR test 2026-12-03.
