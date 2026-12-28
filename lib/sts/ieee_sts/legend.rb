# frozen_string_literal: true

module Sts
  module IeeeSts
    class Legend < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :title, ::Sts::IsoSts::Title
      attribute :paragraph, ::Sts::IeeeSts::Paragraph, collection: true
      attribute :list, ::Sts::IeeeSts::List, collection: true
      attribute :def_list, ::Sts::IeeeSts::DefList, collection: true

      xml do
        element "legend"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "title", to: :title
        map_element "p", to: :paragraph
        map_element "list", to: :list
        map_element "def-list", to: :def_list
      end
    end
  end
end
