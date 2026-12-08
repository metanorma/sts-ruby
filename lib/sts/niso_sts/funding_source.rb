# frozen_string_literal: true

module Sts
  module NisoSts
    class FundingSource < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :country, :string
      attribute :deposit_funder_name, :string
      attribute :funder_id, :string
      attribute :institution_id_type, :string
      attribute :xlink_href, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :rid, :string
      attribute :source_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "funding-source"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "country", to: :country
        map_attribute "deposit-funder-name", to: :deposit_funder_name
        map_attribute "funder-id", to: :funder_id
        map_attribute "institution-id-type", to: :institution_id_type
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "rid", to: :rid
        map_attribute "source-type", to: :source_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
