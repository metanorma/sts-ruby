# frozen_string_literal: true

module Sts
  module IeeeSts
    # ISOSTS <term-display> omits its <term> and <def> pair.
    class TermDisplay < ::Sts::IsoSts::TermDisplay
      attribute :term, ::Sts::IeeeSts::Term, collection: true
      attribute :def, ::Sts::IsoSts::Def, collection: true

      xml do
        element "term-display"
        map_element "term", to: :term
        map_element "def", to: :def
      end
    end
  end
end
