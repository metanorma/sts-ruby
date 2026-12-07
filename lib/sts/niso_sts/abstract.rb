# frozen_string_literal: true

module Sts
  module NisoSts
    class Abstract < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :originator, :string
      attribute :abstract_type, :string
      attribute :lang, Lutaml::Xml::W3c::XmlLangType
      attribute :title, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true

      xml do
        element "abstract"
        ordered

        map_attribute "id", to: :id
        map_attribute "originator", to: :originator
        map_attribute "abstract-type", to: :abstract_type
        map_attribute "xml:lang", to: :lang
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_element "title", to: :title
        map_element "p", to: :p
      end
    end
  end
end
