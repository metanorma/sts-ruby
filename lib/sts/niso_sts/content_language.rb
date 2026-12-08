# frozen_string_literal: true

module Sts
  module NisoSts
    class ContentLanguage < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string, collection: true
      attribute :lang, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string

      xml do
        element "content-language"
        map_attribute "id", to: :id
        mixed_content

        map_content to: :content
        map_attribute "lang", to: :lang
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
      end
    end
  end
end
