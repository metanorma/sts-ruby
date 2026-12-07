# frozen_string_literal: true

module Sts
  module NisoSts
    class Def < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :paragraph, ::Sts::NisoSts::Paragraph

      xml do
        element "def"

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "p", to: :paragraph
      end
    end
  end
end
