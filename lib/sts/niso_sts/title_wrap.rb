# frozen_string_literal: true

module Sts
  module NisoSts
    class TitleFull < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string, collection: true
      attribute :std, ::Sts::NisoSts::ReferenceStandard

      xml do
        element "full"
        map_attribute "id", to: :id
        mixed_content

        map_content to: :content
        map_element "std", to: :std
      end
    end

    class TitleCompl < TitleFull
      xml do
        element "compl"

        map_content to: :content
        map_element "std", to: :std
      end
    end

    class TitleWrap < Lutaml::Model::Serializable
      attribute :intro, :string
      attribute :main, :string
      attribute :originator, :string
      attribute :xml_base, :string
      attribute :id, :string
      attribute :xml_lang, :string
      attribute :full, ::Sts::NisoSts::TitleFull
      attribute :compl, ::Sts::NisoSts::TitleCompl
      attribute :lang, Lutaml::Xml::W3c::XmlLangType
      attribute :intro_title_wrap, ::Sts::NisoSts::IntroTitleWrap,
                collection: true
      attribute :main_title_wrap, ::Sts::NisoSts::MainTitleWrap,
                collection: true
      attribute :compl_title_wrap, ::Sts::NisoSts::ComplTitleWrap,
                collection: true

      xml do
        element "title-wrap"
        mixed_content
        map_attribute "lang", to: :lang
        map_attribute "originator", to: :originator
        map_attribute "xml:base", to: :xml_base
        map_attribute "id", to: :id
        map_attribute "xml:lang", to: :xml_lang

        map_element "intro", to: :intro
        map_element "main", to: :main
        map_element "full", to: :full
        map_element "compl", to: :compl
        map_element "intro-title-wrap", to: :intro_title_wrap
        map_element "main-title-wrap", to: :main_title_wrap
        map_element "compl-title-wrap", to: :compl_title_wrap
      end
    end
  end
end
