# frozen_string_literal: true

module Sts
  module NisoSts
    class TexMath < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :notation, :string
      attribute :version, :string
      attribute :content, :string, collection: true
      xml do
        element "tex-math"
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "notation", to: :notation
        map_attribute "version", to: :version
        mixed_content

        map_content to: :content
      end
    end
  end
end
