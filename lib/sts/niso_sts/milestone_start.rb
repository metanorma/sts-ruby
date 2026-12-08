# frozen_string_literal: true

module Sts
  module NisoSts
    class MilestoneStart < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :rationale, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :rid, :string
      attribute :xml_lang, :string
      xml do
        element "milestone-start"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "rationale", to: :rationale
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "rid", to: :rid
        map_attribute "xml:lang", to: :xml_lang
      end
    end
  end
end
