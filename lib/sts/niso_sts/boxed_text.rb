# frozen_string_literal: true

module Sts
  module NisoSts
    class BoxedText < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :form_type, :string
      attribute :is_form, :string
      attribute :orientation, :string
      attribute :originator, :string
      attribute :position, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :custom_type, :string
      attribute :xml_base, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :caption, ::Sts::NisoSts::Caption
      attribute :paragraphs, ::Sts::NisoSts::Paragraph, collection: true
      attribute :list, ::Sts::NisoSts::List, collection: true
      attribute :def_list, ::Sts::NisoSts::DefList, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true
      attribute :fig, ::Sts::NisoSts::Figure, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :disp_formula, ::Sts::NisoSts::DisplayFormula, collection: true
      attribute :disp_quote, ::Sts::NisoSts::DispQuote, collection: true
      attribute :sec, ::Sts::NisoSts::Section, collection: true
      attribute :fn_group, ::Sts::NisoSts::FnGroup, collection: true
      attribute :ref_list, ::Sts::NisoSts::ReferenceList, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :attrib, ::Sts::NisoSts::Attrib, collection: true
      attribute :permissions, ::Sts::NisoSts::Permissions, collection: true
      attribute :sec_meta, ::Sts::NisoSts::SecMeta, collection: true
      attribute :sts_object_id, ::Sts::NisoSts::ObjectId, collection: true
      attribute :legend, ::Sts::NisoSts::Legend, collection: true
      attribute :address, ::Sts::NisoSts::Address, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives, collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :boxed_text, ::Sts::NisoSts::BoxedText, collection: true
      attribute :chem_struct_wrap, ::Sts::NisoSts::ChemStructWrap,
                collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :fig_group, ::Sts::NisoSts::FigGroup, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true
      attribute :supplementary_material, ::Sts::NisoSts::SupplementaryMaterial,
                collection: true
      attribute :table_wrap, ::Sts::IsoSts::TableWrap, collection: true
      attribute :table_wrap_group, ::Sts::NisoSts::TableWrapGroup,
                collection: true
      attribute :disp_formula_group, ::Sts::NisoSts::DispFormulaGroup,
                collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :tex_math, ::Sts::NisoSts::TexMath, collection: true
      attribute :mml_math, ::Mml::V3::Math, collection: true
      attribute :related_article, ::Sts::NisoSts::RelatedArticle,
                collection: true
      attribute :related_object, ::Sts::NisoSts::RelatedObject, collection: true
      attribute :speech, ::Sts::NisoSts::Speech, collection: true
      attribute :statement, ::Sts::NisoSts::Statement, collection: true
      attribute :verse_group, ::Sts::NisoSts::VerseGroup, collection: true
      attribute :glossary, ::Sts::NisoSts::Glossary, collection: true
      attribute :term_sec, ::Sts::NisoSts::TermSection, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "boxed-text"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "form-type", to: :form_type
        map_attribute "is-form", to: :is_form
        map_attribute "orientation", to: :orientation
        map_attribute "originator", to: :originator
        map_attribute "position", to: :position
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "custom-type", to: :custom_type
        map_attribute "xml:base", to: :xml_base

        map_element "label", to: :label
        map_element "caption", to: :caption
        map_element "p", to: :paragraphs
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "preformat", to: :preformat
        map_element "fig", to: :fig
        map_element "graphic", to: :graphic
        map_element "disp-formula", to: :disp_formula
        map_element "disp-quote", to: :disp_quote
        map_element "sec", to: :sec
        map_element "fn-group", to: :fn_group
        map_element "ref-list", to: :ref_list
        map_element "non-normative-note", to: :non_normative_note
        map_element "non-normative-example", to: :non_normative_example
        map_element "attrib", to: :attrib
        map_element "permissions", to: :permissions
        map_element "sec-meta", to: :sec_meta
        map_element "object-id", to: :sts_object_id
        map_element "legend", to: :legend
        map_element "address", to: :address
        map_element "alternatives", to: :alternatives
        map_element "array", to: :array
        map_element "boxed-text", to: :boxed_text
        map_element "chem-struct-wrap", to: :chem_struct_wrap
        map_element "code", to: :code
        map_element "fig-group", to: :fig_group
        map_element "media", to: :media
        map_element "normative-note", to: :normative_note
        map_element "normative-example", to: :normative_example
        map_element "notes-group", to: :notes_group
        map_element "supplementary-material", to: :supplementary_material
        map_element "table-wrap", to: :table_wrap
        map_element "table-wrap-group", to: :table_wrap_group
        map_element "disp-formula-group", to: :disp_formula_group
        map_element "editing-instruction", to: :editing_instruction
        map_element "tex-math", to: :tex_math
        map_element "mml:math", to: :mml_math
        map_element "related-article", to: :related_article
        map_element "related-object", to: :related_object
        map_element "speech", to: :speech
        map_element "statement", to: :statement
        map_element "verse-group", to: :verse_group
        map_element "glossary", to: :glossary
        map_element "term-sec", to: :term_sec
      end
    end
  end
end
