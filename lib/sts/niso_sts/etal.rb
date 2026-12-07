# frozen_string_literal: true

module Sts
  module NisoSts
    class Etal < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string

      xml do
        element "etal"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
      end
    end
  end
end
