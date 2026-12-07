# frozen_string_literal: true

module Sts
  module NisoSts
    class AltTitle < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :alt_title_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "alt-title"
        map_attribute "id", to: :id
        map_attribute "alt-title-type", to: :alt_title_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
