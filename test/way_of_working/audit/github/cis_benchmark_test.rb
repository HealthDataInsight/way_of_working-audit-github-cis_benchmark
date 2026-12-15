# frozen_string_literal: true

require 'test_helper'

module WayOfWorking
  module Audit
    module Github
      class CisBenchmarkTest < Minitest::Test
        def test_that_it_has_a_version_number
          refute_nil ::WayOfWorking::Audit::Github::CisBenchmark::VERSION
        end

        def test_each_rule_has_a_short_cis_benchmark_rule_id
          expected = {
            CisBenchmark::Rules::SourceCode::CodeChanges::BranchDeletionDenied => 'branch_deletion_denied',
            CisBenchmark::Rules::SourceCode::CodeChanges::CodeOwnerReviewRequired => 'code_owner_review_required',
            CisBenchmark::Rules::SourceCode::CodeChanges::CodeOwnersFilePresent => 'code_owners_file_present',
            CisBenchmark::Rules::SourceCode::CodeChanges::DefaultBranchProtection => 'default_branch_protection',
            CisBenchmark::Rules::SourceCode::CodeChanges::ForcePushDenied => 'force_push_denied',
            CisBenchmark::Rules::SourceCode::CodeChanges::LinearHistoryRequired => 'linear_history_required',
            CisBenchmark::Rules::SourceCode::CodeChanges::PreviousPrApprovalsDismissed => 'previous_pr_approvals_dismissed',
            CisBenchmark::Rules::SourceCode::CodeChanges::ResolveConversationsBeforeMerge => 'resolve_conversations_before_merge',
            CisBenchmark::Rules::SourceCode::RepositoryManagement::PublicSecurityFile => 'public_security_file',
            CisBenchmark::Rules::Dependencies::ValidatePackages::DependencyVulnerabilityScanningEnabled =>
              'dependency_vulnerability_scanning_enabled'
          }

          expected.each do |klass, short_name|
            assert_equal "cis_benchmark/#{short_name}", klass.rule_id
          end
        end

        def test_cis_benchmark_rule_ids_are_unique
          registry = ::WayOfWorking::Audit::Github::Rules::Registry
          ids = registry.rules.filter_map do |name, klass|
            id = registry.id_for(klass, name)
            id if id.start_with?('cis_benchmark/')
          end

          duplicates = ids.tally.select { |_id, count| count > 1 }.keys
          assert_empty duplicates
        end
      end
    end
  end
end
