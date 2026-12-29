# frozen_string_literal: true

require "eikogram/postscript_conform"

RSpec.configure do |config|
  config.example_status_persistence_file_path = ".rspec_status"
  config.disable_monkey_patching!
  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
  # Operator classes register their keywords when loaded.
  config.before(:suite) { Eikogram::Postscript::Model::Operators.load_all! }
end
