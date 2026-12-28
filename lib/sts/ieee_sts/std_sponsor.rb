# frozen_string_literal: true

module Sts
  module IeeeSts
    # Mixed content: free text ("Sponsor", "of the") with <committee> and
    # <society> markers.
    class StdSponsor < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :content, :string, collection: true
      attribute :committee, ::Sts::IeeeSts::Committee, collection: true
      attribute :society, ::Sts::IeeeSts::Society, collection: true

      xml do
        element "std-sponsor"
        ordered
        mixed_content

        map_attribute "id", to: :id
        map_content to: :content
        map_element "committee", to: :committee
        map_element "society", to: :society
      end
    end
  end
end
