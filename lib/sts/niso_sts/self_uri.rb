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
      end
    end
  end
end
