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
      attribute :degrees, ::Sts::NisoSts::Degrees, collection: true
      attribute :given_names, ::Sts::NisoSts::GivenNames, collection: true
      attribute :prefix, ::Sts::NisoSts::Prefix, collection: true
      attribute :surname, ::Sts::NisoSts::Surname, collection: true
      attribute :suffix, ::Sts::NisoSts::Suffix, collection: true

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
        map_element "degrees", to: :degrees
        map_element "given-names", to: :given_names
        map_element "prefix", to: :prefix
        map_element "surname", to: :surname
        map_element "suffix", to: :suffix
      end
    end
  end
end
