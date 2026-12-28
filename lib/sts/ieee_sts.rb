# frozen_string_literal: true

module Sts
  # IEEE Standards DTD with MathML 3.0 v2.0 (20230831) — the IEEE STS
  # profile of the ISOSTS family. Shared elements are modelled by
  # Sts::IsoSts; this namespace adds only the IEEE-2.0 delta:
  # <std-meta>, IEEE-specific metadata leaves, and the few shared
  # classes whose IEEE content models differ from ISOSTS.
  module IeeeSts
    autoload :AliNamespace, "#{__dir__}/ieee_sts/ali_namespace"
    autoload :Standard, "#{__dir__}/ieee_sts/standard"
    autoload :Front, "#{__dir__}/ieee_sts/front"
    autoload :StdMeta, "#{__dir__}/ieee_sts/std_meta"
    autoload :StdIdent, "#{__dir__}/ieee_sts/std_ident"
    autoload :StdIdGroup, "#{__dir__}/ieee_sts/std_id_group"
    autoload :StdId, "#{__dir__}/ieee_sts/std_id"
    autoload :Isbn, "#{__dir__}/ieee_sts/isbn"
    autoload :PubDate, "#{__dir__}/ieee_sts/pub_date"
    autoload :Contrib, "#{__dir__}/ieee_sts/contrib"
    autoload :ContribGroup, "#{__dir__}/ieee_sts/contrib_group"
    autoload :Abstract, "#{__dir__}/ieee_sts/abstract"
    autoload :KwdGroup, "#{__dir__}/ieee_sts/kwd_group"
    autoload :Kwd, "#{__dir__}/ieee_sts/kwd"
    autoload :Counts, "#{__dir__}/ieee_sts/counts"
    autoload :FigCount, "#{__dir__}/ieee_sts/fig_count"
    autoload :TableCount, "#{__dir__}/ieee_sts/table_count"
    autoload :EquationCount, "#{__dir__}/ieee_sts/equation_count"
    autoload :RefCount, "#{__dir__}/ieee_sts/ref_count"
    autoload :XploreArticleId, "#{__dir__}/ieee_sts/xplore_article_id"
    autoload :XploreIssue, "#{__dir__}/ieee_sts/xplore_issue"
    autoload :XplorePubId, "#{__dir__}/ieee_sts/xplore_pub_id"
    autoload :ProductNum, "#{__dir__}/ieee_sts/product_num"
    autoload :StdSponsor, "#{__dir__}/ieee_sts/std_sponsor"
    autoload :Committee, "#{__dir__}/ieee_sts/committee"
    autoload :Society, "#{__dir__}/ieee_sts/society"
    autoload :Approval, "#{__dir__}/ieee_sts/approval"
    autoload :ApprovalDate, "#{__dir__}/ieee_sts/approval_date"
    autoload :StdOrgName, "#{__dir__}/ieee_sts/std_org_name"
    autoload :Notes, "#{__dir__}/ieee_sts/notes"

    # IEEE content-model overrides of shared IsoSts elements
    autoload :Body, "#{__dir__}/ieee_sts/body"
    autoload :Back, "#{__dir__}/ieee_sts/back"
    autoload :Sec, "#{__dir__}/ieee_sts/sec"
    autoload :App, "#{__dir__}/ieee_sts/app"
    autoload :AppGroup, "#{__dir__}/ieee_sts/app_group"
    autoload :BoxedText, "#{__dir__}/ieee_sts/boxed_text"
    autoload :Paragraph, "#{__dir__}/ieee_sts/paragraph"
    autoload :List, "#{__dir__}/ieee_sts/list"
    autoload :ListItem, "#{__dir__}/ieee_sts/list_item"
    autoload :Term, "#{__dir__}/ieee_sts/term"
    autoload :DefItem, "#{__dir__}/ieee_sts/def_item"
    autoload :DefList, "#{__dir__}/ieee_sts/def_list"
    autoload :MixedCitation, "#{__dir__}/ieee_sts/mixed_citation"
    autoload :Ref, "#{__dir__}/ieee_sts/ref"
    autoload :RefList, "#{__dir__}/ieee_sts/ref_list"
    autoload :TermSec, "#{__dir__}/ieee_sts/term_sec"
    autoload :TermDisplay, "#{__dir__}/ieee_sts/term_display"
    autoload :DispFormula, "#{__dir__}/ieee_sts/disp_formula"
    autoload :InlineFormula, "#{__dir__}/ieee_sts/inline_formula"
    autoload :Alternatives, "#{__dir__}/ieee_sts/alternatives"
    autoload :Legend, "#{__dir__}/ieee_sts/legend"
  end
end
