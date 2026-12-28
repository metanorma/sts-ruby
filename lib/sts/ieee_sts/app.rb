# frozen_string_literal: true

module Sts
  module IeeeSts
    class App < ::Sts::IsoSts::App
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :sec, ::Sts::IeeeSts::Sec, collection: true
      attribute :term_sec, ::Sts::IeeeSts::TermSec, collection: true
      attribute :ref_list, ::Sts::IeeeSts::RefList, collection: true
      attribute :list, ::Sts::IeeeSts::List, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true
      attribute :disp_formula, ::Sts::IeeeSts::DispFormula, collection: true
      attribute :inline_formula, ::Sts::IeeeSts::InlineFormula,
                collection: true

      xml do
        element "app"
        map_element "p", to: :paragraph
        map_element "sec", to: :sec
        map_element "term-sec", to: :term_sec
        map_element "ref-list", to: :ref_list
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "disp-formula", to: :disp_formula
        map_element "inline-formula", to: :inline_formula
      end
    end
  end
end
