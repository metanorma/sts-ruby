# frozen_string_literal: true

module Sts
  module NisoSts
    class Preformat < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :preformat_type, :string
      attribute :xml_space, :string
      attribute :language, :string
      attribute :orientation, :string
      attribute :position, :string
      attribute :custom_type, :string
      attribute :form_type, :string
      attribute :is_form, :string
      attribute :xml_base, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :std, ::Sts::NisoSts::ReferenceStandard, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :inline_formula, ::Sts::NisoSts::InlineFormula, collection: true
      attribute :break, ::Sts::NisoSts::Break, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      attribute :alt_text, ::Sts::NisoSts::AltText, collection: true
      attribute :long_desc, ::Sts::NisoSts::LongDesc, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :citation_alternatives, ::Sts::NisoSts::CitationAlternatives,
                collection: true
      attribute :element_citation, ::Sts::NisoSts::ElementCitation,
                collection: true
      attribute :mixed_citation, ::Sts::NisoSts::MixedCitation, collection: true
      attribute :attrib, ::Sts::NisoSts::Attrib, collection: true
      attribute :permissions, ::Sts::NisoSts::Permissions, collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :abbrev, ::Sts::IsoSts::Abbrev, collection: true
      attribute :index_term, ::Sts::NisoSts::IndexTerm, collection: true
      attribute :index_term_range_end, ::Sts::NisoSts::IndexTermRangeEnd,
                collection: true
      attribute :milestone_end, ::Sts::NisoSts::MilestoneEnd, collection: true
      attribute :milestone_start, ::Sts::NisoSts::MilestoneStart,
                collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :tbx_entailed_term, ::Sts::TbxIsoTml::EntailedTerm,
                collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "preformat"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "preformat-type", to: :preformat_type
        map_attribute "xml:space", to: :xml_space
        map_attribute "language", to: :language
        map_attribute "orientation", to: :orientation
        map_attribute "position", to: :position
        map_attribute "custom-type", to: :custom_type
        map_attribute "form-type", to: :form_type
        map_attribute "is-form", to: :is_form
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "underline", to: :underline
        map_element "styled-content", to: :styled_content
        map_element "std", to: :std
        map_element "xref", to: :xref
        map_element "sub", to: :sub
        map_element "sup", to: :sup
        map_element "sc", to: :sc
        map_element "monospace", to: :monospace
        map_element "ext-link", to: :ext_link
        map_element "inline-formula", to: :inline_formula
        map_element "break", to: :break
        map_element "named-content", to: :named_content
        map_element "target", to: :target
        map_element "alt-text", to: :alt_text
        map_element "long-desc", to: :long_desc
        map_element "email", to: :email
        map_element "uri", to: :uri
        map_element "citation-alternatives", to: :citation_alternatives
        map_element "element-citation", to: :element_citation
        map_element "mixed-citation", to: :mixed_citation
        map_element "attrib", to: :attrib
        map_element "permissions", to: :permissions
        map_element "fixed-case", to: :fixed_case
        map_element "num", to: :num
        map_element "overline", to: :overline
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "strike", to: :strike
        map_element "ruby", to: :ruby
        map_element "inline-graphic", to: :inline_graphic
        map_element "private-char", to: :private_char
        map_element "inline-code", to: :inline_code
        map_element "inline-media", to: :inline_media
        map_element "abbrev", to: :abbrev
        map_element "index-term", to: :index_term
        map_element "index-term-range-end", to: :index_term_range_end
        map_element "milestone-end", to: :milestone_end
        map_element "milestone-start", to: :milestone_start
        map_element "fn", to: :fn
        map_element "tbx:entailedTerm", to: :tbx_entailed_term
      end
    end
  end
end
