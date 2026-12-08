# frozen_string_literal: true

module Sts
  module NisoSts
    class DocumentIdentification < Lutaml::Model::Serializable
      attribute :sdo, :string
      attribute :proj_id, :string
      attribute :language, :string
      attribute :release_version, :string
      attribute :urn, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :id, :string

      xml do
        element "doc-ident"
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "id", to: :id
        ordered

        map_element "sdo", to: :sdo
        map_element "proj-id", to: :proj_id
        map_element "language", to: :language
        map_element "release-version", to: :release_version
        map_element "urn", to: :urn
      end
    end
  end
end
