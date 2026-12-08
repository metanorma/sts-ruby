# frozen_string_literal: true

module Sts
  module NisoSts
    class CustomMeta < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :lang, Lutaml::Xml::W3c::XmlLangType
      attribute :meta_name, :string
      attribute :meta_value, :string
      attribute :assigning_authority, :string
      attribute :hreflang, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string

      xml do
        element "custom-meta"
        map_attribute "id", to: :id
        ordered

        map_attribute "lang", to: :lang
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "hreflang", to: :hreflang
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_element "meta-name", to: :meta_name
        map_element "meta-value", to: :meta_value
      end
    end
  end
end
