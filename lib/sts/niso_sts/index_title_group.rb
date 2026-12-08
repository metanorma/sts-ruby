# frozen_string_literal: true

module Sts
  module NisoSts
    class IndexTitleGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :title, ::Sts::NisoSts::Title
      attribute :subtitle, ::Sts::NisoSts::Subtitle, collection: true
      attribute :trans_title_group, ::Sts::NisoSts::TransTitleGroup,
                collection: true
      attribute :alt_title, ::Sts::NisoSts::AltTitle, collection: true
      attribute :fn_group, ::Sts::NisoSts::FnGroup, collection: true

      xml do
        element "index-title-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_element "label", to: :label
        map_element "title", to: :title
        map_element "subtitle", to: :subtitle
        map_element "trans-title-group", to: :trans_title_group
        map_element "alt-title", to: :alt_title
        map_element "fn-group", to: :fn_group
      end
    end
  end
end
