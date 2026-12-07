# frozen_string_literal: true

module Sts
  module NisoSts
    class LicenseP < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "license-p"
        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        mixed_content

        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
