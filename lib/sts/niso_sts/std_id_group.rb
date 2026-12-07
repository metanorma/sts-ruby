# frozen_string_literal: true

module Sts
  module NisoSts
    class StdIdGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :std_relationship_type, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :std_id, ::Sts::NisoSts::StdId, collection: true

      xml do
        element "std-id-group"

        map_attribute "id", to: :id
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "std-relationship-type", to: :std_relationship_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang

        map_element "std-id", to: :std_id
      end
    end
  end
end
