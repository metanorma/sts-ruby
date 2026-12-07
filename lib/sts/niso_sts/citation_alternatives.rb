# frozen_string_literal: true

module Sts
  module NisoSts
    class CitationAlternatives < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :mixed_citation, ::Sts::NisoSts::MixedCitation
      attribute :element_citation, ::Sts::NisoSts::ElementCitation
      attribute :nlm_citation, ::Sts::NisoSts::NlmCitation

      xml do
        element "citation-alternatives"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        ordered

        map_element "mixed-citation", to: :mixed_citation
        map_element "element-citation", to: :element_citation
        map_element "nlm-citation", to: :nlm_citation
      end
    end
  end
end
