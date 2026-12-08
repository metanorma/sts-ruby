# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <main-title-wrap> (metanorma/sts-ruby#80).
    class MainTitleWrap < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :main, ::Sts::NisoSts::Main, collection: true
      attribute :subtitle, ::Sts::NisoSts::Subtitle, collection: true

      xml do
        element "main-title-wrap"
        ordered

        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_element "label", to: :label
        map_element "main", to: :main
        map_element "subtitle", to: :subtitle
      end
    end
  end
end
