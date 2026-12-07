# frozen_string_literal: true

module Sts
  module NisoSts
    class ReleaseVersion < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :specific_use, :string
      # NISO STS 1.2: the ISO Harmonized Stage Code of the project ("60.60").
      attribute :stage_code, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :content, :string, collection: true
      xml do
        element "release-version"
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "stage-code", to: :stage_code
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base
        mixed_content

        map_content to: :content
      end
    end
  end
end
