# frozen_string_literal: true

require 'test_helper'

module WayOfWorking
  module Audit
    module Github
      module CisBenchmark
        module Rules
          module SourceCode
            module CodeChanges
              class ForcePushDeniedTest < Minitest::Test
                include CisBenchmarkTestHelpers

                def test_passes_when_a_ruleset_denies_force_push_on_all_branches
                  rule = ForcePushDenied.new(nil, 'rule', fake_repo, [ruleset({ type: 'non_fast_forward' })], false)

                  rule.validate

                  assert_empty rule.errors
                end

                def test_fails_when_no_ruleset_denies_force_push_on_all_branches
                  rule = ForcePushDenied.new(nil, 'rule', fake_repo, [ruleset({ type: 'pull_request' })], false)

                  rule.validate

                  refute_empty rule.errors
                end

                def test_fails_when_the_ruleset_is_not_active
                  rule = ForcePushDenied.new(nil, 'rule', fake_repo, [ruleset({ type: 'non_fast_forward' }, enforcement: 'evaluate')], false)

                  rule.validate

                  refute_empty rule.errors
                end

                def test_fix_creates_a_ruleset_when_none_exists
                  client = mock
                  client.expects(:post).with('/repos/acme/widgets/rulesets', has_entry(name: ForcePushDenied::RULESET_NAME))
                  rule = ForcePushDenied.new(client, 'rule', fake_repo, [], true)

                  rule.validate

                  assert_empty rule.errors
                end

                private

                def ruleset(rule, enforcement: 'active')
                  default_branch_ruleset(enforcement: enforcement, rules: [rule]).merge(conditions: { ref_name: { include: ['~ALL'], exclude: [] } })
                end
              end
            end
          end
        end
      end
    end
  end
end
