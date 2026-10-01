#!/usr/bin/env bash
# Rollback script for the SharePoint Document Gateway.
# Reverts deploy/config.yaml to the last known-good connection settings
# and reloads the gateway. Referenced by the Change Request rollback beat.
set -euo pipefail

echo "[rollback] Restoring last known-good gateway config..."
git checkout HEAD~1 -- deploy/config.yaml

echo "[rollback] Reloading gateway..."
# kubectl rollout undo deployment/sharepoint-document-gateway   # (demo: no-op)

echo "[rollback] Done. Connection settings restored to previous values."
