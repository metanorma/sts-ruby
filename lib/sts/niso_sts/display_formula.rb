# frozen_string_literal: true

module Sts
  module NisoSts
    class DisplayFormula < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :break_, ::Sts::NisoSts::Break, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :label, ::Sts::NisoSts::Label
      attribute :math, ::Mml::V3::Math
      attribute :inline_formula, ::Sts::NisoSts::InlineFormula, collection: true
      attribute :tex_math, ::Sts::NisoSts::TexMath
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives
      attribute :caption, ::Sts::NisoSts::Caption
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :target, ::Sts::NisoSts::Target, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :alt_text, ::Sts::NisoSts::AltText, collection: true
      attribute :long_desc, ::Sts::NisoSts::LongDesc, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :legend, ::Sts::NisoSts::Legend, collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :chem_struct, ::Sts::NisoSts::ChemStruct, collection: true
      attribute :kwd_group, ::Sts::NisoSts::KwdGroup, collection: true
      attribute :subj_group, ::Sts::NisoSts::SubjGroup, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true
      attribute :mml_math, ::Mml::V3::Math, collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "disp-formula"

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base

        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "sub", to: :sub
        map_element "sup", to: :sup
        map_element "break", to: :break_
        map_element "ext-link", to: :ext_link
        map_element "inline-graphic", to: :inline_graphic
        map_element "private-char", to: :private_char
        map_element "named-content", to: :named_content
        map_element "styled-content", to: :styled_content
        map_element "label", to: :label
        map_element "math", to: :math
        map_element "inline-formula", to: :inline_formula
        map_element "tex-math", to: :tex_math
        map_element "graphic", to: :graphic
        map_element "alternatives", to: :alternatives
        map_element "caption", to: :caption
        map_element "fn", to: :fn
        map_element "target", to: :target
        map_element "xref", to: :xref
        map_element "alt-text", to: :alt_text
        map_element "long-desc", to: :long_desc
        map_element "email", to: :email
        map_element "uri", to: :uri
        map_element "legend", to: :legend
        map_element "fixed-case", to: :fixed_case
        map_element "monospace", to: :monospace
        map_element "num", to: :num
        map_element "overline", to: :overline
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "sc", to: :sc
        map_element "strike", to: :strike
        map_element "underline", to: :underline
        map_element "ruby", to: :ruby
        map_element "inline-code", to: :inline_code
        map_element "inline-media", to: :inline_media
        map_element "chem-struct", to: :chem_struct
        map_element "kwd-group", to: :kwd_group
        map_element "subj-group", to: :subj_group
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-note", to: :normative_note
        map_element "non-normative-example", to: :non_normative_example
        map_element "normative-example", to: :normative_example
        map_element "notes-group", to: :notes_group
        map_element "mml:math", to: :mml_math
        map_element "array", to: :array
        map_element "code", to: :code
        map_element "media", to: :media
        map_element "preformat", to: :preformat
      end
    end
  end
end
