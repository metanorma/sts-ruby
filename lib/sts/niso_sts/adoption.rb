# frozen_string_literal: true

module Sts
  module NisoSts
    class Adoption < Lutaml::Model::Serializable
      attribute :front, ::Sts::NisoSts::AdoptionFront
      attribute :back, ::Sts::NisoSts::Back
      attribute :id, :string
      attribute :dtd_version, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :lang, Lutaml::Xml::W3c::XmlLangType
      attribute :adoptions, ::Sts::NisoSts::Adoption, collection: true
      attribute :standard, ::Sts::NisoSts::Standard
      attribute :processing_meta, ::Sts::NisoSts::ProcessingMeta,
                collection: true
      attribute :std_xref, ::Sts::NisoSts::StdCrossReference, collection: true

      xml do
        element "adoption"
        ordered

        map_attribute "id", to: :id
        map_attribute "lang", to: :lang
        map_attribute "dtd-version", to: :dtd_version
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "adoption-front", to: :front
        map_element "back", to: :back
        map_element "adoption", to: :adoptions
        map_element "standard", to: :standard
        map_element "processing-meta", to: :processing_meta
        map_element "std-xref", to: :std_xref
      end
    end
  end
end
