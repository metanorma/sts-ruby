# frozen_string_literal: true

require "lutaml/model"
require "mml"
# The ISO/IEC profile validator reads ids back off a serialized document.
# lutaml-model already pulls Moxml in, but naming a constant we only get
# transitively is how a dependency bump breaks us later.
require "moxml"

module Sts
  autoload :IsoSts, "#{__dir__}/sts/iso_sts"
  autoload :IeeeSts, "#{__dir__}/sts/ieee_sts"
  autoload :ModelLoader, "#{__dir__}/sts/model_loader"
  autoload :Namespaces, "#{__dir__}/sts/namespaces"
  autoload :NisoSts, "#{__dir__}/sts/niso_sts"
  autoload :Profiles, "#{__dir__}/sts/profiles"
  autoload :VERSION, "#{__dir__}/sts/version"
  autoload :TbxIsoTml, "#{__dir__}/sts/tbx_iso_tml"
end
