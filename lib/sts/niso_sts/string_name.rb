# frozen_string_literal: true

module Sts
  module NisoSts
    class StringName < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :name_style, :string
      attribute :content_type, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true

      xml do
        element "string-name"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "name-style", to: :name_style
        map_attribute "content-type", to: :content_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
      end
    end
  end
end
