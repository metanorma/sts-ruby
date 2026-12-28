# frozen_string_literal: true

module Sts
  module IeeeSts
    # ISOSTS <alternatives> omits <tex-math>; IEEE STS wraps LaTeX +
    # graphic alternatives (the house MathML-free rendering pair).
    class Alternatives < ::Sts::IsoSts::Alternatives
      attribute :tex_math, ::Sts::IsoSts::TexMath, collection: true

      xml do
        element "alternatives"
        map_element "tex-math", to: :tex_math
      end
    end
  end
end
