# frozen_string_literal: true

module Sts
  module NisoSts
    class PrincipalAwardRecipient < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :contrib_id, ::Sts::NisoSts::ContribId, collection: true
      attribute :name, ::Sts::NisoSts::Name, collection: true
      attribute :name_alternatives, ::Sts::NisoSts::NameAlternatives,
                collection: true
      attribute :institution, ::Sts::NisoSts::Institution, collection: true
      attribute :institution_wrap, ::Sts::NisoSts::InstitutionWrap,
                collection: true
      attribute :string_name, ::Sts::NisoSts::StringName, collection: true
      xml do
        element "principal-award-recipient"
        map_element "contrib-id", to: :contrib_id
        map_element "name", to: :name
        map_element "name-alternatives", to: :name_alternatives
        map_element "institution", to: :institution
        map_element "institution-wrap", to: :institution_wrap
        map_element "string-name", to: :string_name
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
      end
    end
  end
end
