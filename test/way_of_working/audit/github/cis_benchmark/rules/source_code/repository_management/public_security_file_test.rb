# frozen_string_literal: true

require 'test_helper'

module WayOfWorking
  module Audit
    module Github
      module CisBenchmark
        module Rules
          module SourceCode
            module RepositoryManagement
              class PublicSecurityFileTest < Minitest::Test
                include CisBenchmarkTestHelpers

                def test_passes_when_a_public_repo_has_security_md
                  client = mock
                  client.expects(:contents).with('acme/widgets', path: 'SECURITY.md').returns(true)
                  rule = PublicSecurityFile.new(client, 'rule', fake_repo, [], false)

                  rule.validate

                  assert_empty rule.errors
                end

                def test_fails_when_a_public_repo_has_no_security_md
                  client = mock
                  client.stubs(:contents).raises(Octokit::NotFound)
                  rule = PublicSecurityFile.new(client, 'rule', fake_repo, [], false)

                  rule.validate

                  refute_empty rule.errors
                end

                def test_is_not_applicable_to_private_repos
                  rule = PublicSecurityFile.new(mock, 'rule', fake_repo(private_repo: true), [], false)

                  assert_equal :not_applicable, rule.validate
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
