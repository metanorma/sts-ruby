# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <pub-date-not-available> (metanorma/sts-ruby#80).
    class PubDateNotAvailable < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string

      xml do
        element "pub-date-not-available"

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
