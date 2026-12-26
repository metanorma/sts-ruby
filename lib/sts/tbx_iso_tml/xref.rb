# frozen_string_literal: true

module Sts
  module TbxIsoTml
    class Xref < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :ref_type, :string
      attribute :custom_type, :string
      attribute :rid, :string
      attribute :value, :string
      attribute :sup, ::Sts::NisoSts::Sup

      xml do
        element "xref"

        map_attribute "id", to: :id
        map_attribute "ref-type", to: :ref_type
        # Names the target kind when ref-type is "custom" (NISO STS).
        map_attribute "custom-type", to: :custom_type
        map_attribute "rid", to: :rid
        map_element "sup", to: :sup
        map_content to: :value
      end
    end
  end
end
