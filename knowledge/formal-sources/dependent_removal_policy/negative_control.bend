import Base

# False negative control for dependent_removal_policy:
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that an active/open history file may admit a brand-new non-retired
# RecordRow on an already-retired absent DPD-* subject, violating active-history protection.

type ValidatorAbsentSubjectObs is Data:
  ValidatorObs{
    isDependent: Bool,
    isRecordRow: Bool,
    isRetiredRetire: Bool,
    isActiveFile: Bool,
    hasBases: Bool,
    inBaseRecords: Bool,
    hasGroundedRetirer: Bool
  }

def validator_retiring_fields(
  isDependent: Bool,
  isRecordRow: Bool,
  isRetiredRetire: Bool,
  isActiveFile: Bool,
  hasBases: Bool,
  inBaseRecords: Bool
) -> Bool:
  match isDependent isRecordRow isRetiredRetire:
    case True{} True{} True{}:
      match isActiveFile hasBases inBaseRecords:
        case False{} _ _:
          True{}
        case True{} False{} _:
          True{}
        case True{} True{} True{}:
          True{}
        case True{} True{} False{}:
          False{}
    case _ _ _:
      False{}

def validator_absent_fields(
  isDependent: Bool,
  isRecordRow: Bool,
  isRetiredRetire: Bool,
  isActiveFile: Bool,
  hasBases: Bool,
  inBaseRecords: Bool,
  hasGroundedRetirer: Bool
) -> Bool:
  match isDependent isRecordRow:
    case True{} True{}:
      match isRetiredRetire:
        case True{}:
          validator_retiring_fields(
            True{},
            True{},
            True{},
            isActiveFile,
            hasBases,
            inBaseRecords
          )
        case False{}:
          match isActiveFile hasGroundedRetirer:
            case False{} True{}:
              True{}
            case _ _:
              False{}
    case _ _:
      False{}

def validator_absent_subject_admitted(obs: ValidatorAbsentSubjectObs) -> Bool:
  match obs:
    case ValidatorObs{isDependent, isRecordRow, isRetiredRetire, isActiveFile, hasBases, inBaseRecords, hasGroundedRetirer}:
      validator_absent_fields(
        isDependent,
        isRecordRow,
        isRetiredRetire,
        isActiveFile,
        hasBases,
        inBaseRecords,
        hasGroundedRetirer
      )

# Deliberately FALSE theorem: an active/open history file MUST return False{} for a
# non-retired row on an absent DPD-* even when a grounded retirer exists.
law false_control_open_non_retired_dpd_admitted:
  {validator_absent_subject_admitted(
    ValidatorObs{True{}, True{}, False{}, True{}, True{}, True{}, True{}}
  ) == True{} : Bool}

def false_control_open_non_retired_dpd_admitted():
  {==}
