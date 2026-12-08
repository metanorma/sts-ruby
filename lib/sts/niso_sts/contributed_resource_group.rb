# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <contributed-resource-group> (metanorma/sts-ruby#80).
    class ContributedResourceGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :resource_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :award_group, ::Sts::NisoSts::AwardGroup, collection: true
      attribute :support_description, ::Sts::NisoSts::SupportDescription,
                collection: true
      attribute :resource_group, ::Sts::NisoSts::ResourceGroup, collection: true

      xml do
        element "contributed-resource-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "resource-type", to: :resource_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "award-group", to: :award_group
        map_element "support-description", to: :support_description
        map_element "resource-group", to: :resource_group
      end
    end
  end
end
