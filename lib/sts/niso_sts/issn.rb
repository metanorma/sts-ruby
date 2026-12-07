# frozen_string_literal: true

module Sts
  module NisoSts
    class Issn < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :pub_type, :string
      attribute :content_type, :string
      attribute :originator, :string
      attribute :publication_format, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true

      xml do
        element "issn"
        map_attribute "id", to: :id
        mixed_content

        map_attribute "pub-type", to: :pub_type
        map_attribute "content-type", to: :content_type
        map_attribute "originator", to: :originator
        map_attribute "publication-format", to: :publication_format
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
      end
    end
  end
end
