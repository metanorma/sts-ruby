# frozen_string_literal: true

module Sts
  module NisoSts
    class FundingGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :funding_source, ::Sts::NisoSts::FundingSource, collection: true
      attribute :award_group, ::Sts::NisoSts::AwardGroup, collection: true
      attribute :funding_statement, ::Sts::NisoSts::FundingStatement,
                collection: true
      attribute :open_access, ::Sts::NisoSts::OpenAccess, collection: true

      xml do
        element "funding-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang

        map_element "funding-source", to: :funding_source
        map_element "award-group", to: :award_group
        map_element "funding-statement", to: :funding_statement
        map_element "open-access", to: :open_access
      end
    end
  end
end
