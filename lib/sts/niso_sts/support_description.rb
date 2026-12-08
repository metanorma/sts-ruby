# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <support-description> (metanorma/sts-ruby#80).
    class SupportDescription < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :rid, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true

      xml do
        element "support-description"
        ordered

        map_attribute "id", to: :id
        map_attribute "rid", to: :rid
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "p", to: :p
      end
    end
  end
end
