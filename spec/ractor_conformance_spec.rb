# frozen_string_literal: true

require "spec_helper"
require "open3"
require "rbconfig"

# Ractor contract (sts#107): metanorma compiles documents in non-main
# Ractors, so the public API has to run there.
#
# Every example runs in a child Ruby process: once a process has spawned a
# Ractor, later examples in it can fail on lazy class-level state, so the
# suite process never creates one.
RSpec.describe Sts do
  describe "Ractor conformance" do
    let(:niso_fixture) do
      File.expand_path("fixtures/tbx-nisosts-0.2-formatted.xml", __dir__)
    end
    let(:iso_fixture) do
      File.expand_path("fixtures/iso_sts/feature_doc.xml", __dir__)
    end

    # Runs the block inside Ractor.new in a fresh process and returns its
    # printed result. Ractor#take became Ractor#value in Ruby 4.0.
    def in_child_ractor(args_source, body)
      script = +"require \"sts\"\n"
      script << "ractor = Ractor.new(#{args_source}) { |*a| #{body} }\n"
      script << "print(RUBY_VERSION.start_with?('3.') ? " \
                "ractor.take : ractor.value)\n"

      # lutaml-model builds a model's transformation rules recursively and
      # the ISOSTS content closure is recursive, so a fresh worker thread
      # needs several hundred KB of stack. A Ractor thread gets 1 MB of
      # machine stack by default (Windows ruby.exe's main thread has 4 MB),
      # which overflows, so give the child's worker thread some room.
      env = {
        "RUBY_THREAD_MACHINE_STACK_SIZE" => (8 * 1024 * 1024).to_s,
        "RUBY_THREAD_VM_STACK_SIZE" => (8 * 1024 * 1024).to_s,
      }

      out, err, status = Open3.capture3(
        env, RbConfig.ruby, "-Ilib", "-e", script
      )
      raise "#{err}#{out}" unless status.success?

      out
    end

    it "parses and serializes a NISO STS document in a non-main Ractor" do
      result = in_child_ractor(
        niso_fixture.inspect,
        "doc = Sts::NisoSts::Standard.from_xml(File.read(a[0])); " \
        "out = doc.to_xml(pretty: true, declaration: true, " \
        "encoding: 'utf-8'); " \
        "[doc.class.name, out.include?('<standard'), " \
        "out.include?('<sec')].inspect",
      )

      expect(result).to eq('["Sts::NisoSts::Standard", true, true]')
    end

    it "runs the ISO/IEC validator on NISO STS in a non-main Ractor" do
      result = in_child_ractor(
        niso_fixture.inspect,
        "doc = Sts::NisoSts::Standard.from_xml(File.read(a[0])); " \
        "errors = Sts::Profiles.validator(:iso_iec).validate(doc); " \
        "[errors.class.name, errors].inspect",
      )

      expect(result).to eq('["Array", []]')
    end

    it "parses and serializes an ISOSTS document in a non-main Ractor" do
      result = in_child_ractor(
        iso_fixture.inspect,
        "doc = Sts::IsoSts::Standard.from_xml(File.read(a[0])); " \
        "out = doc.to_xml(pretty: true, declaration: true, " \
        "encoding: 'utf-8'); " \
        "[doc.class.name, out.include?('<iso-meta')].inspect",
      )

      expect(result).to eq('["Sts::IsoSts::Standard", true]')
    end
  end
end
