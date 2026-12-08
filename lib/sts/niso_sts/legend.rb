# frozen_string_literal: true

module Sts
  module NisoSts
    class Legend < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      attribute :title, ::Sts::NisoSts::Title
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :list, ::Sts::NisoSts::List, collection: true
      attribute :def_list, ::Sts::NisoSts::DefList, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :supplementary_material,
                ::Sts::NisoSts::SupplementaryMaterial, collection: true
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :table_wrap, ::Sts::IsoSts::TableWrap, collection: true

      xml do
        element "legend"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base

        map_content to: :content
        map_element "title", to: :title
        map_element "p", to: :p
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "graphic", to: :graphic
        map_element "supplementary-material",
                    to: :supplementary_material
        map_element "label", to: :label
        map_element "editing-instruction", to: :editing_instruction
        map_element "array", to: :array
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-note", to: :normative_note
        map_element "table-wrap", to: :table_wrap
      end
    end
  end
end
