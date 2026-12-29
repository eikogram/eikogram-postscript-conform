# frozen_string_literal: true

module Eikogram
  module PostscriptConform
    # Checks on the typed PostScript model.
    module Validation
      autoload :Grammar, "eikogram/postscript_conform/validation/grammar"
      autoload :Levels, "eikogram/postscript_conform/validation/levels"
      autoload :Vocabulary, "eikogram/postscript_conform/validation/vocabulary"
      autoload :Report, "eikogram/postscript_conform/validation/report"
    end
  end
end
