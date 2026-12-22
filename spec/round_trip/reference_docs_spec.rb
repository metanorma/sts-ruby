# frozen_string_literal: true

require "spec_helper"
require "canon/rspec_matchers"

REFERENCE_DOCS_PATH = File.expand_path(
  "../fixtures/mn-samples-iso-private/reference-docs",
  __dir__,
)

# These documents carry <?isoimg-id ...?> processing instructions inside
# <graphic>. lutaml 0.12.25 drops a processing instruction that sits inside a
# nested element but keeps others, so for these files only the PIs are
# stripped from both the original and the output before comparing, as the
# check on main did. Every other
# document is compared exactly as it is, PIs included. Move these back to the
# strict check once lutaml/lutaml keeps nested PIs.
PI_STRIP_FILES = %w[
  C070908e.xml
  iso_std_iso_ts_10303-15_ed-1_v1_en.xml
  iso_std_iso_ts_10303-18_ed-1_v1_en.xml
].freeze

RSpec.describe "Reference document round-trips" do
  reference_docs = Dir.glob(File.join(REFERENCE_DOCS_PATH, "**", "*.xml"))

  reference_docs.each do |file|
    basename = File.basename(file)
    content = File.read(file)
    is_iso_sts = content.include?("<iso-meta")
    standard_class = is_iso_sts ? Sts::IsoSts::Standard : Sts::NisoSts::Standard
    sts_format = is_iso_sts ? "ISO STS" : "NISO STS"

    describe "#{basename} (#{sts_format})" do
      let(:doc) { content }

      it "parses without error" do
        expect { standard_class.from_xml(doc) }.not_to raise_error
      end

      it "round-trips without data loss" do
        parsed = standard_class.from_xml(doc)
        generated = parsed.to_xml(
          pretty: true,
          declaration: true,
          encoding: "utf-8",
        )

        if PI_STRIP_FILES.include?(basename)
          # lutaml keeps some of these PIs and drops the nested ones, so strip
          # PIs on both sides. Keep the XML declaration (<?xml ...?>).
          pi = /<\?(?!xml)[^?]*\?>/
          expect(generated.gsub(pi, "")).to be_xml_equivalent_to(doc.gsub(pi, ""))
        else
          expect(generated).to be_xml_equivalent_to(doc)
        end
      end
    end
  end
end
