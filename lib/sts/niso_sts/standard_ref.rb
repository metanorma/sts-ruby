# frozen_string_literal: true

module Sts
  module NisoSts
    class StandardRef < Lutaml::Model::Serializable
      attribute :type, :string
      attribute :value, :string
      attribute :custom_type, :string
      attribute :xml_base, :string
      attribute :id, :string
      attribute :originator, ::Sts::NisoSts::Originator, collection: true
      attribute :doc_type, ::Sts::NisoSts::DocType, collection: true
      attribute :doc_number, ::Sts::NisoSts::DocNumber, collection: true
      attribute :part_number, ::Sts::NisoSts::PartNumber, collection: true
      attribute :edition, ::Sts::NisoSts::Edition, collection: true
      attribute :isbn, ::Sts::NisoSts::Isbn, collection: true
      attribute :suppl_type, ::Sts::NisoSts::SupplType, collection: true
      attribute :suppl_number, ::Sts::NisoSts::SupplNumber, collection: true
      attribute :suppl_version, ::Sts::NisoSts::SupplVersion, collection: true
      attribute :version, ::Sts::NisoSts::Version, collection: true
      attribute :year, ::Sts::NisoSts::Year, collection: true

      xml do
        element "std-ref"
        map_element "originator", to: :originator
        map_element "doc-type", to: :doc_type
        map_element "doc-number", to: :doc_number
        map_element "part-number", to: :part_number
        map_element "edition", to: :edition
        map_element "isbn", to: :isbn
        map_element "suppl-type", to: :suppl_type
        map_element "suppl-number", to: :suppl_number
        map_element "suppl-version", to: :suppl_version
        map_element "version", to: :version
        map_element "year", to: :year
        map_attribute "type", to: :type
        map_attribute "custom-type", to: :custom_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "id", to: :id
        map_content to: :value
      end
    end
  end
end
