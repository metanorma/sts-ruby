# frozen_string_literal: true

module Sts
  module IeeeSts
    class Approval < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :label, ::Sts::IsoSts::Label
      attribute :approval_date, ::Sts::IeeeSts::ApprovalDate,
                collection: true
      attribute :std_org_name, ::Sts::IeeeSts::StdOrgName

      xml do
        element "approval"
        ordered

        map_attribute "id", to: :id
        map_element "label", to: :label
        map_element "approval-date", to: :approval_date
        map_element "std-org-name", to: :std_org_name
      end
    end
  end
end
