# frozen_string_literal: true

module Sts
  module NisoSts
    class InlineSupplementaryMaterial < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :mimetype, :string
      attribute :mime_subtype, :string
      attribute :orientation, :string
      attribute :specific_use, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_actuate, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :hreflang, :string
      attribute :originator, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :xlink_type, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      attribute :alt_text, ::Sts::NisoSts::AltText, collection: true
      attribute :long_desc, ::Sts::NisoSts::LongDesc, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :bold, ::Sts::IsoSts::Bold, collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :italic, ::Sts::IsoSts::Italic, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "inline-supplementary-material"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "mimetype", to: :mimetype
        map_attribute "mime-subtype", to: :mime_subtype
        map_attribute "orientation", to: :orientation
        map_attribute "specific-use", to: :specific_use
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "hreflang", to: :hreflang
        map_attribute "originator", to: :originator
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:type", to: :xlink_type
        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
        map_element "alt-text", to: :alt_text
        map_element "long-desc", to: :long_desc
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        map_element "bold", to: :bold
        map_element "fixed-case", to: :fixed_case
        map_element "italic", to: :italic
        map_element "monospace", to: :monospace
        map_element "num", to: :num
        map_element "overline", to: :overline
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "sc", to: :sc
        map_element "strike", to: :strike
        map_element "underline", to: :underline
        map_element "ruby", to: :ruby
        map_element "styled-content", to: :styled_content
        map_element "sub", to: :sub
        map_element "sup", to: :sup
      end
    end
  end
end
