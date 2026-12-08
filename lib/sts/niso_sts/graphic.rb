# frozen_string_literal: true

# rubocop:disable Layout/LineLength
# <graphic xlink:href="e1d18be9.001.gif">
#   <object-id pub-id-type="fpi">+//ISO 9070/RA::A00007::GE::DIN German Institute for
#       Standardization::Standards//NONSGML ISO 13849-1:2006-11-00::Figure 1//EN</object-id>
#   <object-id pub-id-type="publisher-id">fig-1</object-id>
# </graphic>
# rubocop:enable Layout/LineLength

module Sts
  module NisoSts
    class Graphic < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :href, :xlink_href
      attribute :xlink_type, :string
      attribute :custom_type, :string
      attribute :form_type, :string
      attribute :hreflang, :string
      attribute :is_form, :string
      attribute :xml_base, :string
      attribute :content_type, :string
      attribute :mime_subtype, :string
      attribute :mimetype, :string
      attribute :orientation, :string
      attribute :originator, :string
      attribute :position, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :xlink_actuate, :string
      attribute :xlink_href, :string
      attribute :xlink_role, :string
      attribute :xlink_show, :string
      attribute :xlink_title, :string
      attribute :alt_text, ::Sts::NisoSts::AltText, collection: true
      attribute :long_desc, ::Sts::NisoSts::LongDesc, collection: true
      attribute :sts_object_id, ::Sts::NisoSts::ObjectId, collection: true
      attribute :abstract, ::Sts::NisoSts::Abstract, collection: true
      attribute :email, ::Sts::NisoSts::Email, collection: true
      attribute :ext_link, ::Sts::NisoSts::ExtLink, collection: true
      attribute :uri, ::Sts::NisoSts::Uri, collection: true
      attribute :caption, ::Sts::NisoSts::Caption, collection: true
      attribute :legend, ::Sts::NisoSts::Legend, collection: true
      attribute :attrib, ::Sts::NisoSts::Attrib, collection: true
      attribute :permissions, ::Sts::NisoSts::Permissions, collection: true
      attribute :label, ::Sts::NisoSts::Label, collection: true
      attribute :kwd_group, ::Sts::NisoSts::KwdGroup, collection: true
      attribute :subj_group, ::Sts::NisoSts::SubjGroup, collection: true

      # rubocop:disable-next Metrics/BlockLength
      xml do
        element "graphic"

        map_attribute "id", to: :id
        map_attribute "href", to: :href
        map_attribute "xlink:type", to: :xlink_type
        map_attribute "custom-type", to: :custom_type
        map_attribute "form-type", to: :form_type
        map_attribute "hreflang", to: :hreflang
        map_attribute "is-form", to: :is_form
        map_attribute "xml:base", to: :xml_base
        map_attribute "content-type", to: :content_type
        map_attribute "mime-subtype", to: :mime_subtype
        map_attribute "mimetype", to: :mimetype
        map_attribute "orientation", to: :orientation
        map_attribute "originator", to: :originator
        map_attribute "position", to: :position
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang
        map_attribute "xlink:actuate", to: :xlink_actuate
        map_attribute "xlink:href", to: :xlink_href
        map_attribute "xlink:role", to: :xlink_role
        map_attribute "xlink:show", to: :xlink_show
        map_attribute "xlink:title", to: :xlink_title
        map_element "alt-text", to: :alt_text
        map_element "long-desc", to: :long_desc
        map_element "object-id", to: :sts_object_id
        map_element "abstract", to: :abstract
        map_element "email", to: :email
        map_element "ext-link", to: :ext_link
        map_element "uri", to: :uri
        map_element "caption", to: :caption
        map_element "legend", to: :legend
        map_element "attrib", to: :attrib
        map_element "permissions", to: :permissions
        map_element "label", to: :label
        map_element "kwd-group", to: :kwd_group
        map_element "subj-group", to: :subj_group
      end
    end
  end
end
