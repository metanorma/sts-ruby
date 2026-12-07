# frozen_string_literal: true

module Sts
  module NisoSts
    class DateInCitation < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :day, :string
      attribute :month, :string
      attribute :year, :string
      attribute :era, :string
      attribute :season, :string
      attribute :calendar, :string
      attribute :iso_8601_date, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string

      xml do
        element "date-in-citation"

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "calendar", to: :calendar
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_element "day", to: :day
        map_element "month", to: :month
        map_element "year", to: :year
        map_element "era", to: :era
        map_element "season", to: :season
      end
    end
  end
end
