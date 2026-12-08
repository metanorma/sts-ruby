# frozen_string_literal: true

module Sts
  module NisoSts
    # NISO STS 1.2 <inline-code> (metanorma/sts-ruby#80): the class the
    # autoload has pointed at niso_sts/code for years without existing,
    # while alternatives, sup, title, std_organization and the rest
    # already name it as their child.
    class InlineCode < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :code_type, :string
      attribute :code_version, :string
      attribute :executable, :string
      attribute :id, :string
      attribute :language, :string
      attribute :language_version, :string
      attribute :platforms, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :xml_space, :string
      attribute :content, :string, collection: true

      xml do
        element "inline-code"
        mixed_content

        map_attribute "content-type", to: :content_type
        map_attribute "code-type", to: :code_type
        map_attribute "code-version", to: :code_version
        map_attribute "executable", to: :executable
        map_attribute "id", to: :id
        map_attribute "language", to: :language
        map_attribute "language-version", to: :language_version
        map_attribute "platforms", to: :platforms
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:space", to: :xml_space
        map_content to: :content
      end
    end
  end
end
