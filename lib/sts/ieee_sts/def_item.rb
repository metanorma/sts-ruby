# frozen_string_literal: true

module Sts
  module IeeeSts
    class DefItem < ::Sts::IsoSts::DefItem
      attribute :term, ::Sts::IeeeSts::Term

      xml do
        element "def-item"
        map_element "term", to: :term
      end
    end
  end
end
