# frozen_string_literal: true

module Sts
  module NisoSts
    class Product < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :product_type, :string
      attribute :xlink_href, :string
      attribute :hreflang, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "product"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "product-type", to: :product_type
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "hreflang", to: :hreflang
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
