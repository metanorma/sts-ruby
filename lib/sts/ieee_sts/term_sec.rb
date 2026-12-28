# frozen_string_literal: true

module Sts
  module IeeeSts
    class TermSec < ::Sts::IsoSts::TermSec
      attribute :term_display, ::Sts::IeeeSts::TermDisplay, collection: true
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :list, ::Sts::IeeeSts::List, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true
      attribute :term_sec, ::Sts::IeeeSts::TermSec, collection: true

      xml do
        element "term-sec"
        map_element "term-display", to: :term_display
        map_element "p", to: :paragraph
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "term-sec", to: :term_sec
      end
    end
  end
end
