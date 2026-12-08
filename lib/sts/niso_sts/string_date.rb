# frozen_string_literal: true

module Sts
  module NisoSts
    class StringDate < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :calendar, :string
      attribute :content_type, :string
      attribute :iso_8601_date, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :day, ::Sts::NisoSts::Day, collection: true
      attribute :era, ::Sts::NisoSts::Era, collection: true
      attribute :month, ::Sts::NisoSts::Month, collection: true
      attribute :season, ::Sts::NisoSts::Season, collection: true
      attribute :year, ::Sts::NisoSts::Year, collection: true
      xml do
        element "string-date"
        map_element "day", to: :day
        map_element "era", to: :era
        map_element "month", to: :month
        map_element "season", to: :season
        map_element "year", to: :year
        map_attribute "id", to: :id
        map_attribute "calendar", to: :calendar
        map_attribute "content-type", to: :content_type
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
      end
    end
  end
end
