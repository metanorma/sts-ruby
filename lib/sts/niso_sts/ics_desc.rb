# frozen_string_literal: true

module Sts
  module NisoSts
    class IcsDesc < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      xml do
        element "ics-desc"
        map_attribute "id", to: :id
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
      end
    end
  end
end
