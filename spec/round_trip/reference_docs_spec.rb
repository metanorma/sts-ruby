# frozen_string_literal: true

require "spec_helper"
require "canon/rspec_matchers"

REFERENCE_DOCS_PATH = File.expand_path(
  "../fixtures/mn-samples-iso-private/reference-docs",
  __dir__,
)

# Documents whose round-trip loses a processing instruction nested in
# <graphic> (or moves it). The PIs survive elsewhere; only these are dropped.
# Remove an entry once the upstream lutaml-model/moxml fix is released.
PENDING_FILES = {
  "C070908e.xml" => "PI inside <graphic> lost on round-trip (upstream issue pending)",
  "iso_std_iso_ts_10303-15_ed-1_v1_en.xml" => "PI inside <graphic> lost on round-trip (upstream issue pending)",
  "iso_std_iso_ts_10303-18_ed-1_v1_en.xml" => "PI inside <graphic> lost on round-trip (upstream issue pending)",
}.freeze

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
        pending PENDING_FILES[basename] if PENDING_FILES.key?(basename)

        parsed = standard_class.from_xml(doc)
        generated = parsed.to_xml(
          pretty: true,
          declaration: true,
          encoding: "utf-8",
        )

        expect(generated).to be_xml_equivalent_to(doc)
      end
    end
  end
end
