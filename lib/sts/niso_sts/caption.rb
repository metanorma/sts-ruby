# frozen_string_literal: true

# rubocop:disable Layout/LineLength
# <caption>
#   <title>Overview of risk assessment/risk reduction</title>
#   <p><def-list list-type="footnotes">
#       <def-item>
#         <term>a</term>
#         <def>
#           <p>Refers to <std><std-id-group>
#                 <std-id std-id-link-type="internal-pub-id" std-id-type="dated">e1d167f5</std-id>
#                 <std-id std-id-link-type="fpi" std-id-type="dated">+//ISO 9070/RA::A00007::GE::DIN German
#                   Institute for Standardization::Standards//DOCUMENT ISO 12100-1:2003-11-00//EN</std-id>
#               </std-id-group>ISO 12100-1:2003</std>.</p>
#         </def>
#       </def-item>
#       <def-item>
#         <term>b</term>
#         <def>
#           <p>Refers to this part of ISO 13849.</p>
#         </def>
#       </def-item>
#     </def-list></p>
# </caption>
# rubocop:enable Layout/LineLength

module Sts
  module NisoSts
    class Caption < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :style, :string
      attribute :title, ::Sts::NisoSts::Title
      attribute :paragraphs, ::Sts::NisoSts::Paragraph, collection: true
      attribute :non_normative_note, ::Sts::NisoSts::NonNormativeNote,
                collection: true
      attribute :label, ::Sts::NisoSts::Label
      attribute :list, ::Sts::NisoSts::List, collection: true
      attribute :def_list, ::Sts::NisoSts::DefList, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true
      attribute :normative_note, ::Sts::NisoSts::NormativeNote, collection: true
      attribute :normative_example, ::Sts::NisoSts::NormativeExample,
                collection: true
      attribute :non_normative_example, ::Sts::NisoSts::NonNormativeExample,
                collection: true
      attribute :notes_group, ::Sts::NisoSts::NotesGroup, collection: true

      xml do
        element "caption"
        ordered

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "style", to: :style
        map_element "p", to: :paragraphs
        map_element "non-normative-note", to: :non_normative_note
        map_element "title", to: :title
        map_element "label", to: :label
        map_element "list", to: :list
        map_element "def-list", to: :def_list
        map_element "editing-instruction", to: :editing_instruction
        map_element "normative-note", to: :normative_note
        map_element "normative-example", to: :normative_example
        map_element "non-normative-example", to: :non_normative_example
        map_element "notes-group", to: :notes_group
      end
    end
  end
end
