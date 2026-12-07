# frozen_string_literal: true

module Sts
  module NisoSts
    class UnstructuredKwdGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :kwd_group_type, :string
      attribute :xml_lang, :string
      attribute :specific_use, :string
      attribute :assigning_authority, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      xml do
        element "unstructured-kwd-group"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "kwd-group-type", to: :kwd_group_type
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "specific-use", to: :specific_use
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
      end
    end
  end
end
