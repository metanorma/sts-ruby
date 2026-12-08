# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <issue-title-group> (metanorma/sts-ruby#80).
    class IssueTitleGroup < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :issue_title, ::Sts::IsoSts::IssueTitle, collection: true
      attribute :issue_subtitle, ::Sts::NisoSts::IssueSubtitle, collection: true
      attribute :trans_title_group, ::Sts::NisoSts::TransTitleGroup,
                collection: true

      xml do
        element "issue-title-group"
        ordered

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "issue-title", to: :issue_title
        map_element "issue-subtitle", to: :issue_subtitle
        map_element "trans-title-group", to: :trans_title_group
      end
    end
  end
end
