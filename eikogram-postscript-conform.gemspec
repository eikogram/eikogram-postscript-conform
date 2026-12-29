# frozen_string_literal: true

require_relative "lib/eikogram/postscript_conform/version"

all_files_in_git = Dir.chdir(File.expand_path(__dir__)) do
  `git ls-files -z`.split("\x0")
end

Gem::Specification.new do |spec|
  spec.name = "eikogram-postscript-conform"
  spec.version = Eikogram::PostscriptConform::VERSION
  spec.authors = ["Ribose Inc."]
  spec.email = ["open.source@ribose.com"]

  spec.summary = "PostScript conformance lens: grammar, level and vocabulary."
  spec.description = <<~HEREDOC
    Eikogram::PostscriptConform is the standalone conformance lens for
    PostScript/EPS. It validates the grammar, the language level and the
    operator vocabulary over the typed Eikogram::Postscript model, and
    renders the findings as lens_core diagnostics v1.
  HEREDOC
  spec.homepage = "https://github.com/eikogram/eikogram-postscript-conform"
  spec.license = "BSD-3-Clause"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.adoc"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = all_files_in_git
    .reject { |f| f.match(%r{\A(?:test|features|bin|\.)/}) }

  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "eikogram-postscript", "~> 0.2"
  spec.add_dependency "lens_core", "~> 0.1"
end
