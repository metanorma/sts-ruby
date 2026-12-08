# frozen_string_literal: true

# rubocop:disable-next Metrics/BlockLength
module Sts
  module NisoSts
    class Term < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :rid, :string
      attribute :text, :string, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :uri, :string
      attribute :list, ::Sts::NisoSts::List
      attribute :def_list, ::Sts::NisoSts::DefList
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample
      attribute :inline_formula, ::Sts::NisoSts::InlineFormula, collection: true
      attribute :disp_formula, ::Sts::NisoSts::DisplayFormula, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :std, ::Sts::NisoSts::ReferenceStandard, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink
      attribute :entailed_term, ::Sts::TbxIsoTml::EntailedTerm
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :break, ::Sts::NisoSts::Break, collection: true
      attribute :specific_use, :string,
                values: ["abbreviation", "acronym", "equation", "formula", "fullForm", "symbol", "variant"]
      attribute :term_status, :string,
                values: ["admitted", "non-preferred", "preferred"], collection: true
      attribute :term_type, :string,
                values: ["abbreviation", "acronym", "equation", "formula", "fullForm", "symbol", "variant"]
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      # attribute :lang, :string
      attribute :named_content, ::Sts::NisoSts::NamedContent, collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :inline_supplementary_material, ::Sts::NisoSts::InlineSupplementaryMaterial, collection: true
      attribute :related_article, ::Sts::NisoSts::RelatedArticle, collection: true
      attribute :related_object, ::Sts::NisoSts::RelatedObject, collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :chem_struct, ::Sts::NisoSts::ChemStruct, collection: true
      attribute :tex_math, ::Sts::NisoSts::TexMath, collection: true
      attribute :mml_math, ::Mml::V3::Math, collection: true
      attribute :abbrev, ::Sts::IsoSts::Abbrev, collection: true
      attribute :index_term, ::Sts::NisoSts::IndexTerm, collection: true
      attribute :index_term_range_end, ::Sts::NisoSts::IndexTermRangeEnd, collection: true
      attribute :milestone_end, ::Sts::NisoSts::MilestoneEnd, collection: true
      attribute :milestone_start, ::Sts::NisoSts::MilestoneStart, collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :tbx_entailed_term, ::Sts::TbxIsoTml::EntailedTerm, collection: true
      attribute :disp_formula_group, ::Sts::NisoSts::DispFormulaGroup, collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "term"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "term-status", to: :term_status
        map_attribute "term-type", to: :term_type
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        # map_attribute "xml:lang", to: :lang

        map_content to: :text
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "named-content", to: :named_content
        map_element "non-normative-note", to: :non_normative_note
        map_element "non-normative-example", to: :non_normative_example
        map_element "inline-formula", to: :inline_formula
        map_element "disp-formula", to: :disp_formula
        map_element "ext-link", to: :ext_link
        map_element "entailedTerm", to: :entailed_term
        map_element "uri", to: :uri
        map_element "std", to: :std
        map_element "xref", to: :xref
        map_element "sub", to: :sub
        map_element "sup", to: :sup
        map_element "sc", to: :sc
        map_element "monospace", to: :monospace
        map_element "underline", to: :underline
        map_element "styled-content", to: :styled_content
        map_element "break", to: :break
        map_element "target", to: :target
        map_element "email", to: :email
        map_element "inline-supplementary-material", to: :inline_supplementary_material
        map_element "related-article", to: :related_article
        map_element "related-object", to: :related_object
        map_element "fixed-case", to: :fixed_case
        map_element "num", to: :num
        map_element "overline", to: :overline
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "strike", to: :strike
        map_element "ruby", to: :ruby
        map_element "alternatives", to: :alternatives
        map_element "inline-code", to: :inline_code
        map_element "inline-graphic", to: :inline_graphic
        map_element "inline-media", to: :inline_media
        map_element "private-char", to: :private_char
        map_element "chem-struct", to: :chem_struct
        map_element "tex-math", to: :tex_math
        map_element "mml:math", to: :mml_math
        map_element "abbrev", to: :abbrev
        map_element "index-term", to: :index_term
        map_element "index-term-range-end", to: :index_term_range_end
        map_element "milestone-end", to: :milestone_end
        map_element "milestone-start", to: :milestone_start
        map_element "fn", to: :fn
        map_element "tbx:entailedTerm", to: :tbx_entailed_term
        map_element "disp-formula-group", to: :disp_formula_group
        map_element "array", to: :array
        map_element "code", to: :code
        map_element "graphic", to: :graphic
        map_element "media", to: :media
        map_element "preformat", to: :preformat
      end
    end
  end
end
