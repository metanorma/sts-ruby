# frozen_string_literal: true

module Sts
  module NisoSts
    class Aff < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string, collection: true
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string
      attribute :rid, :string
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :institution_wrap, ::Sts::NisoSts::InstitutionWrap
      attribute :institution, ::Sts::NisoSts::Institution, collection: true
      attribute :addr_line, ::Sts::NisoSts::AddrLine
      attribute :city, ::Sts::NisoSts::City
      attribute :state, ::Sts::NisoSts::State
      attribute :country, ::Sts::NisoSts::Country
      attribute :postal_code, ::Sts::NisoSts::PostalCode
      attribute :phone, ::Sts::NisoSts::Phone
      attribute :fax, ::Sts::NisoSts::Fax
      attribute :email, ::Sts::NisoSts::Email
      attribute :ext_link, ::Sts::NisoSts::ExtLink
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :inline_supplementary_material,
                ::Sts::NisoSts::InlineSupplementaryMaterial, collection: true
      attribute :related_article, ::Sts::NisoSts::RelatedArticle,
                collection: true
      attribute :related_object, ::Sts::NisoSts::RelatedObject, collection: true
      attribute :break, ::Sts::NisoSts::Break, collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true
      attribute :tbx_entailed_term, ::Sts::TbxIsoTml::EntailedTerm,
                collection: true
      attribute :xref, ::Sts::IsoSts::Xref, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "aff"
        mixed_content

        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base
        map_attribute "rid", to: :rid

        map_content to: :content
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "institution-wrap", to: :institution_wrap
        map_element "institution", to: :institution
        map_element "addr-line", to: :addr_line
        map_element "city", to: :city
        map_element "state", to: :state
        map_element "country", to: :country
        map_element "postal-code", to: :postal_code
        map_element "phone", to: :phone
        map_element "fax", to: :fax
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "named-content", to: :named_content
        map_element "target", to: :target
        map_element "uri", to: :uri
        map_element "inline-supplementary-material",
                    to: :inline_supplementary_material
        map_element "related-article", to: :related_article
        map_element "related-object", to: :related_object
        map_element "break", to: :break
        map_element "fixed-case", to: :fixed_case
        map_element "monospace", to: :monospace
        map_element "num", to: :num
        map_element "overline", to: :overline
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "sc", to: :sc
        map_element "strike", to: :strike
        map_element "underline", to: :underline
        map_element "ruby", to: :ruby
        map_element "label", to: :label
        map_element "inline-graphic", to: :inline_graphic
        map_element "private-char", to: :private_char
        map_element "inline-code", to: :inline_code
        map_element "inline-media", to: :inline_media
        map_element "fn", to: :fn
        map_element "tbx:entailedTerm", to: :tbx_entailed_term
        map_element "xref", to: :xref
        map_element "sub", to: :sub
        map_element "sup", to: :sup
      end
    end
  end
end
