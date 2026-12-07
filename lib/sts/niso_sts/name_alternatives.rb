# frozen_string_literal: true

module Sts
  module NisoSts
    class NameAlternatives < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :name, ::Sts::NisoSts::Name, collection: true
      attribute :string_name, ::Sts::NisoSts::StringName, collection: true

      xml do
        element "name-alternatives"

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base

        map_element "name", to: :name
        map_element "string-name", to: :string_name
      end
    end
  end
end
