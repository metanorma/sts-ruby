# frozen_string_literal: true

module Sts
  module NisoSts
    class PartNumber < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      xml do
        element "part-number"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        mixed_content

        map_content to: :content
      end
    end
  end
end
