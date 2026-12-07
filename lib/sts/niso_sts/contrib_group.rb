# frozen_string_literal: true

module Sts
  module NisoSts
    class ContribGroup < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :contrib, ::Sts::NisoSts::Contrib, collection: true
      attribute :role, ::Sts::NisoSts::Role, collection: true

      xml do
        element "contrib-group"
        ordered

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use

        map_element "contrib", to: :contrib
        map_element "role", to: :role
      end
    end
  end
end
