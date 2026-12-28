# frozen_string_literal: true

module Sts
  module IeeeSts
    class DefList < ::Sts::IsoSts::DefList
      attribute :def_item, ::Sts::IeeeSts::DefItem, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true

      xml do
        element "def-list"
        map_element "def-item", to: :def_item
        map_element "def-list", to: :def_list
      end
    end
  end
end
