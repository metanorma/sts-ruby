# frozen_string_literal: true

module Sts
  module NisoSts
    class License < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :license_type, :string
      attribute :specific_use, :string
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
        map_element "license-p", to: :license_p
      end
    end
  end
end
