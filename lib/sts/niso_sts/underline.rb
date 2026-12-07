# frozen_string_literal: true

module Sts
  module NisoSts
    class Underline < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :toggle, :string
      attribute :xml_base, :string
      attribute :underline_style, :string
      attribute :content, :string, collection: true
      attribute :std, ::Sts::NisoSts::ReferenceStandard, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true

      xml do
        element "underline"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "toggle", to: :toggle
        map_attribute "xml:base", to: :xml_base
        map_attribute "underline-style", to: :underline_style
        map_content to: :content
        map_element "std", to: :std
        map_element "underline", to: :underline
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
