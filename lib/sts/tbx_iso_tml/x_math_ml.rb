# frozen_string_literal: true

module Sts
  module TbxIsoTml
    class XMathML < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :xtarget, :string
      attribute :content, :string, collection: true

      xml do
        element "xMathML"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "xtarget", to: :xtarget
        map_content to: :content
      end
    end
  end
end
