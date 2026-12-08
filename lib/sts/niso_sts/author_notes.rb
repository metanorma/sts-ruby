# frozen_string_literal: true

module Sts
  module NisoSts
    class AuthorNotes < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_lang, :string
      attribute :specific_use, :string
      attribute :rid, :string
      attribute :xml_base, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :title, ::Sts::NisoSts::Title
      attribute :corresp, ::Sts::NisoSts::Corresp, collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true

      xml do
        element "author-notes"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "specific-use", to: :specific_use
        map_attribute "rid", to: :rid
        map_attribute "xml:base", to: :xml_base

        map_element "label", to: :label
        map_element "title", to: :title
        map_element "corresp", to: :corresp
        map_element "fn", to: :fn
        map_element "p", to: :p
        map_element "normative-note", to: :normative_note
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-example", to: :normative_example
        map_element "non-normative-example", to: :non_normative_example
        map_element "notes-group", to: :notes_group
      end
    end
  end
end
