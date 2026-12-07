# frozen_string_literal: true

module Sts
  module NisoSts
    class Bio < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :paragraph, ::Sts::NisoSts::Paragraph, collection: true

      xml do
        element "bio"
        ordered

        map_attribute "id", to: :id
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "p", to: :paragraph
      end
    end
  end
end
