# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <article-version-alternatives> (metanorma/sts-ruby#80).
    class ArticleVersionAlternatives < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :article_version, ::Sts::NisoSts::ArticleVersion,
                collection: true

      xml do
        element "article-version-alternatives"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_element "article-version", to: :article_version
      end
    end
  end
end
