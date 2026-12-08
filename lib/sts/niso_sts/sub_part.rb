# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <sub-part> (metanorma/sts-ruby#80).
    class SubPart < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :originator, :string
      attribute :part_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :title, ::Sts::NisoSts::Title, collection: true
      attribute :std_meta, ::Sts::NisoSts::MetadataStd, collection: true
      attribute :body, ::Sts::NisoSts::Body, collection: true
      attribute :back, ::Sts::NisoSts::Back, collection: true

      xml do
        element "sub-part"
        ordered

        map_attribute "id", to: :id
        map_attribute "originator", to: :originator
        map_attribute "part-type", to: :part_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "label", to: :label
        map_element "title", to: :title
        map_element "std-meta", to: :std_meta
        map_element "body", to: :body
        map_element "back", to: :back
      end
    end
  end
end
