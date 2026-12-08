# frozen_string_literal: true

module Sts
  module NisoSts
    class TocDiv < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xml_base, :string
      attribute :toc_title_group, ::Sts::NisoSts::TocTitleGroup
      attribute :p, ::Sts::NisoSts::Paragraph, collection: true
      attribute :toc_entry, ::Sts::NisoSts::TocEntry, collection: true
      attribute :toc_div, ::Sts::NisoSts::TocDiv, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :nav_pointer, ::Sts::NisoSts::NavPointer, collection: true
      attribute :nav_pointer_group, ::Sts::NisoSts::NavPointerGroup,
                collection: true

      xml do
        element "toc-div"
        ordered

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base
        map_element "toc-title-group", to: :toc_title_group
        map_element "p", to: :p
        map_element "toc-entry", to: :toc_entry
        map_element "toc-div", to: :toc_div
        map_element "ext-link", to: :ext_link
        map_element "nav-pointer", to: :nav_pointer
        map_element "nav-pointer-group", to: :nav_pointer_group
      end
    end
  end
end
