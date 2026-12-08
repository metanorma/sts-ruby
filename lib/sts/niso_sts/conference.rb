# frozen_string_literal: true

module Sts
  module NisoSts
    class Conference < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content_type, :string
      attribute :hreflang, :string
      attribute :specific_use, :string
      attribute :xml_base, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string
      attribute :conf_date, ::Sts::NisoSts::ConfDate
      attribute :conf_name, ::Sts::NisoSts::ConfName
      attribute :conf_acronym, ::Sts::NisoSts::ConfAcronym
      attribute :conf_num, ::Sts::NisoSts::ConfNum
      attribute :conf_loc, ::Sts::NisoSts::ConfLoc
      attribute :conf_sponsor, ::Sts::NisoSts::ConfSponsor, collection: true
      attribute :conf_theme, ::Sts::NisoSts::ConfTheme
      attribute :string_conf, ::Sts::NisoSts::StringConf

      xml do
        element "conference"
        map_attribute "id", to: :id
        map_attribute "content-type", to: :content_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:base", to: :xml_base
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        ordered

        map_element "conf-date", to: :conf_date
        map_element "conf-name", to: :conf_name
        map_element "conf-acronym", to: :conf_acronym
        map_element "conf-num", to: :conf_num
        map_element "conf-loc", to: :conf_loc
        map_element "conf-sponsor", to: :conf_sponsor
        map_element "conf-theme", to: :conf_theme
        map_element "string-conf", to: :string_conf
      end
    end
  end
end
