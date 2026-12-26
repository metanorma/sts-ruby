# frozen_string_literal: true

require "spec_helper"

# Model shapes the metanorma STS transformer relies on: <processing-meta>
# leads <standard> (NISO STS 1.2 sequence processing-meta?, front, body,
# back*), and <xref> carries custom-type naming the target kind when
# ref-type is "custom".
RSpec.describe Sts do
  describe Sts::NisoSts::Standard do
    it "serializes processing-meta before front" do
      std = described_class.new(
        xml_lang: "en",
        processing_meta: Sts::NisoSts::ProcessingMeta.new(tagset_family: "sts"),
        front: Sts::NisoSts::Front.new,
      )
      xml = std.to_xml
      expect(xml.index("<processing-meta")).to be < xml.index("<front")
    end

    it "serializes xml:lang before dtd-version" do
      xml = described_class.new(xml_lang: "en", dtd_version: "1.2").to_xml
      expect(xml.index('xml:lang="en"')).to be < xml.index('dtd-version="1.2"')
    end
  end

  describe Sts::NisoSts::ProcessingMeta do
    it "serializes mathml-version before math-representation" do
      xml = described_class.new(mathml_version: "3.0",
                                math_representation: "mathml").to_xml
      expect(xml.index('mathml-version="3.0"'))
        .to be < xml.index('math-representation="mathml"')
    end
  end

  describe Sts::TbxIsoTml::Xref do
    it "writes and reads custom-type" do
      xref = described_class.new(
        rid: "te1", ref_type: "custom", custom_type: "term-entry",
        value: "term"
      )
      xml = xref.to_xml
      expect(xml).to include('custom-type="term-entry"')
      back = described_class.from_xml(xml)
      expect(back.custom_type).to eq("term-entry")
    end
  end

  describe Sts::IsoSts::Xref do
    it "writes and reads custom-type" do
      xref = described_class.new(
        rid: "te1", ref_type: "custom", custom_type: "term-entry",
        content: "term"
      )
      xml = xref.to_xml
      expect(xml).to include('custom-type="term-entry"')
      back = described_class.from_xml(xml)
      expect(back.custom_type).to eq("term-entry")
    end
  end
end
