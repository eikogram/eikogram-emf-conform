# frozen_string_literal: true

require "eikogram/emf"
require "eikogram/emf_conform/version"

module Eikogram
  # The standalone EMF conformance lens: checks a metafile against the
  # Microsoft WMF/EMF/EMF+ specs and renders the findings as lens_core
  # diagnostics v1.
  #
  # The lens is a read-only view over the EMF model: rules read only the
  # public +Eikogram::Emf::Model+ API (records, wire fields, Metafile#errors,
  # Metafile#emf_plus_stream); they never touch a backend-specific class.
  module EmfConform
    # Raised when the lens cannot produce a report (lens_core missing).
    class Error < StandardError; end

    autoload :Diagnostic, "eikogram/emf_conform/diagnostic"
    autoload :Report, "eikogram/emf_conform/report"
    autoload :Profile, "eikogram/emf_conform/profile"
    autoload :Rule, "eikogram/emf_conform/rule"
    autoload :Registry, "eikogram/emf_conform/registry"
    autoload :Context, "eikogram/emf_conform/context"
    autoload :Runner, "eikogram/emf_conform/runner"
    autoload :RecordTypes, "eikogram/emf_conform/record_types"
    autoload :Manifest, "eikogram/emf_conform/manifest"
    autoload :TernaryRasterOperations,
             "eikogram/emf_conform/ternary_raster_operations"
    autoload :Validator, "eikogram/emf_conform/validator"
    autoload :LensReport, "eikogram/emf_conform/lens_report"
    autoload :LensCitations, "eikogram/emf_conform/lens_citations"

    class << self
      # Validate a metafile and return a +LensCore::Report+.
      #
      # +input+ is a file path, raw bytes or a parsed
      # +Eikogram::Emf::Model::Metafile+. +profile+ is +:strict+ or
      # +:tolerant+. +timestamp+ is caller-supplied and never defaulted.
      def validate(input, profile: :strict, timestamp: nil)
        Validator.call(input, profile: profile, timestamp: timestamp)
      end

      # The internal conformance report (Report, the svg_conform report
      # shape) for one metafile.
      #
      # @param input [String, Pathname, Eikogram::Emf::Model::Metafile] a file path, raw bytes or a parsed metafile
      # @param profile [Symbol] :strict (spec-conformant only) or :tolerant (accepts the real-world corpus)
      # @param registry [Registry] rule set; defaults to every rule file under emf_conform/rules
      # @return [Report]
      def check(input, profile: :strict, registry: Registry.default,
                now: Time.now)
        Runner.new(Profile.fetch(profile), registry).call(input, now: now)
      end
    end
  end
end
