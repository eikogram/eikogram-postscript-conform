# frozen_string_literal: true

require "eikogram/postscript"
require "eikogram/postscript_conform/version"

module Eikogram
  # The standalone PostScript conformance lens: grammar, language-level and
  # vocabulary diagnostics for PostScript/EPS source, rendered as lens_core
  # diagnostics v1.
  #
  # The lens is a read-only view over the typed PostScript model: it reads
  # source through +Eikogram::Postscript::Source+ and the vocabulary through
  # +Eikogram::Postscript::Model::Vocabulary+, and the format model owns the
  # parse.
  module PostscriptConform
    # Raised when the lens cannot produce a report (lens_core missing).
    class Error < StandardError; end

    autoload :Diagnostic, "eikogram/postscript_conform/diagnostic"
    autoload :LevelViolation, "eikogram/postscript_conform/level_violation"
    autoload :Validation, "eikogram/postscript_conform/validation"
    autoload :Validator, "eikogram/postscript_conform/validator"
    autoload :LensReport, "eikogram/postscript_conform/lens_report"
    autoload :LensCitations, "eikogram/postscript_conform/lens_citations"

    class << self
      # Validate PostScript/EPS source and return a +LensCore::Report+.
      #
      # +level+ is the PostScript language level 1..3 the program targets; nil
      # uses the source's own %%LanguageLevel header (Level 3 when absent or
      # outside 1..3). +engine+ is :auto, :ruby or :native. +timestamp+ is
      # caller-supplied and never defaulted.
      def validate(source, level: nil, engine: :auto, timestamp: nil)
        Validator.call(source, level: level, engine: engine,
                               timestamp: timestamp)
      end
    end
  end
end
