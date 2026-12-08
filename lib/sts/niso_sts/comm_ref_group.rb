# frozen_string_literal: true

module Sts
  module NisoSts
    class CommRefGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :comm_ref_group_type, :string
      attribute :level, :string
      attribute :originator, :string
      attribute :xml_base, :string
      attribute :comm_ref, :string, collection: true
      attribute :comm_ref_group, ::Sts::NisoSts::CommRefGroup, collection: true

      xml do
        element "comm-ref-group"

        map_attribute "id", to: :id
        map_attribute "comm-ref-group-type", to: :comm_ref_group_type
        map_attribute "level", to: :level
        map_attribute "originator", to: :originator
        map_attribute "xml:base", to: :xml_base

        map_element "comm-ref", to: :comm_ref
        map_element "comm-ref-group", to: :comm_ref_group
      end
    end
  end
end
