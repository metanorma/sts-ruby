# frozen_string_literal: true

module Sts
  module IeeeSts
    # ISOSTS <mixed-citation> omits publisher-loc, publisher-name,
    # string-name and month, which IEEE reference citations use.
    class MixedCitation < ::Sts::IsoSts::MixedCitation
      attribute :publisher_loc, ::Sts::IsoSts::PublisherLoc, collection: true
      attribute :publisher_name, ::Sts::IsoSts::PublisherName,
                collection: true
      attribute :string_name, ::Sts::IsoSts::StringName, collection: true
      attribute :month, ::Sts::IsoSts::Month, collection: true

      xml do
        element "mixed-citation"
        map_element "publisher-loc", to: :publisher_loc
        map_element "publisher-name", to: :publisher_name
        map_element "string-name", to: :string_name
        map_element "month", to: :month
      end
    end
  end
end
