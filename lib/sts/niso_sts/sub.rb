# frozen_string_literal: true

module Sts
  module NisoSts
    class Sub < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :arrange, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true

      xml do
        element "sub"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "arrange", to: :arrange
        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "underline", to: :underline
        map_element "monospace", to: :monospace
        map_element "styled-content", to: :styled_content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
