# frozen_string_literal: true

module Sts
  module NisoSts
    class ReferenceStandard < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :type, :string
      attribute :std_id, :string
      attribute :content, :string, collection: true
      attribute :std_ref, ::Sts::NisoSts::StandardRef, collection: true
      attribute :title, ::Sts::NisoSts::Title
      attribute :custom_type, :string
      attribute :hreflang, :string
      attribute :use_type, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :std_id_group, ::Sts::NisoSts::StdIdGroup, collection: true
      attribute :xref, ::Sts::TbxIsoTml::Xref, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :data_title, ::Sts::NisoSts::DataTitle, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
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
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "std"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "type", to: :type
        map_attribute "std-id", to: :std_id
        map_attribute "custom-type", to: :custom_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "use-type", to: :use_type
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type

        map_element "std-ref", to: :std_ref
        map_element "fn", to: :fn
        map_element "title", to: :title
        map_element "std-id-group", to: :std_id_group
        map_element "xref", to: :xref
        map_element "bold", to: :bold

        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
        map_element "ext-link", to: :ext_link
        map_element "data-title", to: :data_title
        map_element "uri", to: :uri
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
        map_element "inline-graphic", to: :inline_graphic
        map_element "private-char", to: :private_char
        map_element "inline-code", to: :inline_code
        map_element "inline-media", to: :inline_media
        map_element "styled-content", to: :styled_content
        map_element "sub", to: :sub
        map_element "sup", to: :sup
      end
    end
  end
end
