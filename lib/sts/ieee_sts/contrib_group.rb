# frozen_string_literal: true

module Sts
  module IeeeSts
    # <contrib-group> whose <contrib> children are the IEEE variant
    # (with emeritus).
    class ContribGroup < ::Sts::IsoSts::ContribGroup
      attribute :contrib, ::Sts::IeeeSts::Contrib, collection: true

      xml do
        element "contrib-group"
        map_element "contrib", to: :contrib
      end
    end
  end
end
