# frozen_string_literal: true

module Sts
  module NisoSts
    class AdoptionFront < Front
      attribute :toc_group, ::Sts::NisoSts::TocGroup, collection: true
      xml do
        element "adoption-front"
        ordered
        map_element "iso-meta", to: :iso_meta
        map_element "std-meta", to: :std_meta
        map_element "sec", to: :sec
        map_element "toc-group", to: :toc_group
      end
    end
  end
end
