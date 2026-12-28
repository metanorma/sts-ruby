# frozen_string_literal: true

module Sts
  module IeeeSts
    class Standard < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_lang, :string
      attribute :dtd_version, :string
      attribute :specific_use, :string
      attribute :revision, :string
      attribute :front, ::Sts::IeeeSts::Front
      attribute :body, ::Sts::IeeeSts::Body
      attribute :back, ::Sts::IeeeSts::Back

      xml do
        element "standard"
        ordered
        namespace_scope [
          { namespace: ::Lutaml::Xml::W3c::XlinkNamespace, declare: :always },
          { namespace: ::Mml::Namespace, declare: :always },
          { namespace: ::Sts::Namespaces::TbxNamespace, declare: :always },
          { namespace: ::Sts::IeeeSts::AliNamespace, declare: :always },
        ]
        map_attribute "id", to: :id
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "dtd-version", to: :dtd_version
        map_attribute "specific-use", to: :specific_use
        map_attribute "revision", to: :revision

        map_element "front", to: :front
        map_element "body", to: :body
        map_element "back", to: :back
      end
    end
  end
end
