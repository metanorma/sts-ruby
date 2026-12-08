# frozen_string_literal: true

module Sts
  module NisoSts
    class RelatedObject < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :ext_link_type, :string
      attribute :href, :xlink_href
      attribute :id, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :document_id, :string
      attribute :document_id_type, :string
      attribute :document_type, :string
      attribute :link_type, :string
      attribute :object_id, :string
      attribute :object_id_type, :string
      attribute :object_type, :string
      attribute :originator, :string
      attribute :source_id, :string
      attribute :source_id_type, :string
      attribute :source_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true

      xml do
        element "related-object"
        mixed_content

        map_content to: :content
        map_attribute "ext-link-type", to: :ext_link_type
        map_attribute "xlink:href", to: :href
        map_attribute "id", to: :id
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "document-id", to: :document_id
        map_attribute "document-id-type", to: :document_id_type
        map_attribute "document-type", to: :document_type
        map_attribute "link-type", to: :link_type
        map_attribute "object-id", to: :object_id
        map_attribute "object-id-type", to: :object_id_type
        map_attribute "object-type", to: :object_type
        map_attribute "originator", to: :originator
        map_attribute "source-id", to: :source_id
        map_attribute "source-id-type", to: :source_id_type
        map_attribute "source-type", to: :source_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
