# frozen_string_literal: true

require "rspec/expectations"

# `expect(xml).to be_valid_niso_sts` validates a serialized document against
# the vendored NISO STS Extended MathML 3 XSD and, on failure, prints libxml's
# schema errors. The version lives in one constant so a later card can add
# another without touching callers.
module NisoStsSchema
  VERSION = "1.2"

  def self.schema
    StsSchemas.niso_sts_v2022
  end

  def self.errors(xml)
    StsSchemas.errors(schema, xml)
  end
end

RSpec::Matchers.define :be_valid_niso_sts do
  match do |xml|
    @errors = NisoStsSchema.errors(xml)
    @errors.empty?
  end

  failure_message do
    "expected the document to be valid NISO STS #{NisoStsSchema::VERSION}, " \
      "but the schema reported:\n  #{@errors.join("\n  ")}"
  end

  failure_message_when_negated do
    "expected the document to be invalid NISO STS " \
      "#{NisoStsSchema::VERSION}, but the schema accepted it"
  end
end
