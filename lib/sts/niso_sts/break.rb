# frozen_string_literal: true

module Sts
  module NisoSts
    class Break < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      xml do
        element "break"

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
