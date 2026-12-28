# frozen_string_literal: true

module Sts
  module IeeeSts
    # The NISO access-and-licensing namespace declared on IEEE-2.0
    # <standard> roots.
    class AliNamespace < Lutaml::Xml::Namespace
      uri "http://www.niso.org/schemas/ali/1.0/"
      prefix_default "ali"
    end
  end
end
