# frozen_string_literal: true

module Sts
  module NisoSts
    class Attrib < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "attrib"
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        mixed_content

        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "sup", to: :sup
        map_element "xref", to: :xref
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
