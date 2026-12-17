# frozen_string_literal: true

require "spec_helper"

RSpec.describe NisoStsSchema do
  let(:valid) do
    <<~XML
      <standard xmlns:xlink="http://www.w3.org/1999/xlink"
                dtd-version="1.2" xml:lang="en">
        <processing-meta tagset-family="sts" base-tagset="extended"
                         mathml-version="3.0" table-model="both"/>
        <front>
          <std-meta>
            <title-wrap xml:lang="en"><full>Sample</full></title-wrap>
          </std-meta>
        </front>
        <body>
          <sec id="sec_1"><title>Scope</title><p>Text.</p></sec>
        </body>
      </standard>
    XML
  end

  let(:invalid) { valid.sub("<body>", "<body><bogus/>") }

  it "loads the NISO STS 1.2 schema" do
    expect(File.read(StsSchemas::NISO_STS_V2022_PATH))
      .to include("NISO STS Version #{NisoStsSchema::VERSION}")
  end

  it "accepts a minimal NISO STS 1.2 standard" do
    expect(valid).to be_valid_niso_sts
  end

  it "rejects an element the schema does not allow" do
    expect(invalid).not_to be_valid_niso_sts
  end

  it "reports the schema error on failure" do
    # The XSD engine reports the content-model failure at the parent
    # element rather than naming the unexpected child element.
    expect { expect(invalid).to be_valid_niso_sts }
      .to raise_error(
        RSpec::Expectations::ExpectationNotMetError,
        /valid NISO STS 1\.2.*children do not match the content model/m,
      )
  end
end
