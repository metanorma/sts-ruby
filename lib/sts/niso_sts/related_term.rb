# frozen_string_literal: true

module Sts
  module NisoSts
    class RelatedTerm < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :related_term_type, :string
      attribute :custom_type, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      xml do
        element "related-term"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "related-term-type", to: :related_term_type
        map_attribute "custom-type", to: :custom_type
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
      end
    end
  end
end
