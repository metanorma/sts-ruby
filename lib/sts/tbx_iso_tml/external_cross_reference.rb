# frozen_string_literal: true

module Sts
  module TbxIsoTml
    class ExternalCrossReference < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :script, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :xtarget, :string
      attribute :content, :string, collection: true

      xml do
        element "externalCrossReference"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "script", to: :script
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xtarget", to: :xtarget
        map_content to: :content
      end
    end
  end
end
