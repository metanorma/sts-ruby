# frozen_string_literal: true

module Sts
  module NisoSts
    class TermDisplayString < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :rendering_hint, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :break, ::Sts::NisoSts::Break, collection: true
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
      attribute :chem_struct, ::Sts::NisoSts::ChemStruct, collection: true
      attribute :inline_formula, ::Sts::NisoSts::InlineFormula, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :tex_math, ::Sts::NisoSts::TexMath, collection: true
      attribute :mml_math, ::Mml::V3::Math, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :part_of_speech, ::Sts::NisoSts::PartOfSpeech, collection: true
      attribute :pronunciation, ::Sts::NisoSts::Pronunciation, collection: true
      attribute :related_term, ::Sts::NisoSts::RelatedTerm, collection: true
      attribute :term, ::Sts::NisoSts::Term, collection: true
      attribute :term_source, ::Sts::NisoSts::TermSource, collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :target, ::Sts::NisoSts::Target, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :xref, ::Sts::IsoSts::Xref, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "term-display-string"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "rendering-hint", to: :rendering_hint
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "break", to: :break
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
        map_element "chem-struct", to: :chem_struct
        map_element "inline-formula", to: :inline_formula
        map_element "inline-graphic", to: :inline_graphic
        map_element "private-char", to: :private_char
        map_element "inline-code", to: :inline_code
        map_element "inline-media", to: :inline_media
        map_element "tex-math", to: :tex_math
        map_element "mml:math", to: :mml_math
        map_element "named-content", to: :named_content
        map_element "styled-content", to: :styled_content
        map_element "sub", to: :sub
        map_element "sup", to: :sup
        map_element "part-of-speech", to: :part_of_speech
        map_element "pronunciation", to: :pronunciation
        map_element "related-term", to: :related_term
        map_element "term", to: :term
        map_element "term-source", to: :term_source
        map_element "fn", to: :fn
        map_element "ext-link", to: :ext_link
        map_element "target", to: :target
        map_element "uri", to: :uri
        map_element "xref", to: :xref
      end
    end
  end
end
