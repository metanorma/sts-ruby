# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <article-meta> (metanorma/sts-ruby#80).
    class ArticleMeta < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :article_id, ::Sts::NisoSts::ArticleId, collection: true
      attribute :article_categories, ::Sts::NisoSts::ArticleCategories,
                collection: true
      attribute :title_group, ::Sts::NisoSts::TitleGroup, collection: true
      attribute :author_notes, ::Sts::NisoSts::AuthorNotes, collection: true
      attribute :pub_date_not_available, ::Sts::NisoSts::PubDateNotAvailable,
                collection: true
      attribute :volume, ::Sts::NisoSts::Volume, collection: true
      attribute :volume_id, ::Sts::NisoSts::VolumeId, collection: true
      attribute :volume_series, ::Sts::NisoSts::VolumeSeries, collection: true
      attribute :issue, ::Sts::NisoSts::Issue, collection: true
      attribute :issue_id, ::Sts::IsoSts::IssueId, collection: true
      attribute :issue_title, ::Sts::IsoSts::IssueTitle, collection: true
      attribute :issue_title_group, ::Sts::NisoSts::IssueTitleGroup,
                collection: true
      attribute :issue_sponsor, ::Sts::NisoSts::IssueSponsor, collection: true
      attribute :issue_part, ::Sts::IsoSts::IssuePart, collection: true
      attribute :volume_issue_group, ::Sts::NisoSts::VolumeIssueGroup,
                collection: true
      attribute :isbn, ::Sts::NisoSts::Isbn, collection: true
      attribute :supplement, ::Sts::NisoSts::Supplement, collection: true
      attribute :fpage, ::Sts::NisoSts::Fpage, collection: true
      attribute :lpage, ::Sts::NisoSts::Lpage, collection: true
      attribute :page_range, ::Sts::NisoSts::PageRange, collection: true
      attribute :elocation_id, ::Sts::NisoSts::ElocationId, collection: true
      attribute :product, ::Sts::NisoSts::Product, collection: true
      attribute :supplementary_material, ::Sts::NisoSts::SupplementaryMaterial,
                collection: true
      attribute :history, ::Sts::NisoSts::History, collection: true
      attribute :pub_history, ::Sts::NisoSts::PubHistory, collection: true
      attribute :permissions, ::Sts::NisoSts::Permissions, collection: true
      attribute :self_uri, ::Sts::NisoSts::SelfUri, collection: true
      attribute :trans_abstract, ::Sts::NisoSts::TransAbstract, collection: true
      attribute :funding_group, ::Sts::NisoSts::FundingGroup, collection: true
      attribute :support_group, ::Sts::NisoSts::SupportGroup, collection: true
      attribute :conference, ::Sts::NisoSts::Conference, collection: true
      attribute :counts, ::Sts::NisoSts::Counts, collection: true
      attribute :custom_meta_group, ::Sts::NisoSts::CustomMetaGroup,
                collection: true
      attribute :article_version, ::Sts::NisoSts::ArticleVersion,
                collection: true
      attribute :article_version_alternatives,
                ::Sts::NisoSts::ArticleVersionAlternatives, collection: true
      attribute :contrib_group, ::Sts::NisoSts::ContribGroup, collection: true
      attribute :aff, ::Sts::NisoSts::Aff, collection: true
      attribute :aff_alternatives, ::Sts::NisoSts::AffAlternatives,
                collection: true
      attribute :pub_date, ::Sts::NisoSts::PubDate, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :related_article, ::Sts::NisoSts::RelatedArticle,
                collection: true
      attribute :related_object, ::Sts::NisoSts::RelatedObject, collection: true
      attribute :abstract, ::Sts::NisoSts::Abstract, collection: true
      attribute :kwd_group, ::Sts::NisoSts::KwdGroup, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "article-meta"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_element "article-id", to: :article_id
        map_element "article-categories", to: :article_categories
        map_element "title-group", to: :title_group
        map_element "author-notes", to: :author_notes
        map_element "pub-date-not-available", to: :pub_date_not_available
        map_element "volume", to: :volume
        map_element "volume-id", to: :volume_id
        map_element "volume-series", to: :volume_series
        map_element "issue", to: :issue
        map_element "issue-id", to: :issue_id
        map_element "issue-title", to: :issue_title
        map_element "issue-title-group", to: :issue_title_group
        map_element "issue-sponsor", to: :issue_sponsor
        map_element "issue-part", to: :issue_part
        map_element "volume-issue-group", to: :volume_issue_group
        map_element "isbn", to: :isbn
        map_element "supplement", to: :supplement
        map_element "fpage", to: :fpage
        map_element "lpage", to: :lpage
        map_element "page-range", to: :page_range
        map_element "elocation-id", to: :elocation_id
        map_element "product", to: :product
        map_element "supplementary-material", to: :supplementary_material
        map_element "history", to: :history
        map_element "pub-history", to: :pub_history
        map_element "permissions", to: :permissions
        map_element "self-uri", to: :self_uri
        map_element "trans-abstract", to: :trans_abstract
        map_element "funding-group", to: :funding_group
        map_element "support-group", to: :support_group
        map_element "conference", to: :conference
        map_element "counts", to: :counts
        map_element "custom-meta-group", to: :custom_meta_group
        map_element "article-version", to: :article_version
        map_element "article-version-alternatives",
                    to: :article_version_alternatives
        map_element "contrib-group", to: :contrib_group
        map_element "aff", to: :aff
        map_element "aff-alternatives", to: :aff_alternatives
        map_element "pub-date", to: :pub_date
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        map_element "related-article", to: :related_article
        map_element "related-object", to: :related_object
        map_element "abstract", to: :abstract
        map_element "kwd-group", to: :kwd_group
      end
    end
  end
end
