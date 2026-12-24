# frozen_string_literal: true

require 'test_helper'

module WayOfWorking
  module Audit
    module Github
      module CisBenchmark
        module Rules
          module SourceCode
            module CodeChanges
              class ResolveConversationsBeforeMergeTest < Minitest::Test
                include CisBenchmarkTestHelpers

                def test_passes_when_a_ruleset_requires_resolved_conversations
                  ruleset = default_branch_ruleset(rules: [
                                                     { type: 'pull_request',
                                                       parameters: { required_review_thread_resolution: true } }
                                                   ])
                  rule = ResolveConversationsBeforeMerge.new(nil, 'rule', fake_repo, [ruleset], false)

                  rule.validate

                  assert_empty rule.errors
                end

                def test_fails_when_no_ruleset_requires_resolved_conversations
                  ruleset = default_branch_ruleset(rules: [{ type: 'pull_request', parameters: {} }])
                  rule = ResolveConversationsBeforeMerge.new(nil, 'rule', fake_repo, [ruleset], false)

                  rule.validate

                  refute_empty rule.errors
                end

                def test_fix_creates_a_ruleset_when_none_exists
                  client = mock
                  client.expects(:post).with('/repos/acme/widgets/rulesets',
                                             has_entry(name: ResolveConversationsBeforeMerge::RULESET_NAME))
                  rule = ResolveConversationsBeforeMerge.new(client, 'rule', fake_repo, [], true)

                  rule.validate

                  assert_empty rule.errors
                end

                def conversation_ruleset(include:, exclude: [])
                  default_branch_ruleset(rules: [{ type: 'pull_request',
                                                   parameters: { required_review_thread_resolution: true } }]).
                    merge(conditions: { ref_name: { include: include, exclude: exclude } })
                end

                def test_recognises_rulesets_targeting_default_branch_by_ref_pattern_or_all
                  [['refs/heads/main'], ['refs/heads/ma*'], ['~ALL'], ['refs/heads/**']].each do |include|
                    rule = ResolveConversationsBeforeMerge.new(nil, 'rule', fake_repo,
                                                               [conversation_ruleset(include: include)], false)

                    rule.validate

                    assert_empty rule.errors, include.inspect
                  end
                end

                def test_ignores_rulesets_not_applying_to_default_branch
                  [conversation_ruleset(include: ['refs/heads/develop']),
                   conversation_ruleset(include: ['refs/heads/*/main']),
                   conversation_ruleset(include: ['~ALL'], exclude: ['refs/heads/main'])].each do |ruleset|
                    rule = ResolveConversationsBeforeMerge.new(nil, 'rule', fake_repo, [ruleset], false)

                    rule.validate

                    refute_empty rule.errors, ruleset[:conditions].inspect
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
