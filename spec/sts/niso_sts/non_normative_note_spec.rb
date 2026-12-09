# frozen_string_literal: true

require "spec_helper"

RSpec.describe Sts::NisoSts::NonNormativeNote do
  let(:source) do
    "<non-normative-note><label>Note 1 to entry</label>" \
      "<p>First paragraph.</p><p>Second paragraph.</p></non-normative-note>"
  end

  shared_examples "label-first serialization" do
    it "serializes the label before all paragraphs" do
      expect(xml).to be_xml_equivalent_to(source)
    end

    it "is valid inside a NISO STS 1.2 standard" do
      standard = <<~XML
        <standard dtd-version="1.2">
          <front>
            <std-meta><title-wrap><full>Sample</full></title-wrap></std-meta>
          </front>
          <body><sec><title>Terms and definitions</title>#{xml}</sec></body>
        </standard>
      XML

      expect(standard).to be_valid_niso_sts
    end
  end

  context "when built from a hash with paragraphs before the label" do
    let(:xml) do
      described_class.new(
        p: [Sts::NisoSts::Paragraph.new(text: ["First paragraph."]),
            Sts::NisoSts::Paragraph.new(text: ["Second paragraph."])],
        label: Sts::NisoSts::Label.new(content: ["Note 1 to entry"]),
      ).to_xml
    end

    it_behaves_like "label-first serialization"
  end

  context "when parsed from label-first XML" do
    let(:xml) { described_class.from_xml(source).to_xml }

    it_behaves_like "label-first serialization"
  end

  describe Sts::NisoSts::NonNormativeExample do
    let(:source) do
      "<non-normative-example><label>Example 1</label>" \
        "<p>Example text.</p></non-normative-example>"
    end

    context "when built from a hash with the paragraph before the label" do
      let(:xml) do
        described_class.new(
          p: [Sts::NisoSts::Paragraph.new(text: ["Example text."])],
          label: Sts::NisoSts::Label.new(content: ["Example 1"]),
        ).to_xml
      end

      it_behaves_like "label-first serialization"
    end

    context "when parsed from label-first XML" do
      let(:xml) { described_class.from_xml(source).to_xml }

      it_behaves_like "label-first serialization"
    end
  end
end
