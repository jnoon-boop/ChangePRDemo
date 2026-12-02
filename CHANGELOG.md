# Changelog

All notable changes to the SharePoint Document Gateway configuration.

## [Unreleased] - CHG-0042
- Raise upstream connection pool 50 → 200 and read timeout 15s → 30s to
  resolve HTTP 503s from the SharePoint Document Gateway under load.

## [1.0.0] - 2026-09-01
- Initial SharePoint Document Gateway configuration (production).
- Connection pool: 50; read timeout: 15s.
