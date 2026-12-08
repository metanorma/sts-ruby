# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <sub-part-number> (metanorma/sts-ruby#80).
    class SubPartNumber < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true

      xml do
        element "sub-part-number"
        mixed_content

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_content to: :content
      end
    end
  end
end
