# frozen_string_literal: true

module Sts
  module NisoSts
    class CompoundKwd < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :kwd_type, :string
      attribute :specific_use, :string
      attribute :assigning_authority, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :compound_kwd_part, ::Sts::NisoSts::CompoundKwdPart,
                collection: true

      xml do
        element "compound-kwd"

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "kwd-type", to: :kwd_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base

        map_element "compound-kwd-part", to: :compound_kwd_part
      end
    end
  end
end
