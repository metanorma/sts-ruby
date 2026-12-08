# frozen_string_literal: true

module Sts
  module NisoSts
    class FloatsGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :alternatives, ::Sts::NisoSts::Alternatives, collection: true
      attribute :block_alternatives, ::Sts::NisoSts::BlockAlternatives,
                collection: true
      attribute :boxed_text, ::Sts::NisoSts::BoxedText, collection: true
      attribute :chem_struct_wrap, ::Sts::NisoSts::ChemStructWrap,
                collection: true
      attribute :code, ::Sts::NisoSts::Code, collection: true
      attribute :fig, ::Sts::NisoSts::Figure, collection: true
      attribute :fig_group, ::Sts::NisoSts::FigGroup, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true
      attribute :preformat, ::Sts::NisoSts::Preformat, collection: true
      attribute :supplementary_material, ::Sts::NisoSts::SupplementaryMaterial,
                collection: true
      attribute :table_wrap, ::Sts::IsoSts::TableWrap, collection: true
      attribute :table_wrap_group, ::Sts::NisoSts::TableWrapGroup,
                collection: true
      xml do
        element "floats-group"
        map_element "alternatives", to: :alternatives
        map_element "block-alternatives", to: :block_alternatives
        map_element "boxed-text", to: :boxed_text
        map_element "chem-struct-wrap", to: :chem_struct_wrap
        map_element "code", to: :code
        map_element "fig", to: :fig
        map_element "fig-group", to: :fig_group
        map_element "graphic", to: :graphic
        map_element "media", to: :media
        map_element "preformat", to: :preformat
        map_element "supplementary-material", to: :supplementary_material
        map_element "table-wrap", to: :table_wrap
        map_element "table-wrap-group", to: :table_wrap_group
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        ordered
      end
    end
  end
end
