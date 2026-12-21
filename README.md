# WayOfWorking::Audit::Github::CisBenchmark

<!-- Way of Working: Main Badge Holder Start -->
![Way of Working Badge](https://img.shields.io/badge/Way_of_Working-v2.3.0-%238169e3?labelColor=black)
<!-- Way of Working: Additional Badge Holder Start -->
[![Inclusive Language](https://github.com/HealthDataInsight/way_of_working-audit-github-cis_benchmark/actions/workflows/inclusive-language.yml/badge.svg)](https://github.com/HealthDataInsight/way_of_working-audit-github-cis_benchmark/actions/workflows/inclusive-language.yml)
<!-- Way of Working: Badge Holder End -->

Way of Working plugin providing CIS Benchmark audit rules for GitHub repositories.

## Installation

TODO: Replace `UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG` with your gem name right after releasing it to RubyGems.org. Please do not do it earlier due to security reasons. Alternatively, replace this section with instructions to install your gem from git if you don't plan to release to RubyGems.org.

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG
```

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG
```

## Usage

To run the GitHub audit in your project, run:

```bash
way_of_working exec audit_github
```

To run only the CIS Benchmark rules, filter by tag: `cis` for all of them, or `cis_level1` for the Level 1 rules. Add `--fix` to fix failures, and `--list-rules` to see each rule's ID and tags:

```bash
way_of_working exec audit_github --tag cis_level1
way_of_working exec audit_github --tag cis_level1 --fix
way_of_working exec audit_github --rule cis_benchmark/force_push_denied
```

### Coverage

This plugin checks only some of the CIS GitHub Benchmark recommendations, so passing every rule does **not** mean a repository meets CIS Level 1. See the [coverage checklist](docs/cis-benchmarks.md) for which recommendations are checked.

### GitHub access

The audit uses the `GITHUB_TOKEN` described in the [Way of Working README](https://github.com/HealthDataInsight/way_of_working#readme). With a fine-grained token, these rules need these repository permissions:

| Permission     | To audit | To `--fix`                                                                    |
| -------------- | -------- | ----------------------------------------------------------------------------- |
| Metadata       | Read     | Read                                                                          |
| Contents       | Read     | Read and write, to update `.github/dependabot.yml`                            |
| Administration | Read     | Read and write, to create rulesets and turn on Dependabot alerts and updates |

With a classic token, use the `repo` scope. `--fix` also needs the token's owner to be an admin of the repository.

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at <https://github.com/HealthDataInsight/way_of_working-audit-github-cis_benchmark>. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the way_of_working-audit-github-cis_benchmark project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](CODE_OF_CONDUCT.md).
