# frozen_string_literal: true

module Sts
  module NisoSts
    class NestedKwd < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :assigning_authority, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :kwd, ::Sts::NisoSts::Kwd
      attribute :kwd_group, ::Sts::NisoSts::KwdGroup, collection: true
      attribute :nested_kwd, ::Sts::NisoSts::NestedKwd, collection: true
      attribute :compound_kwd, ::Sts::NisoSts::CompoundKwd, collection: true

      xml do
        element "nested-kwd"
        map_attribute "id", to: :id
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base
        ordered

        map_element "kwd", to: :kwd
        map_element "kwd-group", to: :kwd_group
        map_element "nested-kwd", to: :nested_kwd
        map_element "compound-kwd", to: :compound_kwd
      end
    end
  end
end
