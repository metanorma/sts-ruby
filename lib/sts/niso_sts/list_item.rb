# frozen_string_literal: true

module Sts
  module NisoSts
    class ListItem < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :list, ::Sts::NisoSts::List, collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :title, ::Sts::NisoSts::Title, collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true
      attribute :def_list, ::Sts::NisoSts::DefList, collection: true

      xml do
        element "list-item"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_element "label", to: :label
        map_element "list", to: :list
        map_element "non-normative-example", to: :non_normative_example
        map_element "non-normative-note", to: :non_normative_note
        map_element "p", to: :p
        map_element "title", to: :title
        map_element "normative-note", to: :normative_note
        map_element "normative-example", to: :normative_example
        map_element "notes-group", to: :notes_group
        map_element "def-list", to: :def_list
      end
    end
  end
end
