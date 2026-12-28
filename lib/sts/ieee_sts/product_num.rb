# frozen_string_literal: true

module Sts
  module IeeeSts
    class ProductNum < Lutaml::Model::Serializable
      attribute :publication_format, :string
      attribute :content, :string

      xml do
        element "product-num"
        map_attribute "publication-format", to: :publication_format
        map_content to: :content
      end
    end
  end
end
