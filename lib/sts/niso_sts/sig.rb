# frozen_string_literal: true

module Sts
  module NisoSts
    class Sig < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :graphic, ::Sts::NisoSts::Graphic
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "sig"
        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_element "graphic", to: :graphic
        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
