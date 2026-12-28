# frozen_string_literal: true

require "spec_helper"
require "canon/rspec_matchers"

RSpec.describe "Sts::IeeeSts" do
  let(:front_file) do
    File.join(fixtures_path, "ieee_sts", "ieee-1127-2013-front.xml")
  end
  let(:full_file) do
    File.join(fixtures_path, "ieee_sts", "ieee-1127-2013.xml")
  end
  let(:front_doc) { File.read(front_file) }
  let(:standard) { Sts::IeeeSts::Standard.from_xml(front_doc) }
  let(:meta) { standard.front.std_meta }

  describe "Standard" do
    it "is the IEEE-2.0 <standard> root" do
      expect(Sts::IeeeSts::Standard.mappings_for(:xml).root_element)
        .to eq("standard")
      expect(standard.dtd_version).to eq("IEEE-2.0")
      expect(standard.revision).to eq("yes")
    end

    it "declares the four IEEE-2.0 root namespaces" do
      xml = standard.to_xml
      expect(xml).to include('xmlns:xlink="http://www.w3.org/1999/xlink"')
      expect(xml).to include('xmlns:mml="http://www.w3.org/1998/Math/MathML"')
      expect(xml).to include('xmlns:tbx="urn:iso:std:iso:30042:ed-1"')
      expect(xml).to include(
        'xmlns:ali="http://www.niso.org/schemas/ali/1.0/"',
      )
    end

    it "reads the main title" do
      main = meta.title_wrap.first.main
      expect(main.content.join).to eq(
        "IEEE Guide for the Design, Construction, and Operation of Electric " \
        "Power Substations for Community Acceptance and Environmental " \
        "Compatibility",
      )
    end

    it "reads std-ident std-id-group values" do
      ids = meta.std_ident.std_id_group.std_id
      expect(ids.map(&:std_id_type))
        .to eq(%w[doi full std-num std-num-tm norm full-tm])
      expect(ids.find { |i| i.std_id_type == "full" }.content)
        .to eq("IEEE Std 1127-2013")
      expect(ids.find { |i| i.std_id_type == "std-num" }.content)
        .to eq("1127-2013")
      expect(ids.find { |i| i.std_id_type == "full-tm" }.content)
        .to eq("IEEE Std 1127™-2013")
    end

    it "reads the ISBN publication formats from std-ident" do
      isbns = meta.std_ident.isbn
      expect(isbns.map(&:publication_format)).to eq(%w[online print])
      expect(isbns.map(&:specific_use)).to eq(%w[ISBN-13 ISBN-13])
      expect(isbns.first.content).to eq(["978-0-7381-8880-5"])
    end

    it "reads the IEEE xplore identifiers" do
      expect(meta.xplore_article_id).to be_a(Sts::IeeeSts::XploreArticleId)
      expect(meta.xplore_issue).to be_a(Sts::IeeeSts::XploreIssue)
      expect(meta.xplore_pub_id).to be_a(Sts::IeeeSts::XplorePubId)
    end

    it "reads the IEEE contributor groups" do
      groups = meta.contrib_group
      expect(groups.map(&:content_type)).to eq(
        ["Working Group", "individual balloting committee",
         "IEEE-SA Standards Board"],
      )
      expect(groups.map { |g| g.contrib.size }).to eq([13, 68, 26])
      expect(groups.sum { |g| g.contrib.size }).to eq(107)
    end

    it "reads the emeritus flag on a contrib" do
      contribs = meta.contrib_group.flat_map(&:contrib)
      expect(contribs.select(&:emeritus).map(&:id)).to eq(["contrib98"])
    end

    it "reads the counts and IEEE sponsor/approval leaves" do
      expect(meta.counts.fig_count.count).to eq("2")
      expect(meta.counts.table_count.count).to eq("2")
      expect(meta.counts.equation_count.count).to eq("9")
      expect(meta.counts.ref_count.count).to eq("25")
      expect(meta.std_sponsor.committee.first.content)
        .to eq("Substations Committee")
      expect(meta.std_sponsor.society.first.content)
        .to eq("IEEE Power and Energy Society")
      expect(meta.approval.approval_date.first.iso_8601_date)
        .to eq("2013-12-11")
      expect(meta.approval.std_org_name.content)
        .to eq("IEEE-SA Standards Board")
    end

    it "reads pub-date, product-num, kwd-group and abstract" do
      expect(meta.pub_date.date_type).to eq("published")
      expect(meta.pub_date.iso_8601_date).to eq("2014-01-30")
      expect(meta.product_num.map(&:publication_format))
        .to eq(%w[online print])
      expect(meta.kwd_group.first.kwd_group_type).to eq("AuthorFree")
      expect(meta.kwd_group.first.kwd.size).to eq(10)
      expect(meta.abstract.first.abstract_type).to eq("short")
    end

    it "round-trips the front-matter fixture" do
      generated = standard.to_xml(
        pretty: true, declaration: true, encoding: "utf-8",
      )
      expect(generated).to be_xml_equivalent_to(front_doc)
    end

    it "round-trips to a stable serialization" do
      generated = standard.to_xml(
        pretty: true, declaration: true, encoding: "utf-8",
      )
      reparsed = Sts::IeeeSts::Standard.from_xml(generated)
      emitted = reparsed.to_xml(
        pretty: true, declaration: true, encoding: "utf-8",
      )
      expect(emitted).to eq(generated)
    end
  end

  describe "full IEEE STS 2.0 reference document" do
    it "parses and round-trips 1127-2013" do
      doc = File.read(full_file)
      parsed = Sts::IeeeSts::Standard.from_xml(doc)
      generated = parsed.to_xml(
        pretty: true, declaration: true, encoding: "utf-8",
      )
      expect(generated).to be_xml_equivalent_to(doc)
      expect(parsed.front.std_meta.title_wrap.first.main.content.join)
        .to start_with("IEEE Guide for the Design")
    end
  end
end
