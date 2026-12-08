# frozen_string_literal: true

module Sts
  module NisoSts
    class Fn < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :fn_type, :string
      attribute :specific_use, :string
      attribute :symbol, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :paragraph, ::Sts::NisoSts::Paragraph, collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true

      xml do
        element "fn"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "fn-type", to: :fn_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "symbol", to: :symbol
        map_attribute "xml:lang", to: :xml_lang

        map_element "label", to: :label
        map_element "p", to: :paragraph
        map_element "normative-note", to: :normative_note
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-example", to: :normative_example
        map_element "non-normative-example", to: :non_normative_example
        map_element "notes-group", to: :notes_group
      end
    end
  end
end
