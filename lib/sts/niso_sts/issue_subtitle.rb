# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <issue-subtitle> (metanorma/sts-ruby#80).
    class IssueSubtitle < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true

      xml do
        element "issue-subtitle"
        mixed_content

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_content to: :content
      end
    end
  end
end
