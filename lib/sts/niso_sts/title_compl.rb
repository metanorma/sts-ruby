# frozen_string_literal: true

module Sts
  module NisoSts
    class TitleCompl < TitleFull
      attribute :level, :string

      xml do
        element "compl"
        map_attribute "level", to: :level
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang

        map_content to: :content
        map_element "std", to: :std
      end
    end
  end
end
