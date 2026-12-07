# frozen_string_literal: true

module Sts
  module NisoSts
    class AccreditingOrganization < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :accredit_acronym, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      xml do
        element "accrediting-organization"
        map_attribute "id", to: :id
        map_attribute "accredit-acronym", to: :accredit_acronym
        map_attribute "xml:base", to: :xml_base
        mixed_content

        map_content to: :content
      end
    end
  end
end
