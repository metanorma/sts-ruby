# frozen_string_literal: true

module Sts
  module NisoSts
    class StdCrossReference < Lutaml::Model::Serializable
      attribute :type, :string
      attribute :xml_base, :string
      attribute :id, :string
      attribute :std_ref, ::Sts::NisoSts::StandardRef, collection: true
      attribute :std_ident, ::Sts::NisoSts::StandardIdentification,
                collection: true
      attribute :std_id_group, ::Sts::NisoSts::StdIdGroup, collection: true
      attribute :release_date, ::Sts::NisoSts::ReleaseDate, collection: true
      attribute :meta_date, ::Sts::NisoSts::MetaDate, collection: true

      xml do
        element "std-xref"

        map_attribute "type", to: :type
        map_attribute "xml:base", to: :xml_base
        map_attribute "id", to: :id
        map_element "std-ref", to: :std_ref
        map_element "std-ident", to: :std_ident
        map_element "std-id-group", to: :std_id_group
        map_element "release-date", to: :release_date
        map_element "meta-date", to: :meta_date
      end
    end
  end
end
