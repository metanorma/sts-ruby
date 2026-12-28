# frozen_string_literal: true

module Sts
  module IeeeSts
    class Paragraph < ::Sts::IsoSts::Paragraph
      attribute :mixed_citation, ::Sts::IeeeSts::MixedCitation,
                collection: true
      attribute :xref, ::Sts::IsoSts::Xref, collection: true
      attribute :inline_formula, ::Sts::IeeeSts::InlineFormula,
                collection: true
      attribute :disp_formula, ::Sts::IeeeSts::DispFormula, collection: true
      attribute :list, ::Sts::IeeeSts::List, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true

      xml do
        element "p"
        map_element "mixed-citation", to: :mixed_citation
        map_element "xref", to: :xref
        map_element "inline-formula", to: :inline_formula
        map_element "disp-formula", to: :disp_formula
        map_element "list", to: :list
        map_element "def-list", to: :def_list
      end
    end
  end
end
