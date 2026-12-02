# frozen_string_literal: true

require "spec_helper"

# The IEC 616 conformance run found part-number after version and quote
# sources emitted as attribution instead of attrib. These examples also
# cover the legacy mappings retained for compatibility.
RSpec.describe Sts::NisoSts::StandardIdentification do
  it "serializes std-ident as doc-number, part-number, edition, version" do
    std_ident = described_class.new(
      doc_number: "616", part_number: "1", edition: "2", version: "3",
    )

    names = Nokogiri::XML(std_ident.to_xml).root.element_children.map(&:name)
    expect(names).to eq(%w[doc-number part-number edition version])
  end

  it "serializes legacy sub-parts between the part number and edition" do
    std_ident = described_class.new(
      doc_number: "616", part_number: "1", sub_part_number: %w[2 3],
      edition: "2", version: "3"
    )

    names = Nokogiri::XML(std_ident.to_xml).root.element_children.map(&:name)
    expect(names).to eq(%w[doc-number part-number
                           sub-part-number sub-part-number edition version])
  end

  describe Sts::NisoSts::DispQuote do
    it "serializes legacy attribution before the paragraphs" do
      quote = described_class.new(
        paragraphs: [Sts::NisoSts::Paragraph.new(text: ["Quoted"])],
        attribution: Sts::NisoSts::Attribution.new,
      )

      names = Nokogiri::XML(quote.to_xml).root.element_children.map(&:name)
      expect(names).to eq(%w[attribution p])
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

    it "preserves inline markup and text order in a quote source" do
      citation = '<xref ref-type="bibr" rid="b1">[1]</xref>'
      xml = <<~XML
        <disp-quote>
          <p>Quoted</p>
          <attrib>ISO <italic>7301</italic>, #{citation}</attrib>
        </disp-quote>
      XML

      quote = described_class.from_xml(xml)
      expect(quote.to_xml).to be_xml_equivalent_to(xml)
    end

    it "preserves bold and superscript in a quote source" do
      xml = <<~XML
        <disp-quote>
          <p>Q</p>
          <attrib>ISO <bold>7301</bold><sup>2</sup> tail</attrib>
        </disp-quote>
      XML

      expect(described_class.from_xml(xml).to_xml).to be_xml_equivalent_to(xml)
    end

    it "preserves subscripts, underlining, links and standards in a source" do
      xml = <<~XML
        <disp-quote>
          <p>Q</p>
          <attrib>H<sub>2</sub>O <underline>u</underline> <ext-link
            xlink:href="http://x"
            xmlns:xlink="http://www.w3.org/1999/xlink">L</ext-link> <std>ISO 1</std></attrib>
        </disp-quote>
      XML

      expect(described_class.from_xml(xml).to_xml).to be_xml_equivalent_to(xml)
    end

    it "preserves repeated source markup, nested content and attributes" do
      xml = <<~XML
        <disp-quote xmlns:xlink="http://www.w3.org/1999/xlink">
          <p>Q</p>
          <attrib>H<sub id="s1">2</sub>O, CO<sub>2</sub>;
          <underline specific-use="source">first</underline>,
          <underline>second</underline>;
          <ext-link xlink:href="https://example.org/1"><italic>one</italic></ext-link>,
          <ext-link xlink:href="https://example.org/2">two</ext-link>;
          <std std-id="ISO 1"><std-ref>ISO 1</std-ref></std>,
          <std std-id="ISO 2"><std-ref>ISO 2</std-ref></std> tail</attrib>
        </disp-quote>
      XML

      quote = described_class.from_xml(xml)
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
