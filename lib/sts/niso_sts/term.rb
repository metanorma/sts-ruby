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

      # rubocop:disable Metrics/BlockLength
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
      end
      # rubocop:enable Metrics/BlockLength
    end
  end
end
