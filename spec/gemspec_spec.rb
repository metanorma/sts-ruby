# frozen_string_literal: true

require "spec_helper"

RSpec.describe "sts.gemspec dependency bounds" do # rubocop:disable RSpec/DescribeClass
  let(:gemspec) do
    Gem::Specification.load(File.expand_path("../sts.gemspec", __dir__))
  end
  let(:mml_requirement) do
    gemspec.dependencies.find { |dep| dep.name == "mml" }.requirement
  end

  # mml 2.4.16 calls Lutaml::Model::GlobalContext.publish_snapshot!
  # (lib/mml/definition_time_types.rb:69), which no released lutaml 0.12.x
  # defines, so loading Mml::V3 raises NoMethodError and every NisoSts spec
  # fails to load.
  it "excludes mml 2.4.16, which needs a lutaml API that is not released" do
    expect(mml_requirement).not_to be_satisfied_by(Gem::Version.new("2.4.16"))
  end

  it "still accepts mml releases that work with lutaml 0.12.x" do
    expect(mml_requirement).to be_satisfied_by(Gem::Version.new("2.4.14"))
  end

  # Moxml no longer depends on nokogiri, yet it falls back to its nokogiri
  # adapter when no other adapter is usable (moxml lib/moxml/config.rb), so
  # every from_xml/to_xml in lib/ needs nokogiri at runtime.
  it "declares nokogiri as a runtime dependency for moxml's fallback adapter" do
    runtime = gemspec.runtime_dependencies.map(&:name)

    expect(runtime).to include("nokogiri")
  end
end
