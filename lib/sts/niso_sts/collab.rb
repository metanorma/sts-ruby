# frozen_string_literal: true

module Sts
  module NisoSts
    class Collab < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :id, :string
      attribute :collab_alternatives, ::Sts::NisoSts::CollabAlternatives
      attribute :on_behalf_of, :string
      attribute :hreflang, :string
      attribute :symbol, :string
      attribute :xml_base, :string
      attribute :collab_type, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true

      xml do
        element "collab"
        mixed_content

        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "id", to: :id
        map_attribute "hreflang", to: :hreflang
        map_attribute "symbol", to: :symbol
        map_attribute "xml:base", to: :xml_base
        map_attribute "collab-type", to: :collab_type
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_element "collab-alternatives", to: :collab_alternatives
        map_element "on-behalf-of", to: :on_behalf_of
        map_element "sc", to: :sc
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "underline", to: :underline
        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
