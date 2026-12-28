# frozen_string_literal: true

module Sts
  module IeeeSts
    class Sec < ::Sts::IsoSts::Sec
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :list, ::Sts::IeeeSts::List, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true
      attribute :disp_formula, ::Sts::IeeeSts::DispFormula, collection: true
      attribute :inline_formula, ::Sts::IeeeSts::InlineFormula,
                collection: true
      attribute :boxed_text, ::Sts::IeeeSts::BoxedText, collection: true
      attribute :sec, ::Sts::IeeeSts::Sec, collection: true
      attribute :term_sec, ::Sts::IeeeSts::TermSec, collection: true

      xml do
        element "sec"
        map_element "p", to: :paragraph
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "disp-formula", to: :disp_formula
        map_element "inline-formula", to: :inline_formula
        map_element "boxed-text", to: :boxed_text
        map_element "sec", to: :sec
        map_element "term-sec", to: :term_sec
      end
    end
  end
end
