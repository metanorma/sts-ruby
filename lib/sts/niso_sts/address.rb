# frozen_string_literal: true

module Sts
  module NisoSts
    class Address < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :originator, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :addr_line, ::Sts::NisoSts::AddrLine, collection: true
      attribute :city, ::Sts::NisoSts::City
      attribute :state, ::Sts::NisoSts::State
      attribute :country, ::Sts::NisoSts::Country
      attribute :postal_code, ::Sts::NisoSts::PostalCode
      attribute :phone, ::Sts::NisoSts::Phone, collection: true
      attribute :fax, ::Sts::NisoSts::Fax, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :institution, ::Sts::NisoSts::Institution, collection: true
      attribute :institution_wrap, ::Sts::NisoSts::InstitutionWrap,
                collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true

      xml do
        element "address"
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "originator", to: :originator
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        ordered

        map_element "addr-line", to: :addr_line
        map_element "city", to: :city
        map_element "state", to: :state
        map_element "country", to: :country
        map_element "postal-code", to: :postal_code
        map_element "phone", to: :phone
        map_element "fax", to: :fax
        map_element "email", to: :email
        map_element "institution", to: :institution
        map_element "institution-wrap", to: :institution_wrap
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
      end
    end
  end
end
