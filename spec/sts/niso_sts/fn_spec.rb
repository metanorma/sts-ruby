# frozen_string_literal: true

require "spec_helper"

RSpec.describe Sts::NisoSts::Fn do
  let(:footnote) do
    described_class.new(
      label: Sts::NisoSts::Label.new(content: ["a"]),
      paragraph: [Sts::NisoSts::Paragraph.new(text: ["First table note."])],
    )
  end

  let(:xml) { footnote.to_xml }

  let(:standard) do
    <<~XML
      <standard dtd-version="1.2">
        <front>
          <std-meta>
            <title-wrap><full>Sample</full></title-wrap>
          </std-meta>
        </front>
        <body>
          <sec>
            <title>Scope</title>
            <table-wrap>
              <table><tbody><tr><td>#{xml}</td></tr></tbody></table>
            </table-wrap>
          </sec>
        </body>
      </standard>
    XML
  end

  it "serializes the label once, before the unprefixed paragraph" do
    expect(xml).to be_xml_equivalent_to(
      "<fn><label>a</label><p>First table note.</p></fn>",
    )
  end

  it "is valid NISO STS inside a table cell" do
    expect(standard).to be_valid_niso_sts
  end
end
