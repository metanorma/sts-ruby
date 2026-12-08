# frozen_string_literal: true

module Sts
  module NisoSts
    class ReleaseVersionId < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :originator, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      xml do
        element "release-version-id"
        map_attribute "id", to: :id
        map_attribute "originator", to: :originator
        map_attribute "xml:base", to: :xml_base
        mixed_content

        map_content to: :content
      end
    end
  end
end
