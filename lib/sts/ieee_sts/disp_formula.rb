# frozen_string_literal: true

module Sts
  module IeeeSts
    # IEEE <disp-formula> adds <alternatives> and <legend>.
    class DispFormula < ::Sts::IsoSts::DispFormula
      attribute :alternatives, ::Sts::IeeeSts::Alternatives, collection: true
      attribute :legend, ::Sts::IeeeSts::Legend, collection: true

      xml do
        element "disp-formula"
        ordered
        map_element "alternatives", to: :alternatives
        map_element "legend", to: :legend
      end
    end
  end
end
