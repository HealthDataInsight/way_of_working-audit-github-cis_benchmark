# frozen_string_literal: true

module WayOfWorking
  module Audit
    module Github
      module CisBenchmark
        module Rules
          module Concerns
            # Shared concern for finding rulesets by branch pattern
            module RulesetFinder
              private

              # Find all rulesets that apply to the default branch, however they target it:
              # ~DEFAULT_BRANCH, ~ALL, or a ref name/pattern matching it, net of excludes.
              def find_default_branch_rulesets
                default_ref = "refs/heads/#{@repo.default_branch}"
                rulesets.select do |ruleset|
                  ref_name = ruleset.dig(:conditions, :ref_name) || {}
                  ref_matches_any?(ref_name[:include],
                                   default_ref) && !ref_matches_any?(ref_name[:exclude], default_ref)
                end
              end

              # Find all rulesets that target all branches
              def find_all_branches_rulesets
                find_rulesets_by_ref('~ALL')
              end

              # Find rulesets that include a specific ref pattern
              def find_rulesets_by_ref(ref_pattern)
                rulesets.select do |ruleset|
                  includes = ruleset.dig(:conditions, :ref_name, :include)
                  includes&.include?(ref_pattern)
                end
              end

              def ref_matches_any?(patterns, default_ref)
                Array(patterns).any? do |pattern|
                  case pattern
                  when '~ALL', '~DEFAULT_BRANCH' then true
                  else File.fnmatch?(pattern, default_ref, File::FNM_PATHNAME)
                  end
                end
              end

              # Check if a ruleset has a specific rule type
              def ruleset_has_rule_type?(ruleset, rule_type)
                return false unless ruleset[:enforcement] == 'active'

                ruleset[:rules]&.any? { |rule| rule[:type] == rule_type }
              end

              # Creates or updates the ruleset owned by this rule (identified by
              # `self.class::RULESET_NAME`), so re-running --fix converges an
              # out-of-date ruleset instead of piling up duplicates.
              def apply_ruleset_fix
                upsert_managed_ruleset
                @errors.clear
              rescue Octokit::Error => e
                record_fix_failure('Failed to apply fix', e)
              rescue StandardError => e
                record_fix_failure('Unexpected error applying fix', e)
              end

              # The ruleset this rule manages, enforced on the branches matching ref_pattern
              def managed_ruleset_config(ref_pattern, rules)
                {
                  name: self.class::RULESET_NAME,
                  target: 'branch',
                  enforcement: 'active',
                  conditions: { ref_name: { exclude: [], include: [ref_pattern] } },
                  rules: rules,
                  bypass_actors: []
                }
              end

              def upsert_managed_ruleset
                repo_name = @repo.full_name
                ruleset_name = self.class::RULESET_NAME
                managed_ruleset = rulesets.find { |ruleset| ruleset[:name] == ruleset_name }

                if managed_ruleset
                  $stdout.puts "Applying fix: Updating ruleset '#{ruleset_name}' on #{repo_name}"
                  @client.patch("/repos/#{repo_name}/rulesets/#{managed_ruleset[:id]}", required_ruleset_config)
                else
                  $stdout.puts "Applying fix: Creating ruleset '#{ruleset_name}' on #{repo_name}"
                  @client.post("/repos/#{repo_name}/rulesets", required_ruleset_config)
                end
              end

              def record_fix_failure(prefix, error)
                warn "#{prefix}: #{error.class} - #{error.message}"
                warn error.backtrace.join("\n") if ENV['DEBUG']
                @errors << "#{prefix}: #{error.message}"
              end
            end
          end
        end
      end
    end
  end
end
