# frozen_string_literal: true

module Sts
  module NisoSts
    class Attrib < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :std, ::Sts::NisoSts::ReferenceStandard, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "attrib"
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "sub", to: :sub
        map_element "sup", to: :sup
        map_element "underline", to: :underline
        map_element "ext-link", to: :ext_link
        map_element "std", to: :std
        map_element "xref", to: :xref
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
