# frozen_string_literal: true

module Sts
  module NisoSts
    class InstitutionId < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :institution_id_type, :string
      attribute :assigning_authority, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      xml do
        element "institution-id"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "institution-id-type", to: :institution_id_type
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
      end
    end
  end
end
