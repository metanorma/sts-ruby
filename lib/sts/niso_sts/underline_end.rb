# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <underline-end> (metanorma/sts-ruby#80).
    class UnderlineEnd < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xml_base, :string

      xml do
        element "underline-end"

        map_attribute "id", to: :id
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
