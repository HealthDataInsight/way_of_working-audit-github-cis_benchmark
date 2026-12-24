# frozen_string_literal: true

require 'base64'
require 'yaml'

module WayOfWorking
  module Audit
    module Github
      module CisBenchmark
        module Rules
          module Concerns
            # Loads the audited repo's dependabot.yml, which this gem doesn't control
            module DependabotConfig
              private

              # dependabot.yml comes from the audited repo, so any shape is possible:
              # returns nil (after recording an error) for anything this rule can't safely
              # read or rewrite, rather than raising out of the audit.
              def load_dependabot_config
                dependabot_file = fetch_dependabot_file
                return default_config unless dependabot_file

                config = YAML.safe_load(Base64.decode64(dependabot_file.content), aliases: true) || default_config
                config['updates'] ||= [] if config.is_a?(Hash)
                return config if valid_dependabot_config?(config)

                @errors << "#{self.class::DEPENDABOT_PATH} is not a valid Dependabot configuration"
                nil
              rescue Psych::Exception => e
                @errors << "#{self.class::DEPENDABOT_PATH} could not be parsed: #{e.message}"
                nil
              end

              def valid_dependabot_config?(config)
                config.is_a?(Hash) && config['updates'].is_a?(Array) && config['updates'].all? do |update|
                  update.is_a?(Hash) && valid_groups?(update['groups']) && valid_allow?(update['allow'])
                end
              end

              def valid_groups?(groups)
                groups.nil? || (groups.is_a?(Hash) && groups.values.all?(Hash))
              end

              def valid_allow?(allow)
                allow.nil? || allow.is_a?(Array)
              end

              def default_config
                { 'version' => 2, 'updates' => [] }
              end

              def fetch_dependabot_file
                @client.contents(@repo_name, path: self.class::DEPENDABOT_PATH)
              rescue Octokit::NotFound
                nil
              end
            end
          end
        end
      end
    end
  end
end
