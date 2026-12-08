# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <overline-start> (metanorma/sts-ruby#80).
    class OverlineStart < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string

      xml do
        element "overline-start"

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
