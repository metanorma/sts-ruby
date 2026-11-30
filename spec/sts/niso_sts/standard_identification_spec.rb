# frozen_string_literal: true

require "spec_helper"

# NISO STS 1.2 content models for std-ident and disp-quote: the children
# must serialize in model order, or the output fails XSD validation. The
# IEC 616 conformance run found part-number after version (std-ident) and
# attribution where the model carries attrib (disp-quote).
RSpec.describe Sts::NisoSts::StandardIdentification do
  it "serializes std-ident as doc-number, part-number, edition, version" do
    std_ident = described_class.new(
      doc_number: "616", part_number: "1", edition: "2", version: "3",
    )

    names = Nokogiri::XML(std_ident.to_xml).root.element_children.map(&:name)
    expect(names).to eq(%w[doc-number part-number edition version])
  end

  it "omits unsupported sub-part numbers from std-ident" do
    std_ident = described_class.new(
      doc_number: "616", part_number: "1", sub_part_number: %w[2 3],
      edition: "2", version: "3"
    )

    names = Nokogiri::XML(std_ident.to_xml).root.element_children.map(&:name)
    expect(names).to eq(%w[doc-number part-number edition version])
  end

  describe Sts::NisoSts::DispQuote do
    it "omits unsupported attribution from disp-quote" do
      quote = described_class.new(
        paragraphs: [Sts::NisoSts::Paragraph.new(text: ["Quoted"])],
        attribution: Sts::NisoSts::Attribution.new,
      )

      names = Nokogiri::XML(quote.to_xml).root.element_children.map(&:name)
      expect(names).to eq(%w[p])
    end

    it "preserves permissions after source attribution" do
      xml = <<~XML
        <disp-quote>
          <p>Quoted</p>
          <attrib>ISO 7301</attrib>
          <permissions><copyright-year>2026</copyright-year></permissions>
        </disp-quote>
      XML

      expect(described_class.from_xml(xml).to_xml).to be_xml_equivalent_to(xml)
    end

    it "preserves multiple sources and their attributes on round trip" do
      xml = <<~XML
        <disp-quote id="quote1" content-type="extract" originator="ISO"
                    specific-use="example">
          <p>Quoted</p>
          <attrib id="source1" specific-use="source">ISO 7301</attrib>
          <attrib id="source2" specific-use="source">IEC 616</attrib>
        </disp-quote>
      XML

      quote = described_class.from_xml(xml)
      expect(quote.attrib.map(&:specific_use)).to eq(%w[source source])
      expect(quote.to_xml).to be_xml_equivalent_to(xml)
    end

    it "serializes disp-quote's source as attrib after the paragraphs" do
      quote = described_class.new(
        paragraphs: [Sts::NisoSts::Paragraph.new(text: ["Quoted"])],
        attrib: [Sts::NisoSts::Attrib.new(specific_use: "source",
                                          content: ["ISO 7301"])],
      )

      doc = Nokogiri::XML(quote.to_xml)
      expect(doc.root.element_children.map(&:name)).to eq(%w[p attrib])
      expect(doc.at_xpath("//attrib")["specific-use"]).to eq("source")
    end
  end
end
