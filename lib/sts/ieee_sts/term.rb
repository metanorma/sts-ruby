# frozen_string_literal: true

module Sts
  module IeeeSts
    # ISOSTS <term> omits <inline-formula>; IEEE glossary terms use it.
    class Term < ::Sts::IsoSts::Term
      attribute :inline_formula, ::Sts::IeeeSts::InlineFormula,
                collection: true

      xml do
        element "term"
        map_element "inline-formula", to: :inline_formula
      end
    end
  end
end
