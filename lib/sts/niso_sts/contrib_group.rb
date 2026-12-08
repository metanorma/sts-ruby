# frozen_string_literal: true

module Sts
  module NisoSts
    class ContribGroup < Lutaml::Model::Serializable
      attribute :content_type, :string
      attribute :id, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :contrib, ::Sts::NisoSts::Contrib, collection: true
      attribute :role, ::Sts::NisoSts::Role, collection: true
      attribute :address, ::Sts::NisoSts::Address, collection: true
      attribute :aff, ::Sts::NisoSts::Aff, collection: true
      attribute :aff_alternatives, ::Sts::NisoSts::AffAlternatives,
                collection: true
      attribute :author_comment, ::Sts::NisoSts::AuthorComment, collection: true
      attribute :bio, ::Sts::NisoSts::Bio, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :on_behalf_of, ::Sts::NisoSts::OnBehalfOf, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :xref, ::Sts::IsoSts::Xref, collection: true

      xml do
        element "contrib-group"
        ordered

        map_attribute "content-type", to: :content_type
        map_attribute "id", to: :id
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use

        map_element "contrib", to: :contrib
        map_element "role", to: :role
        map_element "address", to: :address
        map_element "aff", to: :aff
        map_element "aff-alternatives", to: :aff_alternatives
        map_element "author-comment", to: :author_comment
        map_element "bio", to: :bio
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "on-behalf-of", to: :on_behalf_of
        map_element "uri", to: :uri
        map_element "xref", to: :xref
      end
    end
  end
end
