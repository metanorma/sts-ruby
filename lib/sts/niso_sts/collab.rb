# frozen_string_literal: true

module Sts
  module NisoSts
    class Collab < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :id, :string
      attribute :collab_alternatives, ::Sts::NisoSts::CollabAlternatives
      attribute :on_behalf_of, :string
      attribute :hreflang, :string
      attribute :symbol, :string
      attribute :xml_base, :string
      attribute :collab_type, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :sc, ::Sts::NisoSts::Sc, collection: true
      attribute :bold, ::Sts::TbxIsoTml::Bold, collection: true
      attribute :italic, ::Sts::TbxIsoTml::Italic, collection: true
      attribute :underline, ::Sts::NisoSts::Underline, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
      attribute :fixed_case, ::Sts::NisoSts::FixedCase, collection: true
      attribute :monospace, ::Sts::NisoSts::Monospace, collection: true
      attribute :num, ::Sts::IsoSts::Num, collection: true
      attribute :overline, ::Sts::NisoSts::Overline, collection: true
      attribute :roman, ::Sts::NisoSts::Roman, collection: true
      attribute :sans_serif, ::Sts::NisoSts::SansSerif, collection: true
      attribute :strike, ::Sts::NisoSts::Strike, collection: true
      attribute :ruby, ::Sts::NisoSts::Ruby, collection: true
      attribute :alternatives, ::Sts::NisoSts::Alternatives, collection: true
      attribute :inline_code, ::Sts::NisoSts::InlineCode, collection: true
      attribute :inline_graphic, ::Sts::NisoSts::InlineGraphic, collection: true
      attribute :inline_media, ::Sts::NisoSts::InlineMedia, collection: true
      attribute :private_char, ::Sts::NisoSts::PrivateChar, collection: true
      attribute :chem_struct, ::Sts::NisoSts::ChemStruct, collection: true
      attribute :inline_formula, ::Sts::NisoSts::InlineFormula, collection: true
      attribute :abbrev, ::Sts::IsoSts::Abbrev, collection: true
      attribute :index_term, ::Sts::NisoSts::IndexTerm, collection: true
      attribute :index_term_range_end, ::Sts::NisoSts::IndexTermRangeEnd,
                collection: true
      attribute :milestone_end, ::Sts::NisoSts::MilestoneEnd, collection: true
      attribute :milestone_start, ::Sts::NisoSts::MilestoneStart,
                collection: true
      attribute :styled_content, ::Sts::NisoSts::StyledContent, collection: true
      attribute :sub, ::Sts::NisoSts::Sub, collection: true
      attribute :sup, ::Sts::NisoSts::Sup, collection: true
      attribute :addr_line, ::Sts::NisoSts::AddrLine, collection: true
      attribute :city, ::Sts::NisoSts::City, collection: true
      attribute :country, ::Sts::NisoSts::Country, collection: true
      attribute :fax, ::Sts::NisoSts::Fax, collection: true
      attribute :institution, ::Sts::NisoSts::Institution, collection: true
      attribute :institution_wrap, ::Sts::NisoSts::InstitutionWrap,
                collection: true
      attribute :phone, ::Sts::NisoSts::Phone, collection: true
      attribute :postal_code, ::Sts::NisoSts::PostalCode, collection: true
      attribute :state, ::Sts::NisoSts::State, collection: true
      attribute :contrib_group, ::Sts::NisoSts::ContribGroup, collection: true
      attribute :address, ::Sts::NisoSts::Address, collection: true
      attribute :aff, ::Sts::NisoSts::Aff, collection: true
      attribute :aff_alternatives, ::Sts::NisoSts::AffAlternatives,
                collection: true
      attribute :author_comment, ::Sts::NisoSts::AuthorComment, collection: true
      attribute :bio, ::Sts::NisoSts::Bio, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :role, ::Sts::NisoSts::Role, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :xref, ::Sts::IsoSts::Xref, collection: true
      attribute :fn, ::Sts::NisoSts::Fn, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "collab"
        mixed_content

        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "id", to: :id
        map_attribute "hreflang", to: :hreflang
        map_attribute "symbol", to: :symbol
        map_attribute "xml:base", to: :xml_base
        map_attribute "collab-type", to: :collab_type
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        map_element "collab-alternatives", to: :collab_alternatives
        map_element "on-behalf-of", to: :on_behalf_of
        map_element "sc", to: :sc
        map_element "bold", to: :bold
        map_element "italic", to: :italic
        map_element "underline", to: :underline
        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
        map_element "fixed-case", to: :fixed_case
        map_element "monospace", to: :monospace
        map_element "num", to: :num
        map_element "overline", to: :overline
        map_element "roman", to: :roman
        map_element "sans-serif", to: :sans_serif
        map_element "strike", to: :strike
        map_element "ruby", to: :ruby
        map_element "alternatives", to: :alternatives
        map_element "inline-code", to: :inline_code
        map_element "inline-graphic", to: :inline_graphic
        map_element "inline-media", to: :inline_media
        map_element "private-char", to: :private_char
        map_element "chem-struct", to: :chem_struct
        map_element "inline-formula", to: :inline_formula
        map_element "abbrev", to: :abbrev
        map_element "index-term", to: :index_term
        map_element "index-term-range-end", to: :index_term_range_end
        map_element "milestone-end", to: :milestone_end
        map_element "milestone-start", to: :milestone_start
        map_element "styled-content", to: :styled_content
        map_element "sub", to: :sub
        map_element "sup", to: :sup
        map_element "addr-line", to: :addr_line
        map_element "city", to: :city
        map_element "country", to: :country
        map_element "fax", to: :fax
        map_element "institution", to: :institution
        map_element "institution-wrap", to: :institution_wrap
        map_element "phone", to: :phone
        map_element "postal-code", to: :postal_code
        map_element "state", to: :state
        map_element "contrib-group", to: :contrib_group
        map_element "address", to: :address
        map_element "aff", to: :aff
        map_element "aff-alternatives", to: :aff_alternatives
        map_element "author-comment", to: :author_comment
        map_element "bio", to: :bio
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "role", to: :role
        map_element "uri", to: :uri
        map_element "xref", to: :xref
        map_element "fn", to: :fn
      end
    end
  end
end
