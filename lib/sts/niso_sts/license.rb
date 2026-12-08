# frozen_string_literal: true

module Sts
  module NisoSts
    class License < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :license_type, :string
      attribute :specific_use, :string
      attribute :xlink_actuate, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :href, :xlink_href
      attribute :lang, Lutaml::Xml::W3c::XmlLangType
      attribute :license_p, ::Sts::NisoSts::LicenseP, collection: true

      xml do
        element "license"

        map_attribute "id", to: :id
        map_attribute "xlink:href", to: :href
        map_attribute "xml:lang", to: :lang
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "license-type", to: :license_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_element "license-p", to: :license_p
      end
    end
  end
end
