# frozen_string_literal: true

require "moxml"

# Schema validators for the spec suite.
#
# The compiled schemas are memoised per process rather than per example:
# ISOSTS.xsd and the NISO extended XSD each cost seconds to compile, which
# is far too slow to repeat in a `let`.
module StsSchemas
  REFERENCE_DOCS = File.expand_path("../../reference-docs", __dir__)

  NISO_STS_PATH = File.join(
    REFERENCE_DOCS,
    "NISO-STS-extended-1-MathML3-XSD",
    "NISO-STS-extended-1-mathml3.xsd",
  )
  NISO_STS_V2022_PATH = File.join(
    REFERENCE_DOCS,
    "NISO-STS-extended-1-2-MathML3-XSD",
    "NISO-STS-extended-1-mathml3.xsd",
  )
  ISOSTS_PATH = File.join(REFERENCE_DOCS, "isosts-v1", "xsd", "ISOSTS.xsd")

  class << self
    def niso_sts
      @niso_sts ||= compile(NISO_STS_PATH)
    end

    def niso_sts_v2022
      @niso_sts_v2022 ||= compile(NISO_STS_V2022_PATH)
    end

    def isosts
      @isosts ||= compile(ISOSTS_PATH)
    end

    # Returns messages rather than error objects so that a failing
    # `expect(...).to be_empty` prints something actionable: the schema's
    # findings, or the parse error of a document that is not well-formed.
    #
    # Parsing is strict because a lenient parse repairs damage before the
    # schema ever sees it — an unclosed `<year>2024` validates clean once
    # repaired. Output mangled that badly has to fail, not pass.
    def errors(schema, xml)
      document = xml.to_s
      Moxml.new.parse(document, strict: true)
      schema.validate(document).map { |error| message_of(error) }
    rescue Moxml::ParseError => e
      [e.message.strip]
    end

    private

    def message_of(error)
      error.respond_to?(:message) ? error.message.strip : error.to_s.strip
    end

    # Compiling from the path is what lets the engine resolve the relative
    # xs:import/xs:include hrefs (ncbi-mathml2/, xlink.xsd, xml.xsd,
    # tbx.xsd) against the schema's directory, so no caller has to
    # Dir.chdir into it.
    def compile(path)
      Moxml.new.xsd_file(path)
    end
  end
end
