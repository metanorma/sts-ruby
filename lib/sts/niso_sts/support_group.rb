# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <support-group> (metanorma/sts-ruby#80).
    class SupportGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :funding_group, ::Sts::NisoSts::FundingGroup, collection: true
      attribute :contributed_resource_group,
                ::Sts::NisoSts::ContributedResourceGroup, collection: true

      xml do
        element "support-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "funding-group", to: :funding_group
        map_element "contributed-resource-group",
                    to: :contributed_resource_group
      end
    end
  end
end
