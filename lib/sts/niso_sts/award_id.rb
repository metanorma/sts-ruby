# frozen_string_literal: true

module Sts
  module NisoSts
    class AwardId < Lutaml::Model::Serializable
      attribute :award_id_type, :string
      attribute :id, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :assigning_authority, :string
      attribute :award_type, :string
      attribute :hreflang, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      xml do
        element "award-id"
        mixed_content

        map_attribute "award-id-type", to: :award_id_type
        map_attribute "id", to: :id
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "award-type", to: :award_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
      end
    end
  end
end
