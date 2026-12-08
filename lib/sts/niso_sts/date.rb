# frozen_string_literal: true

module Sts
  module NisoSts
    class Date < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :day, :string
      attribute :month, :string
      attribute :year, :string
      attribute :era, :string
      attribute :season, :string
      attribute :date_type, :string
      attribute :calendar, :string
      attribute :iso_8601_date, :string
      attribute :publication_format, :string
      attribute :xml_base, :string
      attribute :specific_use, :string

      xml do
        element "date"
        map_attribute "id", to: :id
        ordered

        map_attribute "date-type", to: :date_type
        map_attribute "calendar", to: :calendar
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "publication-format", to: :publication_format
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_element "day", to: :day
        map_element "month", to: :month
        map_element "year", to: :year
        map_element "era", to: :era
        map_element "season", to: :season
      end
    end
  end
end
