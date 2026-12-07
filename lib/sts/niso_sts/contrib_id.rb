# frozen_string_literal: true

module Sts
  module NisoSts
    class ContribId < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :contrib_id_type, :string
      attribute :authenticated, :string
      attribute :assigning_authority, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      xml do
        element "contrib-id"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "contrib-id-type", to: :contrib_id_type
        map_attribute "authenticated", to: :authenticated
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
      end
    end
  end
end
