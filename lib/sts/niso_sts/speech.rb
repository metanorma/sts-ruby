# frozen_string_literal: true

module Sts
  module NisoSts
    class Speech < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :originator, :string
      attribute :xml_lang, :string
      attribute :speaker, ::Sts::NisoSts::Speaker
      attribute :paragraphs, ::Sts::NisoSts::Paragraph, collection: true

      xml do
        element "speech"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        map_attribute "xml:lang", to: :xml_lang

        map_element "speaker", to: :speaker
        map_element "p", to: :paragraphs
      end
    end
  end
end
