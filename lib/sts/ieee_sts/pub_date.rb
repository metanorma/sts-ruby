# frozen_string_literal: true

module Sts
  module IeeeSts
    # ISOSTS <pub-date> carries pub-type; IEEE STS uses date-type and
    # iso-8601-date (JATS-style).
    class PubDate < ::Sts::IsoSts::PubDate
      attribute :date_type, :string
      attribute :iso_8601_date, :string

      xml do
        element "pub-date"
        map_attribute "date-type", to: :date_type
        map_attribute "iso-8601-date", to: :iso_8601_date
      end
    end
  end
end
