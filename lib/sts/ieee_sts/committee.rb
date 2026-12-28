# frozen_string_literal: true

module Sts
  module IeeeSts
    class Committee < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string

      xml do
        element "committee"
        map_attribute "id", to: :id
        map_content to: :content
      end
    end
  end
end
