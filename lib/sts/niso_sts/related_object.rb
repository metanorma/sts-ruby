# frozen_string_literal: true

module Sts
  module NisoSts
    class RelatedObject < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :ext_link_type, :string
      attribute :href, :xlink_href
      attribute :id, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :document_id, :string
      attribute :document_id_type, :string
      attribute :document_type, :string
      attribute :link_type, :string
      attribute :object_id_value, :string
      attribute :object_id_type, :string
      attribute :object_type, :string
      attribute :originator, :string
      attribute :source_id, :string
      attribute :source_id_type, :string
      attribute :source_type, :string
      attribute :specific_use, :string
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
      attribute :bold, ::Sts::IsoSts::Bold, collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :italic, ::Sts::IsoSts::Italic, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :annotation, ::Sts::NisoSts::Annotation, collection: true
      attribute :article_title, ::Sts::NisoSts::ArticleTitle, collection: true
      attribute :chapter_title, ::Sts::NisoSts::ChapterTitle, collection: true
      attribute :collab, ::Sts::NisoSts::Collab, collection: true
      attribute :collab_alternatives, ::Sts::NisoSts::CollabAlternatives,
                collection: true
      attribute :comment, ::Sts::NisoSts::Comment, collection: true
      attribute :conf_acronym, ::Sts::NisoSts::ConfAcronym, collection: true
      attribute :conf_date, ::Sts::NisoSts::ConfDate, collection: true
      attribute :conf_loc, ::Sts::NisoSts::ConfLoc, collection: true
      attribute :conf_name, ::Sts::NisoSts::ConfName, collection: true
      attribute :conf_sponsor, ::Sts::NisoSts::ConfSponsor, collection: true
      attribute :data_title, ::Sts::NisoSts::DataTitle, collection: true
      attribute :date, ::Sts::NisoSts::Date, collection: true
      attribute :date_in_citation, ::Sts::NisoSts::DateInCitation,
                collection: true
      attribute :day, ::Sts::NisoSts::Day, collection: true
      attribute :edition, ::Sts::NisoSts::Edition, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :elocation_id, ::Sts::NisoSts::ElocationId, collection: true
      attribute :etal, ::Sts::NisoSts::Etal, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :fpage, ::Sts::NisoSts::Fpage, collection: true
      attribute :gov, ::Sts::NisoSts::Gov, collection: true
      attribute :institution, ::Sts::NisoSts::Institution, collection: true
      attribute :institution_wrap, ::Sts::NisoSts::InstitutionWrap,
                collection: true
      attribute :isbn, ::Sts::NisoSts::Isbn, collection: true
      attribute :issn, ::Sts::NisoSts::Issn, collection: true
      attribute :issn_l, ::Sts::NisoSts::IssnL, collection: true
      attribute :issue, ::Sts::NisoSts::Issue, collection: true
      attribute :issue_id, ::Sts::IsoSts::IssueId, collection: true
      attribute :issue_part, ::Sts::IsoSts::IssuePart, collection: true
      attribute :issue_title, ::Sts::IsoSts::IssueTitle, collection: true
      attribute :lpage, ::Sts::NisoSts::Lpage, collection: true
      attribute :month, ::Sts::NisoSts::Month, collection: true
      attribute :name, ::Sts::NisoSts::Name, collection: true
      attribute :name_alternatives, ::Sts::NisoSts::NameAlternatives,
                collection: true
      attribute :page_range, ::Sts::NisoSts::PageRange, collection: true
      attribute :part_title, ::Sts::IsoSts::PartTitle, collection: true
      attribute :patent, ::Sts::NisoSts::Patent, collection: true
      attribute :person_group, ::Sts::NisoSts::PersonGroup, collection: true
      attribute :pub_id, ::Sts::NisoSts::PubId, collection: true
      attribute :publisher_loc, ::Sts::NisoSts::PublisherLoc, collection: true
      attribute :publisher_name, ::Sts::NisoSts::PublisherName, collection: true
      attribute :role, ::Sts::NisoSts::Role, collection: true
      attribute :season, ::Sts::NisoSts::Season, collection: true
      attribute :series, ::Sts::NisoSts::Series, collection: true
      attribute :size, ::Sts::NisoSts::Size, collection: true
      attribute :source, ::Sts::NisoSts::Source, collection: true
      attribute :std, ::Sts::NisoSts::ReferenceStandard, collection: true
      attribute :string_date, ::Sts::NisoSts::StringDate, collection: true
      attribute :string_name, ::Sts::NisoSts::StringName, collection: true
      attribute :supplement, ::Sts::NisoSts::Supplement, collection: true
      attribute :trans_source, ::Sts::NisoSts::TransSource, collection: true
      attribute :trans_title, ::Sts::NisoSts::TransTitle, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :version, ::Sts::NisoSts::Version, collection: true
      attribute :volume, ::Sts::NisoSts::Volume, collection: true
      attribute :volume_id, ::Sts::NisoSts::VolumeId, collection: true
      attribute :volume_series, ::Sts::NisoSts::VolumeSeries, collection: true
      attribute :year, ::Sts::NisoSts::Year, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "related-object"
        mixed_content

        map_content to: :content
        map_attribute "ext-link-type", to: :ext_link_type
        map_attribute "xlink:href", to: :href
        map_attribute "id", to: :id
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "document-id", to: :document_id
        map_attribute "document-id-type", to: :document_id_type
        map_attribute "document-type", to: :document_type
        map_attribute "link-type", to: :link_type
        map_attribute "object-id", to: :object_id_value
        map_attribute "object-id-type", to: :object_id_type
        map_attribute "object-type", to: :object_type
        map_attribute "originator", to: :originator
        map_attribute "source-id", to: :source_id
        map_attribute "source-id-type", to: :source_id_type
        map_attribute "source-type", to: :source_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_element "named-content", to: :named_content
        map_element "target", to: :target
        map_element "bold", to: :bold
        map_element "fixed-case", to: :fixed_case
        map_element "italic", to: :italic
        map_element "monospace", to: :monospace
        map_element "num", to: :num
        map_element "overline", to: :overline
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "sc", to: :sc
        map_element "strike", to: :strike
        map_element "underline", to: :underline
        map_element "ruby", to: :ruby
        map_element "inline-graphic", to: :inline_graphic
        map_element "private-char", to: :private_char
        map_element "inline-code", to: :inline_code
        map_element "inline-media", to: :inline_media
        map_element "styled-content", to: :styled_content
        map_element "annotation", to: :annotation
        map_element "article-title", to: :article_title
        map_element "chapter-title", to: :chapter_title
        map_element "collab", to: :collab
        map_element "collab-alternatives", to: :collab_alternatives
        map_element "comment", to: :comment
        map_element "conf-acronym", to: :conf_acronym
        map_element "conf-date", to: :conf_date
        map_element "conf-loc", to: :conf_loc
        map_element "conf-name", to: :conf_name
        map_element "conf-sponsor", to: :conf_sponsor
        map_element "data-title", to: :data_title
        map_element "date", to: :date
        map_element "date-in-citation", to: :date_in_citation
        map_element "day", to: :day
        map_element "edition", to: :edition
        map_element "email", to: :email
        map_element "elocation-id", to: :elocation_id
        map_element "etal", to: :etal
        map_element "ext-link", to: :ext_link
        map_element "fpage", to: :fpage
        map_element "gov", to: :gov
        map_element "institution", to: :institution
        map_element "institution-wrap", to: :institution_wrap
        map_element "isbn", to: :isbn
        map_element "issn", to: :issn
        map_element "issn-l", to: :issn_l
        map_element "issue", to: :issue
        map_element "issue-id", to: :issue_id
        map_element "issue-part", to: :issue_part
        map_element "issue-title", to: :issue_title
        map_element "lpage", to: :lpage
        map_element "month", to: :month
        map_element "name", to: :name
        map_element "name-alternatives", to: :name_alternatives
        map_element "page-range", to: :page_range
        map_element "part-title", to: :part_title
        map_element "patent", to: :patent
        map_element "person-group", to: :person_group
        map_element "pub-id", to: :pub_id
        map_element "publisher-loc", to: :publisher_loc
        map_element "publisher-name", to: :publisher_name
        map_element "role", to: :role
        map_element "season", to: :season
        map_element "series", to: :series
        map_element "size", to: :size
        map_element "source", to: :source
        map_element "std", to: :std
        map_element "string-date", to: :string_date
        map_element "string-name", to: :string_name
        map_element "supplement", to: :supplement
        map_element "trans-source", to: :trans_source
        map_element "trans-title", to: :trans_title
        map_element "uri", to: :uri
        map_element "version", to: :version
        map_element "volume", to: :volume
        map_element "volume-id", to: :volume_id
        map_element "volume-series", to: :volume_series
        map_element "year", to: :year
        map_element "sub", to: :sub
        map_element "sup", to: :sup
      end
    end
  end
end
