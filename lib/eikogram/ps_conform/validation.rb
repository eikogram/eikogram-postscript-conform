# frozen_string_literal: true

module Eikogram
  module PsConform
    # Checks on the typed PostScript model.
    module Validation
      autoload :Grammar, "eikogram/ps_conform/validation/grammar"
      autoload :Levels, "eikogram/ps_conform/validation/levels"
      autoload :Vocabulary, "eikogram/ps_conform/validation/vocabulary"
      autoload :Report, "eikogram/ps_conform/validation/report"
    end
  end
end
