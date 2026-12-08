# frozen_string_literal: true

module Sts
  module NisoSts
    class Name < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :name_style, :string
      attribute :content_type, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :surname, ::Sts::NisoSts::Surname
      attribute :given_names, ::Sts::NisoSts::GivenNames
      attribute :prefix, ::Sts::NisoSts::Prefix
      attribute :suffix, ::Sts::NisoSts::Suffix

      xml do
        element "name"
        map_attribute "id", to: :id
        ordered

        map_attribute "name-style", to: :name_style
        map_attribute "content-type", to: :content_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_element "surname", to: :surname
        map_element "given-names", to: :given_names
        map_element "prefix", to: :prefix
        map_element "suffix", to: :suffix
      end
    end
  end
end
