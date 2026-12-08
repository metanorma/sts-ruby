# frozen_string_literal: true

module Sts
  module NisoSts
    class MetaNote < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :title, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string

      xml do
        element "meta-note"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "p", to: :p
        map_element "title", to: :title
      end
    end
  end
end
