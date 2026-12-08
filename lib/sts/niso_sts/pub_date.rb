# frozen_string_literal: true

module Sts
  module NisoSts
    class PubDate < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :day, :string
      attribute :month, :string
      attribute :year, :string
      attribute :era, :string
      attribute :season, :string
      attribute :content, :string
      attribute :date_type, :string
      attribute :iso_8601_date, :string
      attribute :publication_format, :string
      attribute :assigning_authority, :string
      attribute :calendar, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :pub_type, :string

      xml do
        element "pub-date"

        map_attribute "id", to: :id
        map_attribute "date-type", to: :date_type
        map_content to: :content
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "publication-format", to: :publication_format
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "calendar", to: :calendar
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "pub-type", to: :pub_type
        map_element "day", to: :day
        map_element "month", to: :month
        map_element "year", to: :year
        map_element "era", to: :era
        map_element "season", to: :season
      end
    end
  end
end
