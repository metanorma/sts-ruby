# frozen_string_literal: true

require "spec_helper"
require "open3"
require "rbconfig"

# Each example loads the models in a fresh Ruby process, because the suite
# process has them loaded already.
RSpec.describe Sts::ModelLoader do
  def in_child(script)
    out, err, status = Open3.capture3(
      RbConfig.ruby, "-W0", "-Ilib", "-e", "require \"sts\"\n#{script}"
    )
    raise "#{err}#{out}" unless status.success?

    out
  end

  # Nested loads overflow the stack of the main thread on Windows; one class
  # opened from inside another used to reach about 800 frames.
  %w[IsoSts NisoSts IeeeSts].each do |namespace|
    it "loads #{namespace}::Standard without nesting the files" do
      depth = in_child(<<~RUBY)
        deepest = 0
        TracePoint.new(:class) { deepest = [deepest, caller.length].max }.enable
        Sts::#{namespace}::Standard
        print deepest
      RUBY

      expect(depth.to_i).to be_between(1, 250)
    end
  end

  # A subclass copies its parent's attributes when it is defined.
  it "completes the parents before their subclasses" do
    missing = in_child(<<~RUBY)
      Sts::NisoSts::Adoption
      pairs = { Sts::NisoSts::AdoptionFront => Sts::NisoSts::Front,
                Sts::NisoSts::TitleCompl => Sts::NisoSts::TitleFull }
      print pairs.map { |child, parent|
        [parent.attributes.length > 1, parent.attributes.keys - child.attributes.keys]
      }.inspect
    RUBY

    expect(missing).to eq("[[true, []], [true, []]]")
  end

  it "keeps the id of <full> and <compl> whichever class loads first" do
    ids = in_child(<<~RUBY)
      print [Sts::NisoSts::TitleCompl, Sts::NisoSts::TitleFull].map { |model|
        model.from_xml(model.new(id: "t1").to_xml).id
      }.inspect
    RUBY

    expect(ids).to eq('["t1", "t1"]')
  end
end
