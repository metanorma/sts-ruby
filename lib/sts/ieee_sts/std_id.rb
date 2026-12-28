# frozen_string_literal: true

module Sts
  module IeeeSts
    class StdId < Lutaml::Model::Serializable
      attribute :std_id_type, :string
      attribute :specific_use, :string
      attribute :content, :string

      xml do
        element "std-id"
        map_attribute "std-id-type", to: :std_id_type
        map_attribute "specific-use", to: :specific_use
        map_content to: :content
      end
    end
  end
end
