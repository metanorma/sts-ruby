# frozen_string_literal: true

module Sts
  module NisoSts
    class Alternatives < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :originator, :string
      xml do
        element "alternatives"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        ordered
      end
    end
  end
end
