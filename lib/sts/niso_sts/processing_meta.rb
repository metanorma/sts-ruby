# frozen_string_literal: true

module Sts
  module NisoSts
    class RestrictedBy < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :assigning_authority, :string
      attribute :designator, :string
      attribute :hreflang, :string
      attribute :id, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string

      xml do
        element "restricted-by"
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "designator", to: :designator
        map_attribute "hreflang", to: :hreflang
        map_attribute "id", to: :id
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        mixed_content
        map_content to: :content
      end
    end

    class ExtendedBy < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :assigning_authority, :string
      attribute :designator, :string
      attribute :hreflang, :string
      attribute :id, :string
      attribute :vocab, :string
      attribute :vocab_identifier, :string
      attribute :vocab_term, :string
      attribute :vocab_term_identifier, :string
      attribute :xml_base, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :xlink_type, :string

      xml do
        element "extended-by"
        map_attribute "assigning-authority", to: :assigning_authority
        map_attribute "designator", to: :designator
        map_attribute "hreflang", to: :hreflang
        map_attribute "id", to: :id
        map_attribute "vocab", to: :vocab
        map_attribute "vocab-identifier", to: :vocab_identifier
        map_attribute "vocab-term", to: :vocab_term
        map_attribute "vocab-term-identifier", to: :vocab_term_identifier
        map_attribute "xml:base", to: :xml_base
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_attribute "xlink:type", to: :xlink_type
        mixed_content
        map_content to: :content
      end
    end

    class ProcessingMeta < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :tagset_family, :string
      attribute :base_tagset, :string
      attribute :table_model, :string
      attribute :math_representation, :string
      attribute :mathml_version, :string
      attribute :terminology_model, :string
      attribute :xml_base, :string
      attribute :restricted_by, ::Sts::NisoSts::RestrictedBy,
                collection: true
      attribute :extended_by, ::Sts::NisoSts::ExtendedBy, collection: true
      attribute :custom_meta_group, ::Sts::NisoSts::CustomMetaGroup

      xml do
        element "processing-meta"

        map_attribute "id", to: :id
        map_attribute "tagset-family", to: :tagset_family
        map_attribute "base-tagset", to: :base_tagset
        map_attribute "table-model", to: :table_model
        # mathml-version precedes math-representation: the serialized
        # attribute order the authored NISO STS outputs use.
        map_attribute "mathml-version", to: :mathml_version
        map_attribute "math-representation", to: :math_representation
        map_attribute "terminology-model", to: :terminology_model
        map_attribute "xml:base", to: :xml_base
        map_element "restricted-by", to: :restricted_by
        map_element "extended-by", to: :extended_by
        map_element "custom-meta-group", to: :custom_meta_group
      end
    end
  end
end
