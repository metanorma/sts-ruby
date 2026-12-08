# frozen_string_literal: true

module Sts
  module NisoSts
    class Abstract < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :originator, :string
      attribute :abstract_type, :string
      attribute :lang, Lutaml::Xml::W3c::XmlLangType
      attribute :title, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true
      attribute :sec, ::Sts::NisoSts::Section, collection: true
      attribute :term_sec, ::Sts::NisoSts::TermSection, collection: true

      xml do
        element "abstract"
        ordered

        map_attribute "id", to: :id
        map_attribute "originator", to: :originator
        map_attribute "abstract-type", to: :abstract_type
        map_attribute "xml:lang", to: :lang
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_element "title", to: :title
        map_element "p", to: :p
        map_element "label", to: :label
        map_element "editing-instruction", to: :editing_instruction
        map_element "normative-note", to: :normative_note
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-example", to: :normative_example
        map_element "non-normative-example", to: :non_normative_example
        map_element "notes-group", to: :notes_group
        map_element "sec", to: :sec
        map_element "term-sec", to: :term_sec
      end
    end
  end
end
