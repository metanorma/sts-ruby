# frozen_string_literal: true

module Sts
  # Loads every model class of a namespace without nesting the loads.
  #
  # The content models refer to each other in cycles, so autoloading them one
  # by one opens each file from inside the previous one: over 130 files deep
  # for IsoSts::Standard, which overflows the main thread's stack on Windows.
  # Declaring the classes first lets each file find the others already there.
  module ModelLoader
    # +parents+ are loaded first: a subclass copies its parent's attributes
    # when it is defined, so the parent must be complete by then.
    # +undeclared+ are the constants that are not direct subclasses of
    # Lutaml::Model::Serializable; they stay autoloaded and load last.
    def self.load_all(namespace, parents: [], undeclared: [])
      paths = declare(namespace, namespace.constants - undeclared)
      paths.values_at(*parents).each { |path| require path }
      paths.each_value { |path| require path }
      undeclared.each { |name| namespace.const_get(name) }
    end

    # Replaces each autoload with an empty class; returns the files to load.
    def self.declare(namespace, names)
      names.to_h do |name|
        path = namespace.autoload?(name)
        namespace.const_set(name, Class.new(Lutaml::Model::Serializable))
        [name, path]
      end
    end
    private_class_method :declare
  end
end
