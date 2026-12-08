# frozen_string_literal: true

module Sts
  module NisoSts
    class RelatedArticle < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :ext_link_type, :string
      attribute :href, :xlink_href
      attribute :id, :string
      attribute :related_article_type, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :elocation_id, :string
      attribute :issue, :string
      attribute :journal_id, :string
      attribute :journal_id_type, :string
      attribute :originator, :string
      attribute :page, :string
      attribute :specific_use, :string
      attribute :vol, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true

      xml do
        element "related-article"
        mixed_content

        map_content to: :content
        map_attribute "ext-link-type", to: :ext_link_type
        map_attribute "xlink:href", to: :href
        map_attribute "id", to: :id
        map_attribute "related-article-type", to: :related_article_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "elocation-id", to: :elocation_id
        map_attribute "issue", to: :issue
        map_attribute "journal-id", to: :journal_id
        map_attribute "journal-id-type", to: :journal_id_type
        map_attribute "originator", to: :originator
        map_attribute "page", to: :page
        map_attribute "specific-use", to: :specific_use
        map_attribute "vol", to: :vol
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
