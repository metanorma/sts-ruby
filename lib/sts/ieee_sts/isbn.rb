# frozen_string_literal: true

module Sts
  module IeeeSts
    # ISOSTS <isbn> has no publication-format attribute; IEEE STS carries
    # publication-format="online" / "print" on <isbn>.
    class Isbn < ::Sts::IsoSts::Isbn
      attribute :publication_format, :string

      xml do
        element "isbn"
        map_attribute "publication-format", to: :publication_format
      end
    end
  end
end
