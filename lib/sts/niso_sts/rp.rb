# frozen_string_literal: true

module Sts
  module NisoSts
    class Rp < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :id, :string
      attribute :xml_base, :string

      xml do
        element "rp"
        mixed_content

        map_content to: :content
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
