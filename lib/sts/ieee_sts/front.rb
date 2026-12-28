# frozen_string_literal: true

module Sts
  module IeeeSts
    class Front < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :std_meta, ::Sts::IeeeSts::StdMeta
      attribute :notes, ::Sts::IeeeSts::Notes, collection: true
      attribute :sec, ::Sts::IeeeSts::Sec, collection: true

      xml do
        element "front"
        map_attribute "id", to: :id
        ordered

        map_element "std-meta", to: :std_meta
        map_element "notes", to: :notes
        map_element "sec", to: :sec
      end
    end
  end
end
