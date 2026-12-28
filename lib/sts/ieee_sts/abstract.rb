# frozen_string_literal: true

module Sts
  module IeeeSts
    class Abstract < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :abstract_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::IsoSts::Label
      attribute :title, ::Sts::IsoSts::Title
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :sec, ::Sts::IeeeSts::Sec, collection: true

      xml do
        element "abstract"
        ordered

        map_attribute "id", to: :id
        map_attribute "abstract-type", to: :abstract_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "label", to: :label
        map_element "title", to: :title
        map_element "p", to: :paragraph
        map_element "sec", to: :sec
      end
    end
  end
end
