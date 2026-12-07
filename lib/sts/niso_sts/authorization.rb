# frozen_string_literal: true

module Sts
  module NisoSts
    class Authorization < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :authorize_acronym, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      xml do
        element "authorization"
        map_attribute "id", to: :id
        map_attribute "authorize-acronym", to: :authorize_acronym
        map_attribute "xml:base", to: :xml_base
        mixed_content

        map_content to: :content
      end
    end
  end
end
