# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <award-desc> (metanorma/sts-ruby#80).
    class AwardDesc < Lutaml::Model::Serializable
      attribute :hreflang, :string
      attribute :id, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true

      xml do
        element "award-desc"
        mixed_content

        map_attribute "hreflang", to: :hreflang
        map_attribute "id", to: :id
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
      end
    end
  end
end
