# frozen_string_literal: true

module Sts
  module NisoSts
    class Paragraph < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :originator, :string
      attribute :style_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :xml_lang, :string
      attribute :text, :string, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :list, ::Sts::NisoSts::List, collection: true
      attribute :def_list, ::Sts::NisoSts::DefList, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :inline_formula, ::Sts::NisoSts::InlineFormula, collection: true
      attribute :disp_formula, ::Sts::NisoSts::DisplayFormula, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :std, ::Sts::NisoSts::ReferenceStandard, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :entailed_term, ::Sts::TbxIsoTml::EntailedTerm, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :break, ::Sts::NisoSts::Break, collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :target, ::Sts::NisoSts::Target, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :inline_supplementary_material,
                ::Sts::NisoSts::InlineSupplementaryMaterial, collection: true
      attribute :related_article, ::Sts::NisoSts::RelatedArticle,
                collection: true
      attribute :related_object, ::Sts::NisoSts::RelatedObject, collection: true
      attribute :address, ::Sts::NisoSts::Address, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives, collection: true
      attribute :boxed_text, ::Sts::NisoSts::BoxedText, collection: true
      attribute :chem_struct_wrap, ::Sts::NisoSts::ChemStructWrap,
                collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :fig, ::Sts::NisoSts::Figure, collection: true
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
      attribute :citation_alternatives, ::Sts::NisoSts::CitationAlternatives,
                collection: true
      attribute :element_citation, ::Sts::NisoSts::ElementCitation,
                collection: true
      attribute :mixed_citation, ::Sts::NisoSts::MixedCitation, collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :award_id, ::Sts::NisoSts::AwardId, collection: true
      attribute :funding_source, ::Sts::NisoSts::FundingSource, collection: true
      attribute :open_access, ::Sts::NisoSts::OpenAccess, collection: true
      attribute :chem_struct, ::Sts::NisoSts::ChemStruct, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :tex_math, ::Sts::NisoSts::TexMath, collection: true
      attribute :mml_math, ::Mml::V3::Math, collection: true
      attribute :abbrev, ::Sts::IsoSts::Abbrev, collection: true
      attribute :index_term, ::Sts::NisoSts::IndexTerm, collection: true
      attribute :index_term_range_end, ::Sts::NisoSts::IndexTermRangeEnd,
                collection: true
      attribute :milestone_end, ::Sts::NisoSts::MilestoneEnd, collection: true
      attribute :milestone_start, ::Sts::NisoSts::MilestoneStart,
                collection: true
      attribute :ref_list, ::Sts::NisoSts::ReferenceList, collection: true
      attribute :disp_quote, ::Sts::NisoSts::DispQuote, collection: true
      attribute :speech, ::Sts::NisoSts::Speech, collection: true
      attribute :statement, ::Sts::NisoSts::Statement, collection: true
      attribute :verse_group, ::Sts::NisoSts::VerseGroup, collection: true
      attribute :tbx_entailed_term, ::Sts::TbxIsoTml::EntailedTerm,
                collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "p"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "originator", to: :originator
        map_attribute "style-type", to: :style_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :text
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "styled-content", to: :styled_content
        map_element "list", to: :list
        map_element "def-list", to: :def_list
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
        map_element "break", to: :break
        map_element "fn", to: :fn
        map_element "graphic", to: :graphic
        map_element "preformat", to: :preformat
        map_element "array", to: :array
        map_element "overline", to: :overline
        map_element "target", to: :target
        map_element "named-content", to: :named_content
        map_element "email", to: :email
        map_element "inline-supplementary-material",
                    to: :inline_supplementary_material
        map_element "related-article", to: :related_article
        map_element "related-object", to: :related_object
        map_element "address", to: :address
        map_element "alternatives", to: :alternatives
        map_element "boxed-text", to: :boxed_text
        map_element "chem-struct-wrap", to: :chem_struct_wrap
        map_element "code", to: :code
        map_element "fig", to: :fig
        map_element "fig-group", to: :fig_group
        map_element "media", to: :media
        map_element "normative-note", to: :normative_note
        map_element "normative-example", to: :normative_example
        map_element "notes-group", to: :notes_group
        map_element "supplementary-material", to: :supplementary_material
        map_element "table-wrap", to: :table_wrap
        map_element "table-wrap-group", to: :table_wrap_group
        map_element "disp-formula-group", to: :disp_formula_group
        map_element "citation-alternatives", to: :citation_alternatives
        map_element "element-citation", to: :element_citation
        map_element "mixed-citation", to: :mixed_citation
        map_element "fixed-case", to: :fixed_case
        map_element "num", to: :num
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "strike", to: :strike
        map_element "ruby", to: :ruby
        map_element "award-id", to: :award_id
        map_element "funding-source", to: :funding_source
        map_element "open-access", to: :open_access
        map_element "chem-struct", to: :chem_struct
        map_element "inline-code", to: :inline_code
        map_element "inline-graphic", to: :inline_graphic
        map_element "inline-media", to: :inline_media
        map_element "private-char", to: :private_char
        map_element "tex-math", to: :tex_math
        map_element "mml:math", to: :mml_math
        map_element "abbrev", to: :abbrev
        map_element "index-term", to: :index_term
        map_element "index-term-range-end", to: :index_term_range_end
        map_element "milestone-end", to: :milestone_end
        map_element "milestone-start", to: :milestone_start
        map_element "ref-list", to: :ref_list
        map_element "disp-quote", to: :disp_quote
        map_element "speech", to: :speech
        map_element "statement", to: :statement
        map_element "verse-group", to: :verse_group
        map_element "tbx:entailedTerm", to: :tbx_entailed_term
      end
    end
  end
end
