# frozen_string_literal: true

module Sts
  module TbxIsoTml
    class UsageNote < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :script, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true

      xml do
        element "usageNote"
        namespace ::Sts::Namespaces::TbxNamespace
        mixed_content

        map_attribute "id", to: :id
        map_attribute "script", to: :script
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
      end
    end
  end
end
