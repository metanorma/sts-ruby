# frozen_string_literal: true

module Sts
  module NisoSts
    class Phone < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true

      xml do
        element "phone"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        mixed_content

        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
      end
    end
  end
end
