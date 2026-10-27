# Demo Script — Change Request → GitHub Pull Request

**EServe library:** ESERVE-012 · **Org:** 262itservice · **Repo:** `jnoon-boop/ChangePRDemo` (GitHub)
**Components:** `changeRequestGitPipeline` LWC (CR record page) · Apex `GitHubPRService` + `GitHubMergeAction` · Named Credential `GitHub_API` (+ `GitHub_Ext_Cred`)

> **One-line pitch:** "The approval and the delivery are the same record." A governed Salesforce Change Request raises, tracks and merges a real GitHub pull request — the merge is physically gated until the change is approved.

This repo is the deployable artifact the Change Request governs — a stand-in *SharePoint Document Gateway* whose config (`deploy/config.yaml`) the change edits, with `deploy/rollback.sh` as the rollback path.

---

## Setup (before the demo)
- Confirm the `GitHub_API` Named Credential + `GitHub_Ext_Cred` are authorised (token valid) in 262itservice.
- Have a Change Request record open on its Lightning record page (the `changeRequestGitPipeline` LWC is on the page).
- Ensure `jnoon-boop/ChangePRDemo` is reachable by the token and sitting on a clean `main`.

## The scenario
A Change Request governs a config fix to the SharePoint Document Gateway (connection-pool / timeout values in `deploy/config.yaml`). We ship it through Git without ever leaving the CR.

**Pipeline card spine (verified against the build):** `Not Linked → Planned → PR Raised → Reviewed → Approved → Merged`.
**CR status:** the CR moves `Planning → Implementing → … → Closed` alongside the card (exact picklist labels are org-specific; the card drives the beats).

---

## Click path

### 1. Locked — work hasn't started
With the CR in **Planning**, the Git panel is gated: 🔒 *"Engineering work has not started."* Nothing to link yet. Talk track: the pipeline won't let code move before governance opens the gate.

### 2. Link panel appears (CR → Implementing)
Move the CR to **Implementing**. The card now shows **"Link this change to the repository and branch holding the fix"** with two live pickers — **Repository** and **Branch** — plus **Reload repositories**.

### 3. Repo list is live (one credential, many repos)
Open the **Repository** dropdown — it lists the repos the `GitHub_API` token can see, pulled live via `GitHubPRService.listRepos()`. Pick **`jnoon-boop/ChangePRDemo`**.
> 🔑 Talk track: *"Repo is data, not config. One credential lists every repository the token can see — the user picks instead of hardcoding owner/repo."*

### 4. Pick the branch
Select the feature branch holding the fix (e.g. `change/CHG-XXXX-…`); the **Branch** picker populates from that repo's branches. Target is `main`.

### 5. Raise the PR
From the card, **Raise pull request** (`GitHubPRService.createPullRequest`). A real PR opens on GitHub (branch → `main`) showing the diff on `deploy/config.yaml`. Card advances `Planned ✓ → PR Raised`. Open the PR in GitHub to show it's a genuine PR, not a mock.

### 6. Review
Show the PR's conversation / files-changed in GitHub — the standard git review surface, untouched. As the PR is reviewed/approved, the card tracks the **real** PR state and auto-advances `Reviewed → Approved`.

### 7. Governed merge
Once approved, the **Merge Pull Request** button on the card goes live ("Merges into `main` and completes the change"). Merge via the card (`GitHubMergeAction`) — card → **Merged**, CR → **Closed**.
> 🏛️ Talk track: the merge is physically gated — it cannot happen until the change is approved. *"You can't merge code until governance clears."*

### 8. Rollback beat (optional)
Point to `deploy/rollback.sh` as the referenced rollback path the CR records — in production this is what a failed-change rollback CR would invoke.

---

## What's core vs. reference
This build is the **GitHub core**: live repo/branch pickers, raise-PR, track-PR-state, governed merge (Gates 1–3). The richer **tiered Slack + CAB approval** flow (Technical Review → CAB, approvals recordable in Slack *or* the git host) is the **reference target** — see `262sept-change-management/docs/Reference_Demo_Forgejo_Slack.md`. The pattern is backend-swappable (Named Credential + callout service + pipeline LWC); only the host + service class differ between GitHub / Forgejo / Bitbucket.

> Demo data only. Hostnames and values are illustrative.
