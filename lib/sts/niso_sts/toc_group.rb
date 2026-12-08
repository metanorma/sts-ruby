# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <toc-group> (metanorma/sts-ruby#80).
    class TocGroup < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :toc_title_group, ::Sts::NisoSts::TocTitleGroup,
                collection: true
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :toc, ::Sts::NisoSts::Toc, collection: true

      xml do
        element "toc-group"
        ordered

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "toc-title-group", to: :toc_title_group
        map_element "p", to: :p
        map_element "toc", to: :toc
      end
    end
  end
end
