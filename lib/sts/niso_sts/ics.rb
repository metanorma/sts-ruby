# frozen_string_literal: true

module Sts
  module NisoSts
    class Ics < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :ics_desc, ::Sts::NisoSts::IcsDesc

      xml do
        element "ics"

        map_attribute "id", to: :id
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base

        map_content to: :content
        map_element "ics-desc", to: :ics_desc
      end
    end
  end
end
