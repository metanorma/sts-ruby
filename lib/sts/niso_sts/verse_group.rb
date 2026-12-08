# frozen_string_literal: true

module Sts
  module NisoSts
    class VerseGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :originator, :string
      attribute :xml_lang, :string
      attribute :title, ::Sts::NisoSts::Title
      attribute :label, ::Sts::NisoSts::Label
      attribute :verse_line, ::Sts::NisoSts::VerseLine, collection: true
      attribute :attrib, ::Sts::NisoSts::Attrib
      attribute :subtitle, ::Sts::NisoSts::Subtitle, collection: true
      attribute :verse_group, ::Sts::NisoSts::VerseGroup, collection: true
      attribute :permissions, ::Sts::NisoSts::Permissions, collection: true

      xml do
        element "verse-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        map_attribute "xml:lang", to: :xml_lang

        map_element "title", to: :title
        map_element "label", to: :label
        map_element "verse-line", to: :verse_line
        map_element "attrib", to: :attrib
        map_element "subtitle", to: :subtitle
        map_element "verse-group", to: :verse_group
        map_element "permissions", to: :permissions
      end
    end
  end
end
