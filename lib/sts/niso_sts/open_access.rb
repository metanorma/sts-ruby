# frozen_string_literal: true

module Sts
  module NisoSts
    class OpenAccess < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      xml do
        element "open-access"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        ordered
      end
    end
  end
end
