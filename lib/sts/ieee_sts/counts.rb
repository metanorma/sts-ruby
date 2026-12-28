# frozen_string_literal: true

module Sts
  module IeeeSts
    class Counts < Lutaml::Model::Serializable
      attribute :fig_count, ::Sts::IeeeSts::FigCount
      attribute :table_count, ::Sts::IeeeSts::TableCount
      attribute :equation_count, ::Sts::IeeeSts::EquationCount
      attribute :ref_count, ::Sts::IeeeSts::RefCount

      xml do
        element "counts"
        ordered

        map_element "fig-count", to: :fig_count
        map_element "table-count", to: :table_count
        map_element "equation-count", to: :equation_count
        map_element "ref-count", to: :ref_count
      end
    end
  end
end
