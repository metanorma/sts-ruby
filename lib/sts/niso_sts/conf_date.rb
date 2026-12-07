# frozen_string_literal: true

module Sts
  module NisoSts
    class ConfDate < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string, collection: true
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :calendar, :string
      attribute :iso_8601_date, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string

      xml do
        element "conf-date"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "calendar", to: :calendar
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
      end
    end
  end
end
