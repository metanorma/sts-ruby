# frozen_string_literal: true

module Sts
  module NisoSts
    class FloatsGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      xml do
        element "floats-group"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        ordered
      end
    end
  end
end
