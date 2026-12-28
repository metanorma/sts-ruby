# frozen_string_literal: true

module Sts
  module IeeeSts
    class XplorePubId < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "xplore-pub-id"
        map_content to: :content
      end
    end
  end
end
