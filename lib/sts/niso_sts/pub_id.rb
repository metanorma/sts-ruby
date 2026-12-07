# frozen_string_literal: true

module Sts
  module NisoSts
    class PubId < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :pub_id_type, :string
      attribute :assigning_authority, :string
      attribute :content, :string
      attribute :custom_type, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :specific_use, :string

      xml do
        element "pub-id"

        map_attribute "id", to: :id
        map_attribute "pub-id-type", to: :pub_id_type
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "custom-type", to: :custom_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_content to: :content
      end
    end
  end
end
