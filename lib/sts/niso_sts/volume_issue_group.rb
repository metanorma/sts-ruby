# frozen_string_literal: true

module Sts
  module NisoSts
    class VolumeIssueGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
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
      xml do
        element "volume-issue-group"
        map_element "volume", to: :volume
        map_element "volume-id", to: :volume_id
        map_element "volume-series", to: :volume_series
        map_element "issue", to: :issue
        map_element "issue-id", to: :issue_id
        map_element "issue-title", to: :issue_title
        map_element "issue-title-group", to: :issue_title_group
        map_element "issue-sponsor", to: :issue_sponsor
        map_element "issue-part", to: :issue_part
        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        ordered
      end
    end
  end
end
