# frozen_string_literal: true

module Sts
  module NisoSts
    class IndexEntry < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :sort_key, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :term, :string
      attribute :xml_base, :string
      attribute :index_entry, ::Sts::NisoSts::IndexEntry, collection: true
      attribute :see_entry, ::Sts::NisoSts::SeeEntry, collection: true
      attribute :see_also_entry, ::Sts::NisoSts::SeeAlsoEntry, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :nav_pointer, ::Sts::NisoSts::NavPointer, collection: true
      attribute :nav_pointer_group, ::Sts::NisoSts::NavPointerGroup,
                collection: true

      xml do
        element "index-entry"
        ordered

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "sort-key", to: :sort_key
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xml:base", to: :xml_base
        map_element "term", to: :term
        map_element "index-entry", to: :index_entry
        map_element "see-entry", to: :see_entry
        map_element "see-also-entry", to: :see_also_entry
        map_element "ext-link", to: :ext_link
        map_element "nav-pointer", to: :nav_pointer
        map_element "nav-pointer-group", to: :nav_pointer_group
      end
    end
  end
end
