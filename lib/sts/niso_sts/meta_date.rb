# frozen_string_literal: true

module Sts
  module NisoSts
    class MetaDate < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string
      attribute :type, :string
      attribute :date_type, :string
      attribute :iso_8601_date, :string
      attribute :originator, :string
      attribute :publication_format, :string
      attribute :specific_use, :string
      attribute :type, :string
      attribute :xml_base, :string

      xml do
        element "meta-date"

        map_content to: :content

        map_attribute "id", to: :id
        map_attribute :type, to: :type
        map_attribute "date-type", to: :date_type
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "originator", to: :originator
        map_attribute "publication-format", to: :publication_format
        map_attribute "specific-use", to: :specific_use
        map_attribute "type", to: :type
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
