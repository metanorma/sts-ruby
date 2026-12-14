# frozen_string_literal: true

# <fig id="fig-1" orientation="portrait">
#   <label>Figure 1</label>
#   <caption...>
#   <graphic...>
# </fig>

module Sts
  module NisoSts
    class Figure < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :orientation, :string
      attribute :fig_type, :string
      attribute :custom_type, :string
      attribute :form_type, :string
      attribute :is_form, :string
      attribute :xml_base, :string
      attribute :originator, :string
      attribute :position, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :caption, ::Sts::NisoSts::Caption
      attribute :def_list, ::Sts::NisoSts::DefList
      attribute :label, ::Sts::NisoSts::Label
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :title, ::Sts::NisoSts::Title
      attribute :paragraph, ::Sts::NisoSts::Paragraph, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :table_wrap, ::Sts::TbxIsoTml::TableWrap, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :sts_object_id, ::Sts::NisoSts::ObjectId, collection: true
      attribute :legend, ::Sts::NisoSts::Legend, collection: true
      attribute :kwd_group, ::Sts::NisoSts::KwdGroup, collection: true
      attribute :subj_group, ::Sts::NisoSts::SubjGroup, collection: true
      attribute :alt_text, ::Sts::NisoSts::AltText, collection: true
      attribute :long_desc, ::Sts::NisoSts::LongDesc, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :disp_formula, ::Sts::NisoSts::DisplayFormula, collection: true
      attribute :disp_formula_group, ::Sts::NisoSts::DispFormulaGroup,
                collection: true
      attribute :chem_struct_wrap, ::Sts::NisoSts::ChemStructWrap,
                collection: true
      attribute :fn_group, ::Sts::NisoSts::FnGroup, collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :disp_quote, ::Sts::NisoSts::DispQuote, collection: true
      attribute :speech, ::Sts::NisoSts::Speech, collection: true
      attribute :statement, ::Sts::NisoSts::Statement, collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true
      attribute :list, ::Sts::NisoSts::List, collection: true
      attribute :array, ::Sts::NisoSts::SectionArray, collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true
      attribute :attrib, ::Sts::NisoSts::Attrib, collection: true
      attribute :permissions, ::Sts::NisoSts::Permissions, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "fig"
        ordered

        map_attribute "id", to: :id
        map_attribute "orientation", to: :orientation
        map_attribute "fig-type", to: :fig_type
        map_attribute "custom-type", to: :custom_type
        map_attribute "form-type", to: :form_type
        map_attribute "is-form", to: :is_form
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        map_attribute "position", to: :position
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "label", to: :label
        map_element "caption", to: :caption
        map_element "graphic", to: :graphic
        map_element "def-list", to: :def_list
        map_element "title", to: :title
        map_element "p", to: :paragraph
        map_element "alternatives", to: :alternatives
        map_element "non-normative-note", to: :non_normative_note
        map_element "table-wrap", to: :table_wrap
        map_element "editing-instruction", to: :editing_instruction
        map_element "object-id", to: :sts_object_id
        map_element "legend", to: :legend
        map_element "kwd-group", to: :kwd_group
        map_element "subj-group", to: :subj_group
        map_element "alt-text", to: :alt_text
        map_element "long-desc", to: :long_desc
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        map_element "disp-formula", to: :disp_formula
        map_element "disp-formula-group", to: :disp_formula_group
        map_element "chem-struct-wrap", to: :chem_struct_wrap
        map_element "fn-group", to: :fn_group
        map_element "fn", to: :fn
        map_element "disp-quote", to: :disp_quote
        map_element "speech", to: :speech
        map_element "statement", to: :statement
        map_element "normative-note", to: :normative_note
        map_element "normative-example", to: :normative_example
        map_element "non-normative-example", to: :non_normative_example
        map_element "notes-group", to: :notes_group
        map_element "list", to: :list
        map_element "array", to: :array
        map_element "code", to: :code
        map_element "media", to: :media
        map_element "preformat", to: :preformat
        map_element "attrib", to: :attrib
        map_element "permissions", to: :permissions
      end
    end
  end
end
