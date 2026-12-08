# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <article-id> (metanorma/sts-ruby#80).
    class ArticleId < Lutaml::Model::Serializable
      attribute :assigning_authority, :string
      attribute :custom_type, :string
      attribute :id, :string
      attribute :pub_id_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true

      xml do
        element "article-id"
        mixed_content

        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "custom-type", to: :custom_type
        map_attribute "id", to: :id
        map_attribute "pub-id-type", to: :pub_id_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
      end
    end
  end
end
