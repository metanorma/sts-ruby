# frozen_string_literal: true

module Sts
  module IeeeSts
    class AppGroup < ::Sts::IsoSts::AppGroup
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :app, ::Sts::IeeeSts::App, collection: true
      attribute :ref_list, ::Sts::IeeeSts::RefList, collection: true

      xml do
        element "app-group"
        map_element "p", to: :paragraph
        map_element "app", to: :app
        map_element "ref-list", to: :ref_list
      end
    end
  end
end
