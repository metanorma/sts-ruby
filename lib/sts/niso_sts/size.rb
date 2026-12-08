# frozen_string_literal: true

module Sts
  module NisoSts
    class Size < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :units, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      xml do
        element "size"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "units", to: :units
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
      end
    end
  end
end
