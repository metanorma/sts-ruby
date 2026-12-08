# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <count> (metanorma/sts-ruby#80).
    class Count < Lutaml::Model::Serializable
      attribute :count, :string
      attribute :count_type, :string
      attribute :id, :string
      attribute :xml_base, :string

      xml do
        element "count"

        map_attribute "count", to: :count
        map_attribute "count-type", to: :count_type
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
