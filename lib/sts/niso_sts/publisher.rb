# frozen_string_literal: true

module Sts
  module NisoSts
    class Publisher < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :publisher_name, ::Sts::NisoSts::PublisherName, collection: true
      attribute :publisher_loc, ::Sts::NisoSts::PublisherLoc, collection: true

      xml do
        element "publisher"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        ordered

        map_element "publisher-name", to: :publisher_name
        map_element "publisher-loc", to: :publisher_loc
      end
    end
  end
end
