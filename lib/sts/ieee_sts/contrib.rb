# frozen_string_literal: true

module Sts
  module IeeeSts
    # IEEE STS adds emeritus="yes" on <contrib>.
    class Contrib < ::Sts::IsoSts::Contrib
      attribute :emeritus, :string

      xml do
        element "contrib"
        map_attribute "emeritus", to: :emeritus
      end
    end
  end
end
