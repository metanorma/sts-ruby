# frozen_string_literal: true

module Sts
  module NisoSts
    class Label < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string
      attribute :alt, :string
      attribute :content, :string, collection: true
      attribute :sup, Sts::TbxIsoTml::Sup, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true

      xml do
        element "label"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base
        map_attribute "alt", to: :alt
        map_content to: :content
        map_element "sup", to: :sup
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
