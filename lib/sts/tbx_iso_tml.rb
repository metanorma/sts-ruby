# frozen_string_literal: true

module Sts
  module TbxIsoTml
    autoload :Bold, "#{__dir__}/tbx_iso_tml/bold"
    autoload :Caption, "#{__dir__}/tbx_iso_tml/caption"
    autoload :Col, "#{__dir__}/tbx_iso_tml/col"
    autoload :CrossReference, "#{__dir__}/tbx_iso_tml/cross_reference"
    autoload :Definition, "#{__dir__}/tbx_iso_tml/definition"
    autoload :EntailedTerm, "#{__dir__}/tbx_iso_tml/entailed_term"
    autoload :Example, "#{__dir__}/tbx_iso_tml/example"
    autoload :ExternalCrossReference,
             "#{__dir__}/tbx_iso_tml/external_cross_reference"
    autoload :ExternalGraphic, "#{__dir__}/tbx_iso_tml/external_graphic"
    autoload :ExternalSource, "#{__dir__}/tbx_iso_tml/external_source"
    autoload :GeographicalUsage, "#{__dir__}/tbx_iso_tml/geographical_usage"
    autoload :GrammaticalGender, "#{__dir__}/tbx_iso_tml/grammatical_gender"
    autoload :GrammaticalNumber, "#{__dir__}/tbx_iso_tml/grammatical_number"
    autoload :Italic, "#{__dir__}/tbx_iso_tml/italic"
    autoload :LangSet, "#{__dir__}/tbx_iso_tml/lang_set"
    autoload :NormativeAuthorization,
             "#{__dir__}/tbx_iso_tml/normative_authorization"
    autoload :Note, "#{__dir__}/tbx_iso_tml/note"
    autoload :PartOfSpeech, "#{__dir__}/tbx_iso_tml/part_of_speech"
    autoload :Pronunciation, "#{__dir__}/tbx_iso_tml/pronunciation"
    autoload :See, "#{__dir__}/tbx_iso_tml/see"
    autoload :Source, "#{__dir__}/tbx_iso_tml/source"
    autoload :SubjectField, "#{__dir__}/tbx_iso_tml/subject_field"
    autoload :Sup, "#{__dir__}/tbx_iso_tml/sup"
    autoload :Table, "#{__dir__}/tbx_iso_tml/table"
    autoload :TableBreak, "#{__dir__}/tbx_iso_tml/table_break"
    autoload :TableWrap, "#{__dir__}/tbx_iso_tml/table_wrap"
    autoload :TableWrapFoot, "#{__dir__}/tbx_iso_tml/table_wrap_foot"
    autoload :Tbody, "#{__dir__}/tbx_iso_tml/tbody"
    autoload :Td, "#{__dir__}/tbx_iso_tml/td"
    autoload :Term, "#{__dir__}/tbx_iso_tml/term"
    autoload :TermEntry, "#{__dir__}/tbx_iso_tml/term_entry"
    autoload :TermInformationGroup,
             "#{__dir__}/tbx_iso_tml/term_information_group"
    autoload :TermType, "#{__dir__}/tbx_iso_tml/term_type"
    autoload :Th, "#{__dir__}/tbx_iso_tml/th"
    autoload :Thead, "#{__dir__}/tbx_iso_tml/thead"
    autoload :Tfoot, "#{__dir__}/tbx_iso_tml/tfoot"
    autoload :Colgroup, "#{__dir__}/tbx_iso_tml/colgroup"
    autoload :Tr, "#{__dir__}/tbx_iso_tml/tr"
    autoload :UsageNote, "#{__dir__}/tbx_iso_tml/usage_note"
    autoload :XMathML, "#{__dir__}/tbx_iso_tml/x_math_ml"
    autoload :Xref, "#{__dir__}/tbx_iso_tml/xref"

    ModelLoader.load_all(self)
  end
end
