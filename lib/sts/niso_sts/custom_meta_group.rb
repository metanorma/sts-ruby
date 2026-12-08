# frozen_string_literal: true

module Sts
  module NisoSts
    class CustomMetaGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :custom_meta, ::Sts::NisoSts::CustomMeta, collection: true

      xml do
        element "custom-meta-group"

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang

        map_element "custom-meta", to: :custom_meta
      end
    end
  end
end
