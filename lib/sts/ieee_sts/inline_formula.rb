# frozen_string_literal: true

module Sts
  module IeeeSts
    # IEEE <inline-formula> carries <alternatives> (tex-math + graphic).
    class InlineFormula < ::Sts::IsoSts::InlineFormula
      attribute :alternatives, ::Sts::IeeeSts::Alternatives, collection: true

      xml do
        element "inline-formula"
        map_element "alternatives", to: :alternatives
      end
    end
  end
end
