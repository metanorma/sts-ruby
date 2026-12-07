# frozen_string_literal: true

module Sts
  module NisoSts
    class AffAlternatives < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :aff, ::Sts::NisoSts::Aff, collection: true

      xml do
        element "aff-alternatives"

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base

        map_element "aff", to: :aff
      end
    end
  end
end
