# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <nav-pointer-group> (metanorma/sts-ruby#80).
    class NavPointerGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      attribute :nav_pointer, ::Sts::NisoSts::NavPointer, collection: true

      xml do
        element "nav-pointer-group"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
        map_element "nav-pointer", to: :nav_pointer
      end
    end
  end
end
