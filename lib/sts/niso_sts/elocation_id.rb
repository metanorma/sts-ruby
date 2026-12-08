# frozen_string_literal: true

module Sts
  module NisoSts
    class ElocationId < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string
      attribute :elocation_id_type, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :seq, :string
      attribute :specific_use, :string

      xml do
        element "elocation-id"

        map_content to: :content
        map_attribute "id", to: :id
        map_attribute "elocation-id-type", to: :elocation_id_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "seq", to: :seq
        map_attribute "specific-use", to: :specific_use
      end
    end
  end
end
