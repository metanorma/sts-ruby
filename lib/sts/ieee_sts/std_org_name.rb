# frozen_string_literal: true

module Sts
  module IeeeSts
    class StdOrgName < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string

      xml do
        element "std-org-name"
        map_attribute "id", to: :id
        map_content to: :content
      end
    end
  end
end
