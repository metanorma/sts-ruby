# frozen_string_literal: true

module Sts
  module NisoSts
    class ReferenceStandard < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :type, :string
      attribute :std_id, :string
      attribute :content, :string, collection: true
      attribute :std_ref, ::Sts::NisoSts::StandardRef, collection: true
      attribute :title, :string
      attribute :custom_type, :string
      attribute :hreflang, :string
      attribute :use_type, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :std_id_group, ::Sts::NisoSts::StdIdGroup, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true

      xml do
        element "std"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "type", to: :type
        map_attribute "std-id", to: :std_id
        map_attribute "custom-type", to: :custom_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "use-type", to: :use_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type

        map_element "std-ref", to: :std_ref
        map_element "fn", to: :fn
        map_element "title", to: :title
        map_element "std-id-group", to: :std_id_group
        map_element "xref", to: :xref
        map_element "bold", to: :bold

        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
