# frozen_string_literal: true

module Sts
  module NisoSts
    class PrivateChar < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :description, :string
      attribute :name, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :glyph_data, ::Sts::IsoSts::GlyphData, collection: true
      attribute :glyph_ref, ::Sts::IsoSts::GlyphRef, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      xml do
        element "private-char"
        map_element "glyph-data", to: :glyph_data
        map_element "glyph-ref", to: :glyph_ref
        map_element "inline-graphic", to: :inline_graphic
        map_attribute "id", to: :id
        ordered

        map_attribute "description", to: :description
        map_attribute "name", to: :name
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
