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
      end
    end
  end
end
