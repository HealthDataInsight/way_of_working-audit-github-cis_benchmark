# frozen_string_literal: true

require 'way_of_working/audit/github/rules/base'

module WayOfWorking
  module Audit
    module Github
      # This is the namespace for GitHub rules
      module CisBenchmark
        module Rules
          # This rule checks branch protection is enforced on the default branch.
          class Base < ::WayOfWorking::Audit::Github::Rules::Base
            # We are deliberately overriding the default way_of_working tag
            # for CIS Benchmark rules.
            def self.tags
              [:cis]
            end

            # Shortens the default --rule ID (the full module path) down to
            # e.g. "cis_benchmark/force_push_denied".
            def self.rule_id
              "cis_benchmark/#{name.demodulize.underscore}"
            end
          end
        end
      end
    end
  end
end
