# frozen_string_literal: true

require 'test_helper'

module WayOfWorking
  module Audit
    module Github
      module CisBenchmark
        module Rules
          module SourceCode
            module CodeChanges
              class DefaultBranchProtectionTest < Minitest::Test
                include CisBenchmarkTestHelpers

                STRICT = { required_approving_review_count: 1, dismiss_stale_reviews_on_push: true,
                           require_last_push_approval: true, required_review_thread_resolution: true,
                           allowed_merge_methods: ['squash'] }.freeze

                def test_passes_when_a_ruleset_meets_every_requirement
                  assert_empty validate_with(STRICT)
                end

                def test_passes_when_a_ruleset_requires_more_approvals
                  assert_empty validate_with(STRICT.merge(required_approving_review_count: 2))
                end

                def test_fails_without_a_required_approval
                  refute_empty validate_with(STRICT.merge(required_approving_review_count: 0))
                end

                def test_fails_when_stale_reviews_are_not_dismissed
                  refute_empty validate_with(STRICT.merge(dismiss_stale_reviews_on_push: false))
                end

                def test_fails_when_merge_commits_are_allowed
                  refute_empty validate_with(STRICT.merge(allowed_merge_methods: %w[squash merge]))
                end

                def test_fails_when_merge_methods_are_unrestricted
                  refute_empty validate_with(STRICT.except(:allowed_merge_methods))
                end

                def test_fix_creates_a_ruleset_when_none_exists
                  client = mock
                  client.expects(:post).with('/repos/acme/widgets/rulesets',
                                             has_entry(name: DefaultBranchProtection::RULESET_NAME))
                  rule = DefaultBranchProtection.new(client, 'rule', fake_repo, [], true)

                  rule.validate

                  assert_empty rule.errors
                end

                private

                def validate_with(params)
                  ruleset = default_branch_ruleset(rules: [{ type: 'pull_request', parameters: params }])
                  rule = DefaultBranchProtection.new(nil, 'rule', fake_repo, [ruleset], false)
                  rule.validate
                  rule.errors
                end
              end
            end
          end
        end
      end
    end
  end
end
