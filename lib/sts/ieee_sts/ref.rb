# frozen_string_literal: true

module Sts
  module IeeeSts
    class Ref < ::Sts::IsoSts::Ref
      attribute :mixed_citation, ::Sts::IeeeSts::MixedCitation,
                collection: true

      xml do
        element "ref"
        map_element "mixed-citation", to: :mixed_citation
      end
    end
  end
end
