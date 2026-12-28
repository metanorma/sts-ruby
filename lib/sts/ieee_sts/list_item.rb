# frozen_string_literal: true

module Sts
  module IeeeSts
    class ListItem < ::Sts::IsoSts::ListItem
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true
      attribute :list, ::Sts::IeeeSts::List, collection: true

      xml do
        element "list-item"
        map_element "p", to: :paragraph
        map_element "def-list", to: :def_list
        map_element "list", to: :list
      end
    end
  end
end
