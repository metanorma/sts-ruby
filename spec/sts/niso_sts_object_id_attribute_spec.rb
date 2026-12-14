# frozen_string_literal: true

require "spec_helper"

RSpec.describe Sts::NisoSts do
  element_models = {
    Sts::NisoSts::Alternatives => "alternatives",
    Sts::NisoSts::BlockAlternatives => "block-alternatives",
    Sts::NisoSts::BoxedText => "boxed-text",
    Sts::NisoSts::ChemStructWrap => "chem-struct-wrap",
    Sts::NisoSts::CitationAlternatives => "citation-alternatives",
    Sts::NisoSts::ElementCitation => "element-citation",
    Sts::NisoSts::Figure => "fig",
    Sts::NisoSts::Glossary => "glossary",
    Sts::NisoSts::MixedCitation => "mixed-citation",
    Sts::NisoSts::Product => "product",
    Sts::NisoSts::ReferenceList => "ref-list",
    Sts::NisoSts::RelatedArticle => "related-article",
    Sts::NisoSts::Speech => "speech",
    Sts::NisoSts::SupplementaryMaterial => "supplementary-material",
  }

  element_models.each do |klass, tag|
    describe klass do
      it "exposes :sts_object_id instead of overriding Object#object_id" do
        expect(klass.attributes).to have_key(:sts_object_id)
        expect(klass.attributes).not_to have_key(:object_id)
        expect(klass.new.object_id).to be_a(Integer)
      end

      it "round-trips <object-id> via :sts_object_id" do
        xml = "<#{tag}><object-id pub-id-type=\"publisher-id\">obj-1" \
              "</object-id></#{tag}>"
        parsed = klass.from_xml(xml)

        expect(parsed.sts_object_id.size).to eq(1)
        expect(parsed.sts_object_id.first.pub_id_type).to eq("publisher-id")
        expect(parsed.sts_object_id.first.content).to eq("obj-1")
        expect(parsed.to_xml).to be_xml_equivalent_to(xml)
      end
    end
  end

  describe Sts::NisoSts::RelatedObject do
    it "exposes :object_id_value instead of overriding Object#object_id" do
      expect(described_class.attributes).to have_key(:object_id_value)
      expect(described_class.attributes).not_to have_key(:object_id)
      expect(described_class.new.object_id).to be_a(Integer)
    end

    it "round-trips the object-id XML attribute via :object_id_value" do
      xml = '<related-object object-id="obj-1" object-id-type="doi">' \
            "Reference</related-object>"
      parsed = described_class.from_xml(xml)

      expect(parsed.object_id_value).to eq("obj-1")
      expect(parsed.object_id_type).to eq("doi")
      expect(parsed.to_xml).to be_xml_equivalent_to(xml)
    end
  end

  describe Sts::NisoSts::MmlContent do
    it "resolves Apply and qualifier classes cleanly under autoload" do
      expect(described_class::Condition.attributes[:apply].type)
        .to eq(described_class::Apply)
      expect(described_class::Apply.attributes[:logbase].type)
        .to eq(described_class::Logbase)
    end
  end
end
