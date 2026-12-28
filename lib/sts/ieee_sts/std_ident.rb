# frozen_string_literal: true

module Sts
  module IeeeSts
    # IEEE <std-ident>: a <std-id-group> of typed <std-id>s plus ISBNs.
    # Structurally distinct from the ISOSTS flat <std-ident>.
    class StdIdent < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :std_id_group, ::Sts::IeeeSts::StdIdGroup
      attribute :isbn, ::Sts::IeeeSts::Isbn, collection: true

      xml do
        element "std-ident"
        ordered

        map_attribute "id", to: :id
        map_element "std-id-group", to: :std_id_group
        map_element "isbn", to: :isbn
      end
    end
  end
end
