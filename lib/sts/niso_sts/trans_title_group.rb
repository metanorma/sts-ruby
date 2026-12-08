# frozen_string_literal: true

module Sts
  module NisoSts
    class TransTitleGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :trans_title, ::Sts::NisoSts::TransTitle, collection: true
      attribute :trans_subtitle, ::Sts::NisoSts::TransSubtitle, collection: true

      xml do
        element "trans-title-group"

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang

        map_element "trans-title", to: :trans_title
        map_element "trans-subtitle", to: :trans_subtitle
      end
    end
  end
end
