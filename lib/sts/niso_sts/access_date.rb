# frozen_string_literal: true

module Sts
  module NisoSts
    class AccessDate < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :calendar, :string
      attribute :content_type, :string
      attribute :iso_8601_date, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true

      xml do
        element "access-date"
        map_attribute "id", to: :id
        map_attribute "calendar", to: :calendar
        map_attribute "content-type", to: :content_type
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        mixed_content

        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
      end
    end
  end
end
