# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <x> (metanorma/sts-ruby#80).
    class X < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :xml_space, :string
      attribute :content, :string, collection: true

      xml do
        element "x"
        mixed_content

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:space", to: :xml_space
        map_content to: :content
      end
    end
  end
end
