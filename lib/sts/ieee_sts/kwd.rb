# frozen_string_literal: true

module Sts
  module IeeeSts
    class Kwd < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :content, :string

      xml do
        element "kwd"

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_content to: :content
      end
    end
  end
end
