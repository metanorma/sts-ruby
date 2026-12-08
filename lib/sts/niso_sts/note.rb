# frozen_string_literal: true

module Sts
  module NisoSts
    class Note < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :xml_lang, :string
      attribute :specific_use, :string
      attribute :symbol, :string
      attribute :xml_base, :string
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :label, ::Sts::NisoSts::Label
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true
      attribute :product, ::Sts::NisoSts::Product, collection: true

      xml do
        element "note"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "specific-use", to: :specific_use
        map_attribute "symbol", to: :symbol
        map_attribute "xml:base", to: :xml_base

        map_element "p", to: :p
        map_element "label", to: :label
        map_element "normative-note", to: :normative_note
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-example", to: :normative_example
        map_element "non-normative-example", to: :non_normative_example
        map_element "notes-group", to: :notes_group
        map_element "product", to: :product
      end
    end
  end
end
