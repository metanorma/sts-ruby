# frozen_string_literal: true

module Sts
  module NisoSts
    class DispFormulaGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :xml_base, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :disp_formula, ::Sts::NisoSts::DisplayFormula, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :caption, ::Sts::NisoSts::Caption, collection: true
      attribute :legend, ::Sts::NisoSts::Legend, collection: true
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
      attribute :alt_text, ::Sts::NisoSts::AltText, collection: true
      attribute :long_desc, ::Sts::NisoSts::LongDesc, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :disp_formula_group, ::Sts::NisoSts::DispFormulaGroup,
                collection: true

      xml do
        element "disp-formula-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "label", to: :label
        map_element "disp-formula", to: :disp_formula
        map_element "editing-instruction", to: :editing_instruction
        map_element "caption", to: :caption
        map_element "legend", to: :legend
        map_element "kwd-group", to: :kwd_group
        map_element "subj-group", to: :subj_group
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-note", to: :normative_note
        map_element "non-normative-example", to: :non_normative_example
        map_element "normative-example", to: :normative_example
        map_element "notes-group", to: :notes_group
        map_element "alt-text", to: :alt_text
        map_element "long-desc", to: :long_desc
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        map_element "disp-formula-group", to: :disp_formula_group
      end
    end
  end
end
