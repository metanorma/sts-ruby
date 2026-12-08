# frozen_string_literal: true

module Sts
  module NisoSts
    class AwardGroup < Lutaml::Model::Serializable
      attribute :award_type, :string
      attribute :id, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_title, :string
      attribute :xlink_show, :string
      attribute :xlink_actuate, :string
      attribute :xml_lang, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :xlink_type, :string
      attribute :funding_source, ::Sts::NisoSts::FundingSource, collection: true
      attribute :award_id, ::Sts::NisoSts::AwardId, collection: true
      attribute :principal_award_recipient,
                ::Sts::NisoSts::PrincipalAwardRecipient, collection: true
      attribute :principal_investigator, ::Sts::NisoSts::PrincipalInvestigator,
                collection: true
      attribute :support_source, ::Sts::NisoSts::SupportSource, collection: true
      attribute :award_name, ::Sts::NisoSts::AwardName, collection: true
      attribute :award_desc, ::Sts::NisoSts::AwardDesc, collection: true

      xml do
        element "award-group"
        ordered

        map_attribute "award-type", to: :award_type
        map_attribute "id", to: :id
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "xlink:type", to: :xlink_type

        map_element "funding-source", to: :funding_source
        map_element "award-id", to: :award_id
        map_element "principal-award-recipient", to: :principal_award_recipient
        map_element "principal-investigator", to: :principal_investigator
        map_element "support-source", to: :support_source
        map_element "award-name", to: :award_name
        map_element "award-desc", to: :award_desc
      end
    end
  end
end
