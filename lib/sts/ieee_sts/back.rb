# frozen_string_literal: true

module Sts
  module IeeeSts
    class Back < ::Sts::IsoSts::Back
      attribute :app_group, ::Sts::IeeeSts::AppGroup, collection: true
      attribute :ref_list, ::Sts::IeeeSts::RefList, collection: true
      attribute :sec, ::Sts::IeeeSts::Sec, collection: true

      xml do
        element "back"
        map_element "app-group", to: :app_group
        map_element "ref-list", to: :ref_list
        map_element "sec", to: :sec
      end
    end
  end
end
