# frozen_string_literal: true

require "spec_helper"
require "canon/rspec_matchers"

RSpec.describe "Sts::IeeeSts" do
  describe "element names" do
    {
      Standard: "standard",
      Front: "front",
      StdMeta: "std-meta",
      StdIdent: "std-ident",
      StdIdGroup: "std-id-group",
      StdId: "std-id",
      Isbn: "isbn",
      PubDate: "pub-date",
      Contrib: "contrib",
      ContribGroup: "contrib-group",
      Abstract: "abstract",
      KwdGroup: "kwd-group",
      Kwd: "kwd",
      Counts: "counts",
      FigCount: "fig-count",
      TableCount: "table-count",
      EquationCount: "equation-count",
      RefCount: "ref-count",
      XploreArticleId: "xplore-article-id",
      XploreIssue: "xplore-issue",
      XplorePubId: "xplore-pub-id",
      ProductNum: "product-num",
      StdSponsor: "std-sponsor",
      Committee: "committee",
      Society: "society",
      Approval: "approval",
      ApprovalDate: "approval-date",
      StdOrgName: "std-org-name",
      Notes: "notes",
      DispFormula: "disp-formula",
      InlineFormula: "inline-formula",
      Alternatives: "alternatives",
      Legend: "legend",
    }.each do |klass, element|
      it "IeeeSts::#{klass} maps <#{element}>" do
        model = Sts::IeeeSts.const_get(klass)
        expect(model.mappings_for(:xml).root_element).to eq(element)
      end
    end
  end

  describe "override element names reuse the IsoSts element names" do
    {
      Body: "body",
      Back: "back",
      Sec: "sec",
      App: "app",
      AppGroup: "app-group",
      BoxedText: "boxed-text",
      Paragraph: "p",
      List: "list",
      ListItem: "list-item",
      Term: "term",
      DefItem: "def-item",
      DefList: "def-list",
      MixedCitation: "mixed-citation",
      Ref: "ref",
      RefList: "ref-list",
      TermSec: "term-sec",
      TermDisplay: "term-display",
    }.each do |klass, element|
      it "IeeeSts::#{klass} maps <#{element}>" do
        model = Sts::IeeeSts.const_get(klass)
        expect(model.mappings_for(:xml).root_element).to eq(element)
      end
    end
  end

  # Attribute sets for the IEEE-2.0 leaf elements, from the IEEE STS 2.0
  # DTD element definitions and the 1127-2013 reference document.
  describe "IEEE leaf attribute sets" do
    {
      StdId: %i[std_id_type specific_use content],
      XploreArticleId: %i[content],
      XploreIssue: %i[content],
      XplorePubId: %i[content],
      ProductNum: %i[publication_format content],
      Committee: %i[id content],
      Society: %i[id content],
      StdOrgName: %i[id content],
      FigCount: %i[count],
      TableCount: %i[count],
      EquationCount: %i[count],
      RefCount: %i[count],
    }.each do |klass, expected|
      it "IeeeSts::#{klass} models its configured attribute set" do
        expect(Sts::IeeeSts.const_get(klass).attributes.keys)
          .to match_array(expected)
      end
    end
  end

  describe "IEEE container elements carry the IEEE attributes" do
    {
      StdIdGroup: %i[id std_id],
      StdIdent: %i[id std_id_group isbn],
      Abstract: %i[id abstract_type specific_use xml_lang label title
                   paragraph sec],
      KwdGroup: %i[id kwd_group_type specific_use xml_lang label title
                   kwd],
      Kwd: %i[id content_type content],
      Counts: %i[fig_count table_count equation_count ref_count],
      StdSponsor: %i[id content committee society],
      Approval: %i[id label approval_date std_org_name],
      ApprovalDate: %i[id date_type iso_8601_date xml_lang day month year],
      Notes: %i[id notes_type specific_use xml_lang label title
                paragraph sec],
      Legend: %i[id content_type specific_use xml_lang title paragraph
                 list def_list],
    }.each do |klass, expected|
      it "IeeeSts::#{klass} models its configured attribute set" do
        expect(Sts::IeeeSts.const_get(klass).attributes.keys)
          .to match_array(expected)
      end
    end
  end

  describe "IEEE overrides subclass the shared IsoSts element" do
    {
      Isbn: Sts::IsoSts::Isbn,
      PubDate: Sts::IsoSts::PubDate,
      Contrib: Sts::IsoSts::Contrib,
      ContribGroup: Sts::IsoSts::ContribGroup,
      Body: Sts::IsoSts::Body,
      Back: Sts::IsoSts::Back,
      Sec: Sts::IsoSts::Sec,
      App: Sts::IsoSts::App,
      AppGroup: Sts::IsoSts::AppGroup,
      BoxedText: Sts::IsoSts::BoxedText,
      Paragraph: Sts::IsoSts::Paragraph,
      List: Sts::IsoSts::List,
      ListItem: Sts::IsoSts::ListItem,
      Term: Sts::IsoSts::Term,
      DefItem: Sts::IsoSts::DefItem,
      DefList: Sts::IsoSts::DefList,
      MixedCitation: Sts::IsoSts::MixedCitation,
      Ref: Sts::IsoSts::Ref,
      RefList: Sts::IsoSts::RefList,
      TermSec: Sts::IsoSts::TermSec,
      TermDisplay: Sts::IsoSts::TermDisplay,
      DispFormula: Sts::IsoSts::DispFormula,
      InlineFormula: Sts::IsoSts::InlineFormula,
      Alternatives: Sts::IsoSts::Alternatives,
    }.each do |klass, parent|
      it "IeeeSts::#{klass} inherits from #{parent.name}" do
        expect(Sts::IeeeSts.const_get(klass).superclass).to eq(parent)
      end
    end
  end

  describe "StdMeta composes shared IsoSts children and IEEE leaves" do
    {
      title_wrap: Sts::IsoSts::TitleWrap,
      std_ident: Sts::IeeeSts::StdIdent,
      content_language: Sts::IsoSts::ContentLanguage,
      std_ref: Sts::IsoSts::StdRef,
      doc_ref: Sts::IsoSts::DocRef,
      pub_date: Sts::IeeeSts::PubDate,
      release_date: Sts::IsoSts::ReleaseDate,
      comm_ref: Sts::IsoSts::CommRef,
      page_count: Sts::IsoSts::PageCount,
      counts: Sts::IeeeSts::Counts,
      std_xref: Sts::IsoSts::StandardCrossReference,
      permissions: Sts::IsoSts::Permissions,
      abstract: Sts::IeeeSts::Abstract,
      kwd_group: Sts::IeeeSts::KwdGroup,
      xplore_article_id: Sts::IeeeSts::XploreArticleId,
      xplore_issue: Sts::IeeeSts::XploreIssue,
      xplore_pub_id: Sts::IeeeSts::XplorePubId,
      product_num: Sts::IeeeSts::ProductNum,
      contrib_group: Sts::IeeeSts::ContribGroup,
      publisher: Sts::IsoSts::Publisher,
      std_sponsor: Sts::IeeeSts::StdSponsor,
      approval: Sts::IeeeSts::Approval,
    }.each do |attr, klass|
      it "StdMeta##{attr} uses #{klass.name}" do
        expect(Sts::IeeeSts::StdMeta.attributes[attr].type).to eq(klass)
      end
    end
  end

  describe "IEEE content-model overrides wire the IEEE children" do
    {
      [Sts::IeeeSts::StdIdent, :std_id_group] => Sts::IeeeSts::StdIdGroup,
      [Sts::IeeeSts::StdIdGroup, :std_id] => Sts::IeeeSts::StdId,
      [Sts::IeeeSts::StdIdent, :isbn] => Sts::IeeeSts::Isbn,
      [Sts::IeeeSts::ContribGroup, :contrib] => Sts::IeeeSts::Contrib,
      [Sts::IeeeSts::Abstract, :paragraph] => Sts::IeeeSts::Paragraph,
      [Sts::IeeeSts::KwdGroup, :kwd] => Sts::IeeeSts::Kwd,
      [Sts::IeeeSts::StdSponsor, :committee] => Sts::IeeeSts::Committee,
      [Sts::IeeeSts::StdSponsor, :society] => Sts::IeeeSts::Society,
      [Sts::IeeeSts::Approval, :approval_date] =>
        Sts::IeeeSts::ApprovalDate,
      [Sts::IeeeSts::Approval, :std_org_name] => Sts::IeeeSts::StdOrgName,
      [Sts::IeeeSts::Counts, :fig_count] => Sts::IeeeSts::FigCount,
      [Sts::IeeeSts::Paragraph, :mixed_citation] =>
        Sts::IeeeSts::MixedCitation,
      [Sts::IeeeSts::Paragraph, :xref] => Sts::IsoSts::Xref,
      [Sts::IeeeSts::Paragraph, :inline_formula] =>
        Sts::IeeeSts::InlineFormula,
      [Sts::IeeeSts::Paragraph, :disp_formula] =>
        Sts::IeeeSts::DispFormula,
      [Sts::IeeeSts::Paragraph, :list] => Sts::IeeeSts::List,
      [Sts::IeeeSts::Paragraph, :def_list] => Sts::IeeeSts::DefList,
      [Sts::IeeeSts::Term, :inline_formula] =>
        Sts::IeeeSts::InlineFormula,
      [Sts::IeeeSts::DefItem, :term] => Sts::IeeeSts::Term,
      [Sts::IeeeSts::DefList, :def_item] => Sts::IeeeSts::DefItem,
      [Sts::IeeeSts::List, :list_item] => Sts::IeeeSts::ListItem,
      [Sts::IeeeSts::ListItem, :paragraph] => Sts::IeeeSts::Paragraph,
      [Sts::IeeeSts::DispFormula, :alternatives] =>
        Sts::IeeeSts::Alternatives,
      [Sts::IeeeSts::DispFormula, :legend] => Sts::IeeeSts::Legend,
      [Sts::IeeeSts::InlineFormula, :alternatives] =>
        Sts::IeeeSts::Alternatives,
      [Sts::IeeeSts::Alternatives, :tex_math] => Sts::IsoSts::TexMath,
      [Sts::IeeeSts::TermDisplay, :term] => Sts::IeeeSts::Term,
      [Sts::IeeeSts::TermDisplay, :def] => Sts::IsoSts::Def,
      [Sts::IeeeSts::TermSec, :term_display] =>
        Sts::IeeeSts::TermDisplay,
      [Sts::IeeeSts::MixedCitation, :publisher_loc] =>
        Sts::IsoSts::PublisherLoc,
      [Sts::IeeeSts::MixedCitation, :publisher_name] =>
        Sts::IsoSts::PublisherName,
      [Sts::IeeeSts::MixedCitation, :string_name] =>
        Sts::IsoSts::StringName,
      [Sts::IeeeSts::MixedCitation, :month] => Sts::IsoSts::Month,
      [Sts::IeeeSts::Ref, :mixed_citation] =>
        Sts::IeeeSts::MixedCitation,
      [Sts::IeeeSts::RefList, :ref] => Sts::IeeeSts::Ref,
      [Sts::IeeeSts::AppGroup, :app] => Sts::IeeeSts::App,
      [Sts::IeeeSts::App, :ref_list] => Sts::IeeeSts::RefList,
      [Sts::IeeeSts::Back, :app_group] => Sts::IeeeSts::AppGroup,
      [Sts::IeeeSts::Back, :sec] => Sts::IeeeSts::Sec,
      [Sts::IeeeSts::Body, :sec] => Sts::IeeeSts::Sec,
      [Sts::IeeeSts::Body, :term_sec] => Sts::IeeeSts::TermSec,
      [Sts::IeeeSts::Sec, :paragraph] => Sts::IeeeSts::Paragraph,
      [Sts::IeeeSts::Sec, :sec] => Sts::IeeeSts::Sec,
      [Sts::IeeeSts::Sec, :term_sec] => Sts::IeeeSts::TermSec,
      [Sts::IeeeSts::Sec, :boxed_text] => Sts::IeeeSts::BoxedText,
      [Sts::IeeeSts::BoxedText, :paragraph] => Sts::IeeeSts::Paragraph,
      [Sts::IeeeSts::Legend, :paragraph] => Sts::IeeeSts::Paragraph,
      [Sts::IeeeSts::Legend, :def_list] => Sts::IeeeSts::DefList,
    }.each do |(model, attr), klass|
      it "#{model.name.split('::').last}##{attr} uses #{klass.name}" do
        expect(model.attributes[attr].type).to eq(klass)
      end
    end
  end

  describe "IEEE leaf round-trips" do
    {
      StdId: '<std-id std-id-type="full">IEEE Std 1127-2013</std-id>',
      StdIdGroup: "<std-id-group>" \
                  '<std-id std-id-type="full">IEEE Std 1127-2013</std-id>' \
                  "</std-id-group>",
      Isbn: '<isbn publication-format="online" specific-use="ISBN-13">' \
            "978-0-7381-8880-5</isbn>",
      PubDate: '<pub-date date-type="published" ' \
               'iso-8601-date="2014-01-30">30 January 2014</pub-date>',
      XploreArticleId: "<xplore-article-id>1234567</xplore-article-id>",
      XploreIssue: "<xplore-issue>42</xplore-issue>",
      XplorePubId: "<xplore-pub-id>123456</xplore-pub-id>",
      ProductNum: '<product-num publication-format="online">' \
                  "STD98512</product-num>",
      FigCount: '<fig-count count="2"/>',
      Committee: "<committee>Substations Committee</committee>",
      Society: "<society>IEEE Power and Energy Society</society>",
      StdOrgName: "<std-org-name>IEEE-SA Standards Board</std-org-name>",
      Contrib: '<contrib id="c1" contrib-type="member" emeritus="yes"/>',
      ApprovalDate: '<approval-date date-type="received" ' \
                    'iso-8601-date="2013-12-11"><day>11</day>' \
                    "<month>December</month><year>2013</year>" \
                    "</approval-date>",
    }.each do |klass, xml|
      it "IeeeSts::#{klass} round-trips its IEEE attributes" do
        model = Sts::IeeeSts.const_get(klass)
        expect(model.to_xml(model.from_xml(xml)))
          .to be_xml_equivalent_to(xml)
      end
    end
  end
end
