# frozen_string_literal: true

module Sts
  module IeeeSts
    class XploreArticleId < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "xplore-article-id"
        map_content to: :content
      end
    end
  end
end
