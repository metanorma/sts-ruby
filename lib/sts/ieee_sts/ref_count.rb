# frozen_string_literal: true

module Sts
  module IeeeSts
    class RefCount < Lutaml::Model::Serializable
      attribute :count, :string

      xml do
        element "ref-count"
        map_attribute "count", to: :count
      end
    end
  end
end
