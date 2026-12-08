# frozen_string_literal: true

module Sts
  module NisoSts
    class List < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :list_type, :string
      attribute :content_type, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :style_detail, :string
      attribute :xml_base, :string
      attribute :continued_from, :string
      attribute :list_content, :string
      attribute :prefix_word, :string
      attribute :xml_lang, :string
      attribute :list_item, ::Sts::NisoSts::ListItem, collection: true
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :title, ::Sts::NisoSts::Title, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true

      xml do
        element "list"
        ordered

        map_attribute "id", to: :id
        map_attribute "list-type", to: :list_type
        map_attribute "content-type", to: :content_type
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "style-detail", to: :style_detail
        map_attribute "xml:base", to: :xml_base
        map_attribute "continued-from", to: :continued_from
        map_attribute "list-content", to: :list_content
        map_attribute "prefix-word", to: :prefix_word
        map_attribute "xml:lang", to: :xml_lang
        map_element "list-item", to: :list_item
        map_element "label", to: :label
        map_element "title", to: :title
        map_element "editing-instruction", to: :editing_instruction
      end
    end
  end
end
