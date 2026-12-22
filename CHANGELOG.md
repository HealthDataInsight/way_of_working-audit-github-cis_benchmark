# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Dependabot rule: `--fix` now generates weekly, grouped version updates instead of daily ones. Security updates are unaffected, as they are raised as soon as an alert fires

- Dependabot rule: every `dependabot.yml` update entry must allow `dependency-type: all`, so weekly version updates also bump sub-dependencies (e.g. `crass` via `loofah`) whose advisories GitHub hasn't reviewed yet. `--fix` adds it to existing and new entries

## [0.1.0] - 2026-12-21

### Added

- Way of Working plugin that registers CIS Benchmark audit rules for GitHub repositories, tagged `cis`
- Rule: branch protection is enforced on the default branch
- Rule: previous approvals are dismissed when a pull request is updated
- Rule: a CODEOWNERS file is present
- Rule: code owner review is required for changes to owned code
- Rule: all conversations are resolved before merging
- Rule: linear history is required
- Rule: force pushes are denied
- Rule: branch deletions are denied
- Rule: public repositories contain a SECURITY.md file
- Rule: packages are automatically scanned for known vulnerabilities (Dependabot alerts, automated security updates, and ecosystem-aware `dependabot.yml` grouping for bundler, docker, npm, uv, pip, cargo, and swift)
- `--fix` support for ruleset-based rules, which creates or updates a ruleset named `Way of Working CIS: <rule>` so re-running converges instead of duplicating
- Short `cis_benchmark/<rule>` rule IDs (e.g. `cis_benchmark/force_push_denied`) for `--rule` and `--tag` filtering, replacing the full module-path IDs, with a test guarding against duplicate IDs (#6)
- CIS Benchmark coverage checklist in `docs/cis-benchmarks.md`
- Requires Ruby 3.4 or later, `way_of_working` 2.3 or later (below 3.0) and `zeitwerk` 2.6.18 or later

[unreleased]: https://github.com/HealthDataInsight/way_of_working-audit-github-cis_benchmark/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/HealthDataInsight/way_of_working-audit-github-cis_benchmark/releases/tag/v0.1.0
