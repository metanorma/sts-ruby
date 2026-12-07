# frozen_string_literal: true

module Sts
  module NisoSts
    class Intro < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :level, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "intro"
        map_attribute "id", to: :id
        map_attribute "level", to: :level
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
