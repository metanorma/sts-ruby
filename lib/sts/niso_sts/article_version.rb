# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <article-version> (metanorma/sts-ruby#80).
    class ArticleVersion < Lutaml::Model::Serializable
      attribute :article_version_type, :string
      attribute :assigning_authority, :string
      attribute :content_type, :string
      attribute :designator, :string
      attribute :hreflang, :string
      attribute :id, :string
      attribute :iso_8601_date, :string
      attribute :specific_use, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true

      xml do
        element "article-version"
        mixed_content

        map_attribute "article-version-type", to: :article_version_type
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "content-type", to: :content_type
        map_attribute "designator", to: :designator
        map_attribute "hreflang", to: :hreflang
        map_attribute "id", to: :id
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_attribute "specific-use", to: :specific_use
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
      end
    end
  end
end
