# frozen_string_literal: true

require 'test_helper'

module WayOfWorking
  module Audit
    module Github
      module CisBenchmark
        module Rules
          module SourceCode
            module CodeChanges
              class PreviousPrApprovalsDismissedTest < Minitest::Test
                include CisBenchmarkTestHelpers

                STALE_APPROVALS_DISMISSED = { type: 'pull_request', parameters: { dismiss_stale_reviews_on_push: true } }.freeze

                def test_passes_when_a_ruleset_dismisses_stale_approvals
                  ruleset = default_branch_ruleset(rules: [STALE_APPROVALS_DISMISSED])
                  rule = PreviousPrApprovalsDismissed.new(nil, 'rule', fake_repo, [ruleset], false)

                  rule.validate

                  assert_empty rule.errors
                end

                def test_fails_when_no_ruleset_dismisses_stale_approvals
                  ruleset = default_branch_ruleset(rules: [{ type: 'pull_request' }])
                  rule = PreviousPrApprovalsDismissed.new(nil, 'rule', fake_repo, [ruleset], false)

                  rule.validate

                  refute_empty rule.errors
                end

                def test_fails_when_the_ruleset_is_not_active
                  ruleset = default_branch_ruleset(enforcement: 'evaluate', rules: [STALE_APPROVALS_DISMISSED])
                  rule = PreviousPrApprovalsDismissed.new(nil, 'rule', fake_repo, [ruleset], false)

                  rule.validate

                  refute_empty rule.errors
                end

                def test_fix_creates_a_ruleset_when_none_exists
                  client = mock
                  client.expects(:post).with('/repos/acme/widgets/rulesets', has_entry(name: PreviousPrApprovalsDismissed::RULESET_NAME))
                  rule = PreviousPrApprovalsDismissed.new(client, 'rule', fake_repo, [], true)

                  rule.validate

                  assert_empty rule.errors
                end
              end
            end
          end
        end
      end
    end
  end
end
