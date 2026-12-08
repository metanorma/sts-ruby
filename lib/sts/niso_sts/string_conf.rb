# frozen_string_literal: true

module Sts
  module NisoSts
    class StringConf < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :content, :string, collection: true
      attribute :named_content, ::Sts::NisoSts::NamedContent,
                collection: true
      attribute :target, ::Sts::NisoSts::Target,
                collection: true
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
      attribute :conf_date, ::Sts::NisoSts::ConfDate, collection: true
      attribute :conf_name, ::Sts::NisoSts::ConfName, collection: true
      attribute :conf_num, ::Sts::NisoSts::ConfNum, collection: true
      attribute :conf_loc, ::Sts::NisoSts::ConfLoc, collection: true
      attribute :conf_sponsor, ::Sts::NisoSts::ConfSponsor, collection: true
      attribute :conf_theme, ::Sts::NisoSts::ConfTheme, collection: true
      attribute :conf_acronym, ::Sts::NisoSts::ConfAcronym, collection: true
      attribute :string_conf, ::Sts::NisoSts::StringConf, collection: true
      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "string-conf"
        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        mixed_content

        map_content to: :content
        map_element "named-content", to: :named_content
        map_element "target", to: :target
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
        map_element "conf-date", to: :conf_date
        map_element "conf-name", to: :conf_name
        map_element "conf-num", to: :conf_num
        map_element "conf-loc", to: :conf_loc
        map_element "conf-sponsor", to: :conf_sponsor
        map_element "conf-theme", to: :conf_theme
        map_element "conf-acronym", to: :conf_acronym
        map_element "string-conf", to: :string_conf
      end
    end
  end
end
