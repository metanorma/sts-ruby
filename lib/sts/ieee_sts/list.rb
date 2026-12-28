# frozen_string_literal: true

module Sts
  module IeeeSts
    class List < ::Sts::IsoSts::List
      attribute :list_item, ::Sts::IeeeSts::ListItem, collection: true

      xml do
        element "list"
        map_element "list-item", to: :list_item
      end
    end
  end
end
