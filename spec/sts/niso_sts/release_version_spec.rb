# frozen_string_literal: true

require "spec_helper"

# NISO STS 1.2 <release-version>: @stage-code (ISO Harmonized Stage Codes)
# and the vocabulary attributes.
RSpec.describe Sts::NisoSts::ReleaseVersion do
  it "round-trips the stage code and the vocabulary attributes" do
    xml = '<release-version stage-code="60.60" vocab="ISO Stage Codes" ' \
          'vocab-term="published">IS</release-version>'
    parsed = described_class.from_xml(xml)
    expect(parsed.stage_code).to eq("60.60")
    expect(parsed.vocab).to eq("ISO Stage Codes")
    expect(parsed.vocab_term).to eq("published")
    expect(parsed.content).to eq(["IS"])
    expect(parsed.to_xml).to include('stage-code="60.60"')
  end

  it "serializes a built release version with its stage code" do
    version = described_class.new(stage_code: "60.60", content: ["IS"])
    expect(version.to_xml)
      .to eq('<release-version stage-code="60.60">IS</release-version>')
  end
end
