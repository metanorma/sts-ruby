# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <block-alternatives> (metanorma/sts-ruby#80).
    class BlockAlternatives < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :sts_object_id, ::Sts::NisoSts::ObjectId, collection: true
      attribute :boxed_text, ::Sts::NisoSts::BoxedText, collection: true
      attribute :fig, ::Sts::NisoSts::Figure, collection: true
      attribute :fig_group, ::Sts::NisoSts::FigGroup, collection: true
      attribute :table_wrap, ::Sts::IsoSts::TableWrap, collection: true
      attribute :table_wrap_group, ::Sts::NisoSts::TableWrapGroup,
                collection: true

      xml do
        element "block-alternatives"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_element "object-id", to: :sts_object_id
        map_element "boxed-text", to: :boxed_text
        map_element "fig", to: :fig
        map_element "fig-group", to: :fig_group
        map_element "table-wrap", to: :table_wrap
        map_element "table-wrap-group", to: :table_wrap_group
      end
    end
  end
end
