# frozen_string_literal: true

module Sts
  module NisoSts
    class PrincipalAwardRecipient < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      xml do
        element "principal-award-recipient"
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
      end
    end
  end
end
