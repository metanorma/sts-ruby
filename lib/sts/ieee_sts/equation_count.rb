# frozen_string_literal: true

module Sts
  module IeeeSts
    class EquationCount < Lutaml::Model::Serializable
      attribute :count, :string

      xml do
        element "equation-count"
        map_attribute "count", to: :count
      end
    end
  end
end
