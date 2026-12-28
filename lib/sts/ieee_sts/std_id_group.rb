# frozen_string_literal: true

module Sts
  module IeeeSts
    class StdIdGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :std_id, ::Sts::IeeeSts::StdId, collection: true

      xml do
        element "std-id-group"
        map_attribute "id", to: :id
        map_element "std-id", to: :std_id
      end
    end
  end
end
