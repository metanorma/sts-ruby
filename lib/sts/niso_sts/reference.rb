# frozen_string_literal: true

module Sts
  module NisoSts
    class Reference < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :mixed_citation, ::Sts::NisoSts::MixedCitation
      attribute :element_citation, ::Sts::NisoSts::ElementCitation
      attribute :nlm_citation, ::Sts::NisoSts::NlmCitation
      attribute :citation_alternatives, ::Sts::NisoSts::CitationAlternatives
      attribute :std, ::Sts::NisoSts::ReferenceStandard, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true

      xml do
        element "ref"
        ordered
        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_element "label", to: :label
        map_element "std", to: :std
        map_element "mixed-citation", to: :mixed_citation
        map_element "element-citation", to: :element_citation
        map_element "nlm-citation", to: :nlm_citation
        map_element "citation-alternatives", to: :citation_alternatives
        map_element "editing-instruction", to: :editing_instruction
        map_element "non-normative-note", to: :non_normative_note
        map_element "normative-note", to: :normative_note
        map_element "non-normative-example", to: :non_normative_example
        map_element "normative-example", to: :normative_example
        map_element "notes-group", to: :notes_group
      end
    end
  end
end
