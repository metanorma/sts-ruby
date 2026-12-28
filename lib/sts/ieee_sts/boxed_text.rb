# frozen_string_literal: true

module Sts
  module IeeeSts
    class BoxedText < ::Sts::IsoSts::BoxedText
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :list, ::Sts::IeeeSts::List, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true

      xml do
        element "boxed-text"
        map_element "p", to: :paragraph
        map_element "list", to: :list
        map_element "def-list", to: :def_list
      end
    end
  end
end
