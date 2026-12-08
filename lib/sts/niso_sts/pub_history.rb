# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <pub-history> (metanorma/sts-ruby#80).
    class PubHistory < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :event, ::Sts::NisoSts::Event, collection: true

      xml do
        element "pub-history"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_element "event", to: :event
      end
    end
  end
end
