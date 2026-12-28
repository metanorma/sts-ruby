# frozen_string_literal: true

module Sts
  module IeeeSts
    class TableCount < Lutaml::Model::Serializable
      attribute :count, :string

      xml do
        element "table-count"
        map_attribute "count", to: :count
      end
    end
  end
end
