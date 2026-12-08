# frozen_string_literal: true

require "spec_helper"

# Every attribute the NISO STS 1.2 Extended MathML 3 XSD allows on an
# element a Sts::NisoSts model maps is mapped by that model
# (metanorma/sts-ruby#80), xlink:* included.
RSpec.describe Sts::NisoSts do
  it "maps every attribute the XSD allows" do
    expect(NisoStsXsdIndex.model_attribute_gaps).to be_empty
  end

  it "models every element the schema set declares" do
    expect(NisoStsXsdIndex.unmodelled_elements).to be_empty
  end

  it "reads the vendored schema and the loaded models" do
    expect(NisoStsXsdIndex.allowed_attributes["sec"]).to include("sec-type")
    expect(Sts::NisoSts::Section.mappings[:xml].attributes.map(&:name))
      .to include("sec-type")
  end
end
