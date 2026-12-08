# frozen_string_literal: true

module Sts
  module NisoSts
    class SelfUri < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string, collection: true
      attribute :href, :xlink_href
      attribute :content_type, :string
      attribute :language, :string
      attribute :hreflang, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string

      xml do
        element "self-uri"
        map_attribute "id", to: :id
        mixed_content

        map_content to: :content
        map_attribute "xlink:href", to: :href
        map_attribute "content-type", to: :content_type
        map_attribute "language", to: :language
        map_attribute "hreflang", to: :hreflang
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
      end
    end
  end
end
