# frozen_string_literal: true

module Sts
  module NisoSts
    class AuthorComment < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string
      xml do
        element "author-comment"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base
      end
    end
  end
end
