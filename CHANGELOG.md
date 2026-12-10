# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Initial release
- Short `cis_benchmark/<rule>` rule IDs (e.g. `cis_benchmark/force_push_denied`) for `--rule` and `--tag` filtering, replacing the full module-path IDs, with a test guarding against duplicate IDs (#6)
