# frozen_string_literal: true

module Sts
  module NisoSts
    class FnGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :title, ::Sts::NisoSts::Title, collection: true
      attribute :editing_instruction, ::Sts::NisoSts::EditingInstruction,
                collection: true

      xml do
        element "fn-group"

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "fn", to: :fn
        map_element "label", to: :label
        map_element "title", to: :title
        map_element "editing-instruction", to: :editing_instruction
      end
    end
  end
end
