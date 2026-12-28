# frozen_string_literal: true

module Sts
  module IeeeSts
    class FigCount < Lutaml::Model::Serializable
      attribute :count, :string

      xml do
        element "fig-count"
        map_attribute "count", to: :count
      end
    end
  end
end
