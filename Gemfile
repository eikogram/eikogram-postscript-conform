# frozen_string_literal: true

source "https://rubygems.org"

gemspec

gem "json_schemer", group: :test

# Optional native engine (engine: :native); parsanol is not a runtime
# dependency of eikogram-postscript. parsanol needs Ruby >= 3.2.
gem "parsanol", ">= 1.5.15", install_if: -> { RUBY_VERSION >= "3.2" }

gem "rake"
gem "rspec"
gem "rubocop"
gem "rubocop-performance"
gem "rubocop-rake"
gem "rubocop-rspec"
