# frozen_string_literal: true

module Sts
  module NisoSts
    class StdOrgLoc < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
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
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      xml do
        element "std-org-loc"
        map_element "addr-line", to: :addr_line
        map_element "city", to: :city
        map_element "country", to: :country
        map_element "fax", to: :fax
        map_element "institution", to: :institution
        map_element "institution-wrap", to: :institution_wrap
        map_element "phone", to: :phone
        map_element "postal-code", to: :postal_code
        map_element "state", to: :state
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        mixed_content

        map_content to: :content
      end
    end
  end
end
