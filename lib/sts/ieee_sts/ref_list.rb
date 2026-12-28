# frozen_string_literal: true

module Sts
  module IeeeSts
    class RefList < ::Sts::IsoSts::RefList
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :ref, ::Sts::IeeeSts::Ref, collection: true
      attribute :ref_list, ::Sts::IeeeSts::RefList, collection: true

      xml do
        element "ref-list"
        map_element "p", to: :paragraph
        map_element "ref", to: :ref
        map_element "ref-list", to: :ref_list
      end
    end
  end
end
