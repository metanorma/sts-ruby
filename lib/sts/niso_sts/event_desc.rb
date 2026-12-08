# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <event-desc> (metanorma/sts-ruby#80).
    class EventDesc < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :pub_date_not_available, ::Sts::NisoSts::PubDateNotAvailable,
                collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :article_id, ::Sts::NisoSts::ArticleId, collection: true
      attribute :issn, ::Sts::NisoSts::Issn, collection: true
      attribute :issn_l, ::Sts::NisoSts::IssnL, collection: true
      attribute :isbn, ::Sts::NisoSts::Isbn, collection: true
      attribute :article_version, ::Sts::NisoSts::ArticleVersion,
                collection: true
      attribute :article_version_alternatives,
                ::Sts::NisoSts::ArticleVersionAlternatives, collection: true
      attribute :date, ::Sts::NisoSts::Date, collection: true
      attribute :string_date, ::Sts::NisoSts::StringDate, collection: true
      attribute :pub_date, ::Sts::NisoSts::PubDate, collection: true

      xml do
        element "event-desc"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
        map_element "pub-date-not-available", to: :pub_date_not_available
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        map_element "article-id", to: :article_id
        map_element "issn", to: :issn
        map_element "issn-l", to: :issn_l
        map_element "isbn", to: :isbn
        map_element "article-version", to: :article_version
        map_element "article-version-alternatives",
                    to: :article_version_alternatives
        map_element "date", to: :date
        map_element "string-date", to: :string_date
        map_element "pub-date", to: :pub_date
      end
    end
  end
end
