# frozen_string_literal: true

require "spec_helper"

# Consumers (Metanorma) used to inject the MathML and XLink declarations
# into the serialized <standard> start tag and to rewrite every lang=""
# as xml:lang="" with string passes; both belong on the models. STS
# output is the NISO STS model.
RSpec.describe Sts do
  describe Sts::NisoSts::Standard do
    let(:mml_ns) { "http://www.w3.org/1998/Math/MathML" }
    let(:xlink_ns) { "http://www.w3.org/1999/xlink" }

    it "declares MathML and XLink whether or not they are used" do
      xml = described_class.new.to_xml
      expect(xml).to include(%(xmlns:mml="#{mml_ns}"))
      expect(xml).to include(%(xmlns:xlink="#{xlink_ns}"))
    end

    it "declares MathML once" do
      xml = described_class.new.to_xml
      expect(xml.scan("xmlns:mml=").size).to eq(1)
    end

    it "keeps the scope entries addressable by namespace class" do
      scope = described_class.mappings_for(:xml).namespace_scope
      expect(scope).to include(Mml::Namespace)
      expect(scope).to include(Lutaml::Xml::W3c::XlinkNamespace)
    end
  end

  describe Sts::TbxIsoTml::LangSet do
    it "serializes the language as xml:lang" do
      xml = described_class.new(xml_lang: "en").to_xml
      expect(xml).to include('xml:lang="en"')
    end

    it "reads xml:lang back" do
      lang_set = described_class.from_xml(
        '<tbx:langSet xmlns:tbx="urn:iso:std:iso:30042:ed-1" xml:lang="en"/>',
      )
      expect(lang_set.xml_lang).to eq("en")
    end

    it "still reads the legacy lang spelling" do
      lang_set = described_class.from_xml(
        '<tbx:langSet xmlns:tbx="urn:iso:std:iso:30042:ed-1" lang="en"/>',
      )
      expect(lang_set.lang.to_s).to eq("en")
    end
  end
end
