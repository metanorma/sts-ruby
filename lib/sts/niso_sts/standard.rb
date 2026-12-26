# frozen_string_literal: true

module Sts
  module NisoSts
    class Standard < Lutaml::Model::Serializable
      attribute :front, ::Sts::NisoSts::Front
      attribute :body, ::Sts::NisoSts::Body
      attribute :back, ::Sts::NisoSts::Back
      attribute :id, :string
      attribute :lang, Lutaml::Xml::W3c::XmlLangType
      attribute :dtd_version, :string
      attribute :mml, :string
      attribute :tbx, :string
      attribute :xlink, :string
      attribute :xml_base, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :processing_meta, ::Sts::NisoSts::ProcessingMeta,
                collection: true

      xml do
        element "standard"
        ordered
        # MathML and XLink are declared on <standard> whether or not the
        # document uses them (the NISO STS interchange form); TBX is
        # declared where a terminology section uses it.
        namespace_scope [
          { namespace: ::Mml::Namespace, declare: :always },
          ::Sts::Namespaces::TbxNamespace,
          { namespace: ::Lutaml::Xml::W3c::XlinkNamespace, declare: :always },
        ]

        map_attribute "id", to: :id
        map_attribute "lang", to: :lang
        # xml:lang follows lang so a built model keeps the conventional
        # attribute order (xml:lang before dtd-version).
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "dtd-version", to: :dtd_version
        map_attribute "xml:base", to: :xml_base
        map_attribute "specific-use", to: :specific_use
        # NISO STS 1.2 sequence: processing-meta?, front, body, back* — a
        # built model serializes in mapping order, so processing-meta leads.
        map_element "processing-meta", to: :processing_meta
        map_element "front", to: :front
        map_element "body", to: :body
        map_element "back", to: :back
      end
    end
  end
end
