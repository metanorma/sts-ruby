# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <resource-group> (metanorma/sts-ruby#80).
    class ResourceGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :resource_name, ::Sts::NisoSts::ResourceName, collection: true
      attribute :resource_wrap, ::Sts::NisoSts::ResourceWrap, collection: true

      xml do
        element "resource-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "resource-name", to: :resource_name
        map_element "resource-wrap", to: :resource_wrap
      end
    end
  end
end
