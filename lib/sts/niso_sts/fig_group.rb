# frozen_string_literal: true

module Sts
  module NisoSts
    class FigGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :orientation, :string
      attribute :position, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :originator, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::NisoSts::Label
      attribute :caption, ::Sts::NisoSts::Caption
      attribute :fig, ::Sts::NisoSts::Figure, collection: true
      attribute :legend, ::Sts::NisoSts::Legend, collection: true
      attribute :abstract, ::Sts::NisoSts::Abstract, collection: true
      attribute :kwd_group, ::Sts::NisoSts::KwdGroup, collection: true
      attribute :subj_group, ::Sts::NisoSts::SubjGroup, collection: true
      attribute :alt_text, ::Sts::NisoSts::AltText, collection: true
      attribute :long_desc, ::Sts::NisoSts::LongDesc, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives, collection: true
      attribute :graphic, ::Sts::NisoSts::Graphic, collection: true
      attribute :media, ::Sts::NisoSts::Media, collection: true

      xml do
        element "fig-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "orientation", to: :orientation
        map_attribute "position", to: :position
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "originator", to: :originator
        map_attribute "xml:lang", to: :xml_lang

        map_element "label", to: :label
        map_element "caption", to: :caption
        map_element "fig", to: :fig
        map_element "legend", to: :legend
        map_element "abstract", to: :abstract
        map_element "kwd-group", to: :kwd_group
        map_element "subj-group", to: :subj_group
        map_element "alt-text", to: :alt_text
        map_element "long-desc", to: :long_desc
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        map_element "alternatives", to: :alternatives
        map_element "graphic", to: :graphic
        map_element "media", to: :media
      end
    end
  end
end
