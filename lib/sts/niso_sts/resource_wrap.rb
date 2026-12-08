# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <resource-wrap> (metanorma/sts-ruby#80).
    class ResourceWrap < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :resource_name, ::Sts::NisoSts::ResourceName, collection: true
      attribute :resource_id, ::Sts::NisoSts::ResourceId, collection: true

      xml do
        element "resource-wrap"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_element "resource-name", to: :resource_name
        map_element "resource-id", to: :resource_id
      end
    end
  end
end
