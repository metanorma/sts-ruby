# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <article-categories> (metanorma/sts-ruby#80).
    class ArticleCategories < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :subj_group, ::Sts::NisoSts::SubjGroup, collection: true
      attribute :series_title, ::Sts::NisoSts::SeriesTitle, collection: true
      attribute :series_text, ::Sts::NisoSts::SeriesText, collection: true

      xml do
        element "article-categories"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_element "subj-group", to: :subj_group
        map_element "series-title", to: :series_title
        map_element "series-text", to: :series_text
      end
    end
  end
end
