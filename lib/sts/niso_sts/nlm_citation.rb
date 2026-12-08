# frozen_string_literal: true

# rubocop:disable-next Metrics/BlockLength
module Sts
  module NisoSts
    class NlmCitation < Lutaml::Model::Serializable
      attribute :citation_type, :string
      attribute :id, :string
      attribute :hreflang, :string
      attribute :publication_format, :string
      attribute :publication_type, :string
      attribute :publisher_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :publisher, ::Sts::NisoSts::Publisher
      attribute :person_group, ::Sts::NisoSts::PersonGroup, collection: true
      attribute :article_title, ::Sts::NisoSts::ArticleTitle
      attribute :source, ::Sts::NisoSts::Source
      attribute :trans_source, ::Sts::NisoSts::TransSource
      attribute :chapter_title, ::Sts::NisoSts::ChapterTitle
      attribute :data_title, ::Sts::NisoSts::DataTitle
      attribute :trans_title, ::Sts::NisoSts::TransTitle
      attribute :trans_title_group, ::Sts::NisoSts::TransTitleGroup
      attribute :edition, ::Sts::NisoSts::Edition
      attribute :volume, ::Sts::NisoSts::Volume
      attribute :issue, ::Sts::NisoSts::Issue
      attribute :pub_id, ::Sts::NisoSts::PubId, collection: true
      attribute :isbn, ::Sts::NisoSts::Isbn
      attribute :issn, ::Sts::NisoSts::Issn
      attribute :issn_l, ::Sts::NisoSts::IssnL
      attribute :fpage, ::Sts::NisoSts::Fpage
      attribute :lpage, ::Sts::NisoSts::Lpage
      attribute :page_range, ::Sts::NisoSts::PageRange
      attribute :elocation_id, ::Sts::NisoSts::ElocationId
      attribute :date, ::Sts::NisoSts::Date
      attribute :date_in_citation, ::Sts::NisoSts::DateInCitation
      attribute :access_date, ::Sts::NisoSts::AccessDate
      attribute :time_stamp, ::Sts::NisoSts::TimeStamp
      attribute :conf_name, ::Sts::NisoSts::ConfName
      attribute :conf_date, ::Sts::NisoSts::ConfDate
      attribute :conf_loc, ::Sts::NisoSts::ConfLoc
      attribute :conference, ::Sts::NisoSts::Conference
      attribute :size, ::Sts::NisoSts::Size
      attribute :series, ::Sts::NisoSts::Series
      attribute :series_title, ::Sts::NisoSts::SeriesTitle
      attribute :series_text, ::Sts::NisoSts::SeriesText
      attribute :comment, ::Sts::NisoSts::Comment
      attribute :annotation, ::Sts::NisoSts::Annotation
      attribute :patent, ::Sts::NisoSts::Patent
      attribute :gov, ::Sts::NisoSts::Gov
      attribute :aff, ::Sts::NisoSts::Aff, collection: true
      attribute :aff_alternatives, ::Sts::NisoSts::AffAlternatives
      attribute :collab, ::Sts::NisoSts::Collab, collection: true
      attribute :etal, ::Sts::NisoSts::Etal
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :year, ::Sts::NisoSts::Year, collection: true
      attribute :month, ::Sts::NisoSts::Month, collection: true
      attribute :day, ::Sts::NisoSts::Day, collection: true
      attribute :season, ::Sts::NisoSts::Season, collection: true
      attribute :supplement, ::Sts::NisoSts::Supplement, collection: true
      attribute :publisher_loc, ::Sts::NisoSts::PublisherLoc, collection: true
      attribute :publisher_name, ::Sts::NisoSts::PublisherName, collection: true
      attribute :page_count, ::Sts::NisoSts::PageCount, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "nlm-citation"
        ordered

        map_attribute "citation-type", to: :citation_type
        map_attribute "id", to: :id
        map_attribute "hreflang", to: :hreflang
        map_attribute "publication-format", to: :publication_format
        map_attribute "publication-type", to: :publication_type
        map_attribute "publisher-type", to: :publisher_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type

        map_element "publisher", to: :publisher
        map_element "person-group", to: :person_group
        map_element "article-title", to: :article_title
        map_element "source", to: :source
        map_element "trans-source", to: :trans_source
        map_element "chapter-title", to: :chapter_title
        map_element "data-title", to: :data_title
        map_element "trans-title", to: :trans_title
        map_element "trans-title-group", to: :trans_title_group
        map_element "edition", to: :edition
        map_element "volume", to: :volume
        map_element "issue", to: :issue
        map_element "pub-id", to: :pub_id
        map_element "isbn", to: :isbn
        map_element "issn", to: :issn
        map_element "issn-l", to: :issn_l
        map_element "fpage", to: :fpage
        map_element "lpage", to: :lpage
        map_element "page-range", to: :page_range
        map_element "elocation-id", to: :elocation_id
        map_element "date", to: :date
        map_element "date-in-citation", to: :date_in_citation
        map_element "access-date", to: :access_date
        map_element "time-stamp", to: :time_stamp
        map_element "conf-name", to: :conf_name
        map_element "conf-date", to: :conf_date
        map_element "conf-loc", to: :conf_loc
        map_element "conference", to: :conference
        map_element "size", to: :size
        map_element "series", to: :series
        map_element "series-title", to: :series_title
        map_element "series-text", to: :series_text
        map_element "comment", to: :comment
        map_element "annotation", to: :annotation
        map_element "patent", to: :patent
        map_element "gov", to: :gov
        map_element "aff", to: :aff
        map_element "aff-alternatives", to: :aff_alternatives
        map_element "collab", to: :collab
        map_element "etal", to: :etal
        map_element "ext-link", to: :ext_link
        map_element "year", to: :year
        map_element "month", to: :month
        map_element "day", to: :day
        map_element "season", to: :season
        map_element "supplement", to: :supplement
        map_element "publisher-loc", to: :publisher_loc
        map_element "publisher-name", to: :publisher_name
        map_element "page-count", to: :page_count
      end
    end
  end
end
