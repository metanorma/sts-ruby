# frozen_string_literal: true

module Sts
  module NisoSts
    class Alternatives < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :originator, :string
      attribute :sts_object_id, ::Sts::NisoSts::ObjectId, collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :chem_struct, ::Sts::NisoSts::ChemStruct, collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :inline_supplementary_material,
                ::Sts::NisoSts::InlineSupplementaryMaterial, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :supplementary_material, ::Sts::NisoSts::SupplementaryMaterial,
                collection: true
      attribute :table, ::Sts::IsoSts::Table, collection: true
      attribute :textual_form, ::Sts::NisoSts::TextualForm, collection: true
      attribute :tex_math, ::Sts::NisoSts::TexMath, collection: true
      attribute :mml_math, ::Mml::V3::Math, collection: true
      xml do
        element "alternatives"
        map_element "object-id", to: :sts_object_id
        map_element "array", to: :array
        map_element "chem-struct", to: :chem_struct
        map_element "code", to: :code
        map_element "graphic", to: :graphic
        map_element "inline-code", to: :inline_code
        map_element "inline-graphic", to: :inline_graphic
        map_element "inline-media", to: :inline_media
        map_element "inline-supplementary-material",
                    to: :inline_supplementary_material
        map_element "media", to: :media
        map_element "preformat", to: :preformat
        map_element "private-char", to: :private_char
        map_element "supplementary-material", to: :supplementary_material
        map_element "table", to: :table
        map_element "textual-form", to: :textual_form
        map_element "tex-math", to: :tex_math
        map_element "mml:math", to: :mml_math
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        ordered
      end
    end
  end
end
