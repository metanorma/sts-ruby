# frozen_string_literal: true

require_relative "lib/sts/version"

all_files_in_git = Dir.chdir(File.expand_path(__dir__)) do
  `git ls-files -z`.split("\x0")
end

Gem::Specification.new do |spec|
  spec.name = "sts"
  spec.version = Sts::VERSION
  spec.authors = ["Ribose"]
  spec.email = ["open.source@ribose.com"]

  spec.summary = "Library to work with NISO STS and ISOSTS."
  spec.homepage      = "https://github.com/metanorma/sts-ruby"
  spec.license       = "BSD-2-Clause"
  spec.required_ruby_version = Gem::Requirement.new(">= 3.3.0")

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"

  # Specify which files should be added to the gem when it is released.
  spec.files = all_files_in_git
    .reject { |f| f.match(%r{\A(?:test|spec|features|bin|\.)/}) }

  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "bigdecimal"
  spec.add_dependency "lutaml", "~> 0.12.20"
  # mml 2.4.16 calls Lutaml::Model::GlobalContext.publish_snapshot!, which no
  # released lutaml defines. Drop the exclusion once mml raises its lutaml
  # floor or lutaml ships that method.
  spec.add_dependency "mml", "~> 2.4.0", "!= 2.4.16"
  # Moxml no longer depends on nokogiri but falls back to its nokogiri
  # adapter when no other adapter is usable, so parsing and serialising
  # need it at runtime.
  spec.add_dependency "nokogiri", ">= 1.16"

  # spec.add_dependency "thor"
  spec.metadata["rubygems_mfa_required"] = "true"
end
