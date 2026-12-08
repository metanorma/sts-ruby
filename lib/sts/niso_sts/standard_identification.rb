# frozen_string_literal: true

module Sts
  module NisoSts
    class StandardIdentification < Lutaml::Model::Serializable
      attribute :originator, :string
      attribute :doc_type, :string
      attribute :doc_number, :string
      attribute :edition, :string
      attribute :version, :string
      attribute :part_number, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :id, :string
      attribute :sub_part_number, :string, collection: true
      attribute :std_id_group, ::Sts::NisoSts::StdIdGroup, collection: true
      attribute :isbn, ::Sts::NisoSts::Isbn, collection: true
      attribute :issn, ::Sts::NisoSts::Issn, collection: true
      attribute :issn_l, ::Sts::NisoSts::IssnL, collection: true
      attribute :suppl_type, ::Sts::NisoSts::SupplType, collection: true
      attribute :suppl_number, ::Sts::NisoSts::SupplNumber, collection: true
      attribute :suppl_version, ::Sts::NisoSts::SupplVersion, collection: true
      attribute :year, ::Sts::NisoSts::Year, collection: true

      xml do
        element "std-ident"
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "id", to: :id
        ordered

        map_element "originator", to: :originator
        map_element "doc-type", to: :doc_type
        map_element "doc-number", to: :doc_number
        map_element "part-number", to: :part_number
        map_element "sub-part-number", to: :sub_part_number
        map_element "edition", to: :edition,
                               value_map: { to: { empty: :empty } }
        map_element "version", to: :version,
                               value_map: { to: { empty: :empty } }
        map_element "std-id-group", to: :std_id_group
        map_element "isbn", to: :isbn
        map_element "issn", to: :issn
        map_element "issn-l", to: :issn_l
        map_element "suppl-type", to: :suppl_type
        map_element "suppl-number", to: :suppl_number
        map_element "suppl-version", to: :suppl_version
        map_element "year", to: :year
      end
    end
  end
end
