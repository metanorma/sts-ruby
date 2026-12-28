# frozen_string_literal: true

module Sts
  module IeeeSts
    class StdMeta < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :title_wrap, ::Sts::IsoSts::TitleWrap, collection: true
      attribute :std_ident, ::Sts::IeeeSts::StdIdent
      attribute :content_language, ::Sts::IsoSts::ContentLanguage,
                collection: true
      attribute :std_ref, ::Sts::IsoSts::StdRef, collection: true
      attribute :doc_ref, ::Sts::IsoSts::DocRef
      attribute :pub_date, ::Sts::IeeeSts::PubDate
      attribute :release_date, ::Sts::IsoSts::ReleaseDate, collection: true
      attribute :comm_ref, ::Sts::IsoSts::CommRef
      attribute :page_count, ::Sts::IsoSts::PageCount
      attribute :counts, ::Sts::IeeeSts::Counts
      attribute :std_xref, ::Sts::IsoSts::StandardCrossReference,
                collection: true
      attribute :permissions, ::Sts::IsoSts::Permissions, collection: true
      attribute :abstract, ::Sts::IeeeSts::Abstract, collection: true
      attribute :kwd_group, ::Sts::IeeeSts::KwdGroup, collection: true
      attribute :xplore_article_id, ::Sts::IeeeSts::XploreArticleId
      attribute :xplore_issue, ::Sts::IeeeSts::XploreIssue
      attribute :xplore_pub_id, ::Sts::IeeeSts::XplorePubId
      attribute :product_num, ::Sts::IeeeSts::ProductNum, collection: true
      attribute :contrib_group, ::Sts::IeeeSts::ContribGroup,
                collection: true
      attribute :publisher, ::Sts::IsoSts::Publisher
      attribute :std_sponsor, ::Sts::IeeeSts::StdSponsor
      attribute :approval, ::Sts::IeeeSts::Approval

      xml do # rubocop:disable Metrics/BlockLength
        element "std-meta"
        ordered

        map_attribute "id", to: :id

        map_element "title-wrap", to: :title_wrap
        map_element "std-ident", to: :std_ident
        map_element "content-language", to: :content_language
        map_element "std-ref", to: :std_ref
        map_element "doc-ref", to: :doc_ref
        map_element "pub-date", to: :pub_date
        map_element "release-date", to: :release_date
        map_element "comm-ref", to: :comm_ref
        map_element "page-count", to: :page_count
        map_element "counts", to: :counts
        map_element "std-xref", to: :std_xref
        map_element "permissions", to: :permissions
        map_element "abstract", to: :abstract
        map_element "kwd-group", to: :kwd_group
        map_element "xplore-article-id", to: :xplore_article_id
        map_element "xplore-issue", to: :xplore_issue
        map_element "xplore-pub-id", to: :xplore_pub_id
        map_element "product-num", to: :product_num
        map_element "contrib-group", to: :contrib_group
        map_element "publisher", to: :publisher
        map_element "std-sponsor", to: :std_sponsor
        map_element "approval", to: :approval
      end
    end
  end
end
