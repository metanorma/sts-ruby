# frozen_string_literal: true

module Sts
  module NisoSts
    class PubId < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :pub_id_type, :string
      attribute :assigning_authority, :string
      attribute :content, :string
      attribute :custom_type, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string

      xml do
        element "pub-id"

        map_attribute "id", to: :id
        map_attribute "pub-id-type", to: :pub_id_type
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "custom-type", to: :custom_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_content to: :content
      end
    end
  end
end
