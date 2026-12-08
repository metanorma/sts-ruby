# frozen_string_literal: true

module Sts
  module NisoSts
    class StdId < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :std_id_link_type, :string
      attribute :std_id_type, :string
      attribute :specific_use, :string
      attribute :content, :string
      attribute :originator, :string
      attribute :std_relationship_type, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string

      xml do
        element "std-id"

        map_attribute "id", to: :id
        map_attribute "std-id-link-type", to: :std_id_link_type
        map_attribute "std-id-type", to: :std_id_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "originator", to: :originator
        map_attribute "std-relationship-type", to: :std_relationship_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang

        map_content to: :content
      end
    end
  end
end
