# frozen_string_literal: true

module Sts
  module NisoSts
    class PersonGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :person_group_type, :string
      attribute :custom_type, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :name, ::Sts::NisoSts::Name, collection: true
      attribute :collab, ::Sts::NisoSts::Collab, collection: true
      attribute :string_name, ::Sts::NisoSts::StringName, collection: true
      attribute :etal, ::Sts::NisoSts::Etal
      attribute :aff, ::Sts::NisoSts::Aff, collection: true
      attribute :anonymous, ::Sts::NisoSts::Anonymous, collection: true
      attribute :collab_alternatives, ::Sts::NisoSts::CollabAlternatives,
                collection: true
      attribute :name_alternatives, ::Sts::NisoSts::NameAlternatives,
                collection: true
      attribute :aff_alternatives, ::Sts::NisoSts::AffAlternatives,
                collection: true
      attribute :role, ::Sts::NisoSts::Role, collection: true

      xml do
        element "person-group"

        map_attribute "id", to: :id
        map_attribute "person-group-type", to: :person_group_type
        map_attribute "custom-type", to: :custom_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "name", to: :name
        map_element "collab", to: :collab
        map_element "string-name", to: :string_name
        map_element "etal", to: :etal
        map_element "aff", to: :aff
        map_element "anonymous", to: :anonymous
        map_element "collab-alternatives", to: :collab_alternatives
        map_element "name-alternatives", to: :name_alternatives
        map_element "aff-alternatives", to: :aff_alternatives
        map_element "role", to: :role
      end
    end
  end
end
