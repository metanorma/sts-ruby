# frozen_string_literal: true

module Sts
  module NisoSts
    class TermDisplay < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :term, ::Sts::NisoSts::Term, collection: true
      attribute :definition, ::Sts::NisoSts::Def
      attribute :term_display_string, :string, collection: true
      attribute :list, ::Sts::NisoSts::List, collection: true
      attribute :def_list, ::Sts::NisoSts::DefList, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :label, ::Sts::NisoSts::Label
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :related_term, ::Sts::NisoSts::RelatedTerm, collection: true
      attribute :title, ::Sts::NisoSts::Title, collection: true
      attribute :part_of_speech, ::Sts::NisoSts::PartOfSpeech, collection: true
      attribute :pronunciation, ::Sts::NisoSts::Pronunciation, collection: true
      attribute :term_source, ::Sts::NisoSts::TermSource, collection: true
      attribute :address, ::Sts::NisoSts::Address, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives, collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :boxed_text, ::Sts::NisoSts::BoxedText, collection: true
      attribute :chem_struct_wrap, ::Sts::NisoSts::ChemStructWrap,
                collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :fig, ::Sts::NisoSts::Figure, collection: true
      attribute :fig_group, ::Sts::NisoSts::FigGroup, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true
      attribute :supplementary_material, ::Sts::NisoSts::SupplementaryMaterial,
                collection: true
      attribute :table_wrap, ::Sts::IsoSts::TableWrap, collection: true
      attribute :table_wrap_group, ::Sts::NisoSts::TableWrapGroup,
                collection: true
      attribute :disp_formula, ::Sts::NisoSts::DisplayFormula, collection: true
      attribute :disp_formula_group, ::Sts::NisoSts::DispFormulaGroup,
                collection: true
      attribute :tex_math, ::Sts::NisoSts::TexMath, collection: true
      attribute :mml_math, ::Mml::V3::Math, collection: true
      attribute :related_article, ::Sts::NisoSts::RelatedArticle,
                collection: true
      attribute :related_object, ::Sts::NisoSts::RelatedObject, collection: true
      attribute :disp_quote, ::Sts::NisoSts::DispQuote, collection: true
      attribute :speech, ::Sts::NisoSts::Speech, collection: true
      attribute :statement, ::Sts::NisoSts::Statement, collection: true
      attribute :verse_group, ::Sts::NisoSts::VerseGroup, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "term-display"
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_element "term", to: :term
        map_element "def", to: :definition
        map_element "term-display-string", to: :term_display_string
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "xref", to: :xref
        map_element "label", to: :label
        map_element "p", to: :p
        map_element "non-normative-note", to: :non_normative_note
        map_element "non-normative-example", to: :non_normative_example
        map_element "related-term", to: :related_term
        map_element "title", to: :title
        map_element "part-of-speech", to: :part_of_speech
        map_element "pronunciation", to: :pronunciation
        map_element "term-source", to: :term_source
        map_element "address", to: :address
        map_element "alternatives", to: :alternatives
        map_element "array", to: :array
        map_element "boxed-text", to: :boxed_text
        map_element "chem-struct-wrap", to: :chem_struct_wrap
        map_element "code", to: :code
        map_element "fig", to: :fig
        map_element "fig-group", to: :fig_group
        map_element "graphic", to: :graphic
        map_element "media", to: :media
        map_element "normative-note", to: :normative_note
        map_element "normative-example", to: :normative_example
        map_element "notes-group", to: :notes_group
        map_element "preformat", to: :preformat
        map_element "supplementary-material", to: :supplementary_material
        map_element "table-wrap", to: :table_wrap
        map_element "table-wrap-group", to: :table_wrap_group
        map_element "disp-formula", to: :disp_formula
        map_element "disp-formula-group", to: :disp_formula_group
        map_element "tex-math", to: :tex_math
        map_element "mml:math", to: :mml_math
        map_element "related-article", to: :related_article
        map_element "related-object", to: :related_object
        map_element "disp-quote", to: :disp_quote
        map_element "speech", to: :speech
        map_element "statement", to: :statement
        map_element "verse-group", to: :verse_group
      end
    end
  end
end
