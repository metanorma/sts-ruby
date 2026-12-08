# frozen_string_literal: true

module Sts
  module NisoSts
    class Edition < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :designator, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      xml do
        element "edition"
        map_element "sub", to: :sub
        map_element "sup", to: :sup
        map_attribute "id", to: :id
        map_attribute "designator", to: :designator
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
      end
    end
  end
end
