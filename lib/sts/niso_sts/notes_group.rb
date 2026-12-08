# frozen_string_literal: true

module Sts
  module NisoSts
    class NotesGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :originator, :string
      attribute :xml_base, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :title, ::Sts::NisoSts::Title
      attribute :notes, ::Sts::NisoSts::Notes, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true

      xml do
        element "notes-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "originator", to: :originator
        map_attribute "xml:base", to: :xml_base

        map_element "label", to: :label
        map_element "title", to: :title
        map_element "notes", to: :notes
        map_element "editing-instruction", to: :editing_instruction
        map_element "p", to: :p
        map_element "non-normative-note", to: :non_normative_note
        map_element "non-normative-example", to: :non_normative_example
        map_element "normative-note", to: :normative_note
        map_element "normative-example", to: :normative_example
      end
    end
  end
end
