# frozen_string_literal: true

module Sts
  module NisoSts
    class PartOfSpeech < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :norm_part_of_speech, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      xml do
        element "part-of-speech"
        map_attribute "id", to: :id
        map_attribute "norm-part-of-speech", to: :norm_part_of_speech
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
      end
    end
  end
end
