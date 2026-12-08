# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <event> (metanorma/sts-ruby#80).
    class Event < Lutaml::Model::Serializable
      attribute :event_type, :string
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :event_desc, ::Sts::NisoSts::EventDesc, collection: true
      attribute :article_id, ::Sts::NisoSts::ArticleId, collection: true
      attribute :pub_date_not_available, ::Sts::NisoSts::PubDateNotAvailable,
                collection: true
      attribute :issn, ::Sts::NisoSts::Issn, collection: true
      attribute :issn_l, ::Sts::NisoSts::IssnL, collection: true
      attribute :isbn, ::Sts::NisoSts::Isbn, collection: true
      attribute :permissions, ::Sts::NisoSts::Permissions, collection: true
      attribute :notes, ::Sts::NisoSts::Notes, collection: true
      attribute :self_uri, ::Sts::NisoSts::SelfUri, collection: true
      attribute :article_version, ::Sts::NisoSts::ArticleVersion,
                collection: true
      attribute :article_version_alternatives,
                ::Sts::NisoSts::ArticleVersionAlternatives, collection: true
      attribute :pub_date, ::Sts::NisoSts::PubDate, collection: true
      attribute :date, ::Sts::NisoSts::Date, collection: true

      xml do
        element "event"
        ordered

        map_attribute "event-type", to: :event_type
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "event-desc", to: :event_desc
        map_element "article-id", to: :article_id
        map_element "pub-date-not-available", to: :pub_date_not_available
        map_element "issn", to: :issn
        map_element "issn-l", to: :issn_l
        map_element "isbn", to: :isbn
        map_element "permissions", to: :permissions
        map_element "notes", to: :notes
        map_element "self-uri", to: :self_uri
        map_element "article-version", to: :article_version
        map_element "article-version-alternatives",
                    to: :article_version_alternatives
        map_element "pub-date", to: :pub_date
        map_element "date", to: :date
      end
    end
  end
end
