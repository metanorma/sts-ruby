# frozen_string_literal: true

module Sts
  module IeeeSts
    class KwdGroup < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :kwd_group_type, :string
      attribute :specific_use, :string
      attribute :xml_lang, :string
      attribute :label, ::Sts::IsoSts::Label
      attribute :title, ::Sts::IsoSts::Title
      attribute :kwd, ::Sts::IeeeSts::Kwd, collection: true

      xml do
        element "kwd-group"
        ordered

        map_attribute "id", to: :id
        map_attribute "kwd-group-type", to: :kwd_group_type
        map_attribute "specific-use", to: :specific_use
        map_attribute "xml:lang", to: :xml_lang

        map_element "label", to: :label
        map_element "title", to: :title
        map_element "kwd", to: :kwd
      end
    end
  end
end
