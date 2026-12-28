# frozen_string_literal: true

module Sts
  module IeeeSts
    class ApprovalDate < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :date_type, :string
      attribute :iso_8601_date, :string
      attribute :xml_lang, :string
      attribute :day, ::Sts::IsoSts::Day
      attribute :month, ::Sts::IsoSts::Month
      attribute :year, ::Sts::IsoSts::Year

      xml do
        element "approval-date"
        ordered

        map_attribute "id", to: :id
        map_attribute "date-type", to: :date_type
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "xml:lang", to: :xml_lang
        map_element "day", to: :day
        map_element "month", to: :month
        map_element "year", to: :year
      end
    end
  end
end
