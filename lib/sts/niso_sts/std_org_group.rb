# frozen_string_literal: true

module Sts
  module NisoSts
    class StdOrgGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :std_org, ::Sts::NisoSts::StdOrg, collection: true

      xml do
        element "std-org-group"

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang

        map_element "std-org", to: :std_org
      end
    end
  end
end
