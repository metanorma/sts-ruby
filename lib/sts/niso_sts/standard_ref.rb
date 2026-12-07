# frozen_string_literal: true

module Sts
  module NisoSts
    class StandardRef < Lutaml::Model::Serializable
      attribute :type, :string
      attribute :value, :string
      attribute :custom_type, :string
      attribute :xml_base, :string
      attribute :id, :string

      xml do
        element "std-ref"
        map_attribute "type", to: :type
        map_attribute "custom-type", to: :custom_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "id", to: :id
        map_content to: :value
      end
    end
  end
end
