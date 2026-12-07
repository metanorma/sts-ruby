# frozen_string_literal: true

module Sts
  module NisoSts
    class TableCount < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :count, :integer

      xml do
        element "table-count"
        map_attribute "id", to: :id
        map_attribute "count", to: :count
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
