# frozen_string_literal: true

require "spec_helper"

# Every attribute the NISO STS 1.2 Extended MathML 3 XSD allows on an
# element a Sts::NisoSts model maps is mapped by that model
# (metanorma/sts-ruby#80); the xlink:* attributes are the later tranche.
RSpec.describe Sts::NisoSts do
  it "maps every non-xlink attribute the XSD allows" do
    expect(NisoStsXsdIndex.model_attribute_gaps).to be_empty
  end

  it "reads the vendored schema and the loaded models" do
    expect(NisoStsXsdIndex.allowed_attributes["sec"]).to include("sec-type")
    expect(Sts::NisoSts::Section.mappings[:xml].attributes.map(&:name))
      .to include("sec-type")
  end
end
