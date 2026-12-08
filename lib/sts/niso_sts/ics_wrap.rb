# frozen_string_literal: true

module Sts
  module NisoSts
    class IcsWrap < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :xml_base, :string
      attribute :ics, ::Sts::NisoSts::Ics, collection: true
      attribute :ics_desc, ::Sts::NisoSts::IcsDesc, collection: true
      attribute :ics_wrap, ::Sts::NisoSts::IcsWrap, collection: true

      xml do
        element "ics-wrap"

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "xml:base", to: :xml_base

        map_element "ics", to: :ics
        map_element "ics-desc", to: :ics_desc
        map_element "ics-wrap", to: :ics_wrap
      end
    end
  end
end
