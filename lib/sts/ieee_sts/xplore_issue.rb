# frozen_string_literal: true

module Sts
  module IeeeSts
    class XploreIssue < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "xplore-issue"
        map_content to: :content
      end
    end
  end
end
