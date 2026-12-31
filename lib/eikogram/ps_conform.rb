# frozen_string_literal: true

require "eikogram/ps"
require "eikogram/ps_conform/version"

module Eikogram
  # The standalone PostScript conformance lens: grammar, language-level and
  # vocabulary diagnostics for PostScript/EPS source, rendered as lens_core
  # diagnostics v1.
  #
  # The lens is a read-only view over the typed PostScript model: it reads
  # source through +Eikogram::Ps::Source+ and the vocabulary through
  # +Eikogram::Ps::Model::Vocabulary+, and the format model owns the
  # parse.
  module PsConform
    # Raised when the lens cannot produce a report (lens_core missing).
    class Error < StandardError; end

    autoload :Diagnostic, "eikogram/ps_conform/diagnostic"
    autoload :LevelViolation, "eikogram/ps_conform/level_violation"
    autoload :Validation, "eikogram/ps_conform/validation"
    autoload :Validator, "eikogram/ps_conform/validator"
    autoload :LensReport, "eikogram/ps_conform/lens_report"
    autoload :LensCitations, "eikogram/ps_conform/lens_citations"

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
