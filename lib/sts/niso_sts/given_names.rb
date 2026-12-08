# frozen_string_literal: true

module Sts
  module NisoSts
    class GivenNames < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :initials, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true

      xml do
        element "given-names"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "initials", to: :initials
        mixed_content

        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
      end
    end
  end
end
