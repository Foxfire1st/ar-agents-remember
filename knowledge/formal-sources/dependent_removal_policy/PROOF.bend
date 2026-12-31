import Base

# Formalization of the pure finite DPD-* retired-subject admission policy
# (L115-R1 / L115-R2 / L115-R3).
#
# Direct 1-to-1 model of:
# - mcp/src/agents_remember/models/knowledge_files/history_writer_checks.py:
#     ValidatorAbsentSubjectObs,
#     validator_retiring_row_grounds_removal,
#     validator_absent_subject_admitted,
#     WriterRetiredSubjectObs,
#     writer_removal_grounded,
#     writer_owner_history_admitted,
#     writer_reauthor_absent_subject_admitted

# ---- Finite observation records (history_writer_checks.py) ----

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

type WriterRetiredSubjectObs is Data:
  WriterObs{
    isDependent: Bool,
    isRecordRow: Bool,
    isRetiredRetire: Bool,
    removedNow: Bool,
    hasBase: Bool,
    inBaseDependent: Bool,
    inBaseOwnRetiredHistory: Bool,
    prewriteOpenRetiredRow: Bool,
    hasValidRevision: Bool
  }

# ---- Exact pure decision functions (history_writer_checks.py) ----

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

def validator_retiring_row_grounds_removal(obs: ValidatorAbsentSubjectObs) -> Bool:
  match obs:
    case ValidatorObs{isDependent, isRecordRow, isRetiredRetire, isActiveFile, hasBases, inBaseRecords, hasGroundedRetirer}:
      validator_retiring_fields(
        isDependent,
        isRecordRow,
        isRetiredRetire,
        isActiveFile,
        hasBases,
        inBaseRecords
      )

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

def writer_grounded_fields(
  removedNow: Bool,
  hasBase: Bool,
  inBaseDependent: Bool,
  inBaseOwnRetiredHistory: Bool
) -> Bool:
  match removedNow:
    case True{}:
      True{}
    case False{}:
      match hasBase:
        case False{}:
          False{}
        case True{}:
          match inBaseDependent inBaseOwnRetiredHistory:
            case True{} _:
              True{}
            case False{} True{}:
              True{}
            case False{} False{}:
              False{}

def writer_removal_grounded(obs: WriterRetiredSubjectObs) -> Bool:
  match obs:
    case WriterObs{isDependent, isRecordRow, isRetiredRetire, removedNow, hasBase, inBaseDependent, inBaseOwnRetiredHistory, prewriteOpenRetiredRow, hasValidRevision}:
      writer_grounded_fields(
        removedNow,
        hasBase,
        inBaseDependent,
        inBaseOwnRetiredHistory
      )

def writer_owner_fields(
  isDependent: Bool,
  isRecordRow: Bool,
  isRetiredRetire: Bool,
  removedNow: Bool,
  hasBase: Bool,
  inBaseDependent: Bool,
  inBaseOwnRetiredHistory: Bool
) -> Bool:
  match isDependent isRecordRow isRetiredRetire:
    case True{} True{} True{}:
      writer_grounded_fields(
        removedNow,
        hasBase,
        inBaseDependent,
        inBaseOwnRetiredHistory
      )
    case _ _ _:
      False{}

def writer_owner_history_admitted(obs: WriterRetiredSubjectObs) -> Bool:
  match obs:
    case WriterObs{isDependent, isRecordRow, isRetiredRetire, removedNow, hasBase, inBaseDependent, inBaseOwnRetiredHistory, prewriteOpenRetiredRow, hasValidRevision}:
      writer_owner_fields(
        isDependent,
        isRecordRow,
        isRetiredRetire,
        removedNow,
        hasBase,
        inBaseDependent,
        inBaseOwnRetiredHistory
      )

def writer_reauthor_fields(
  isDependent: Bool,
  isRecordRow: Bool,
  isRetiredRetire: Bool,
  removedNow: Bool,
  hasBase: Bool,
  inBaseDependent: Bool,
  inBaseOwnRetiredHistory: Bool,
  prewriteOpenRetiredRow: Bool,
  hasValidRevision: Bool
) -> Bool:
  match isDependent isRecordRow isRetiredRetire:
    case True{} True{} True{}:
      match prewriteOpenRetiredRow hasValidRevision:
        case True{} True{}:
          writer_grounded_fields(
            removedNow,
            hasBase,
            inBaseDependent,
            inBaseOwnRetiredHistory
          )
        case _ _:
          False{}
    case _ _ _:
      False{}

def writer_reauthor_absent_subject_admitted(obs: WriterRetiredSubjectObs) -> Bool:
  match obs:
    case WriterObs{isDependent, isRecordRow, isRetiredRetire, removedNow, hasBase, inBaseDependent, inBaseOwnRetiredHistory, prewriteOpenRetiredRow, hasValidRevision}:
      writer_reauthor_fields(
        isDependent,
        isRecordRow,
        isRetiredRetire,
        removedNow,
        hasBase,
        inBaseDependent,
        inBaseOwnRetiredHistory,
        prewriteOpenRetiredRow,
        hasValidRevision
      )

# ---- Constructor disjointness ----

def is_true_type(b: Bool) -> Type:
  match b:
    case True{}:
      Unit
    case False{}:
      Empty

law true_ne_false:
  for e: {True{} == False{} : Bool}
  Empty

def true_ne_false(e):
  %e : is_true_type(_)
  Unit{}

# ====================================================================
# CLAIM 1: Non-widening across record kinds (validator, writer, reauthor)
# ====================================================================

law claim_1_non_widening_validator:
  for +isRec: Bool
  for +isRet: Bool
  for +isAct: Bool
  for +hasB: Bool
  for +inB: Bool
  for +hasG: Bool
  {validator_retiring_row_grounds_removal(ValidatorObs{False{}, isRec, isRet, isAct, hasB, inB, hasG}) == False{} : Bool}
  & {validator_absent_subject_admitted(ValidatorObs{False{}, isRec, isRet, isAct, hasB, inB, hasG}) == False{} : Bool}
  & {validator_retiring_row_grounds_removal(ValidatorObs{True{}, False{}, isRet, isAct, hasB, inB, hasG}) == False{} : Bool}
  & {validator_absent_subject_admitted(ValidatorObs{True{}, False{}, isRet, isAct, hasB, inB, hasG}) == False{} : Bool}

def claim_1_non_widening_validator(isRec, isRet, isAct, hasB, inB, hasG):
  ({==}, ({==}, ({==}, {==})))

law claim_1_non_widening_writer:
  for +isRec: Bool
  for +isRet: Bool
  for +remNow: Bool
  for +hasB: Bool
  for +inBDep: Bool
  for +inBHist: Bool
  for +preOpen: Bool
  for +validRev: Bool
  {writer_owner_history_admitted(WriterObs{False{}, isRec, isRet, remNow, hasB, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{False{}, isRec, isRet, remNow, hasB, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}
  & {writer_owner_history_admitted(WriterObs{True{}, False{}, isRet, remNow, hasB, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{True{}, False{}, isRet, remNow, hasB, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}

def claim_1_non_widening_writer(isRec, isRet, remNow, hasB, inBDep, inBHist, preOpen, validRev):
  ({==}, ({==}, ({==}, {==})))

# ====================================================================
# CLAIM 2: Grounding, anti-fabrication, and explicit no-base residual
# ====================================================================

law claim_2_validator_blocks_active_fabrication_with_bases:
  for +isDep: Bool
  for +isRec: Bool
  for +isRet: Bool
  for +hasG: Bool
  {validator_retiring_row_grounds_removal(ValidatorObs{isDep, isRec, isRet, True{}, True{}, False{}, hasG}) == False{} : Bool}
  & {validator_absent_subject_admitted(ValidatorObs{isDep, isRec, isRet, True{}, True{}, False{}, hasG}) == False{} : Bool}

def claim_2_validator_blocks_active_fabrication_with_bases(isDep, isRec, isRet, hasG):
  match isDep isRec isRet:
    case True{} True{} True{}:
      ({==}, {==})
    case True{} True{} False{}:
      ({==}, {==})
    case True{} False{} _:
      ({==}, {==})
    case False{} _ _:
      ({==}, {==})

law claim_2_validator_no_base_residual_explicit:
  for +isAct: Bool
  for +inB: Bool
  for +hasG: Bool
  {validator_retiring_row_grounds_removal(ValidatorObs{True{}, True{}, True{}, isAct, False{}, inB, hasG}) == True{} : Bool}
  & {validator_absent_subject_admitted(ValidatorObs{True{}, True{}, True{}, isAct, False{}, inB, hasG}) == True{} : Bool}

def claim_2_validator_no_base_residual_explicit(isAct, inB, hasG):
  match isAct:
    case True{}:
      ({==}, {==})
    case False{}:
      ({==}, {==})

law claim_2_writer_fails_closed_without_base_or_grounding:
  for +isDep: Bool
  for +isRec: Bool
  for +isRet: Bool
  for +inBDep: Bool
  for +inBHist: Bool
  for +preOpen: Bool
  for +validRev: Bool
  {writer_removal_grounded(WriterObs{isDep, isRec, isRet, False{}, False{}, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}
  & {writer_owner_history_admitted(WriterObs{isDep, isRec, isRet, False{}, False{}, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{isDep, isRec, isRet, False{}, False{}, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}
  & {writer_removal_grounded(WriterObs{isDep, isRec, isRet, False{}, True{}, False{}, False{}, preOpen, validRev}) == False{} : Bool}
  & {writer_owner_history_admitted(WriterObs{isDep, isRec, isRet, False{}, True{}, False{}, False{}, preOpen, validRev}) == False{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{isDep, isRec, isRet, False{}, True{}, False{}, False{}, preOpen, validRev}) == False{} : Bool}

def claim_2_writer_fails_closed_without_base_or_grounding(isDep, isRec, isRet, inBDep, inBHist, preOpen, validRev):
  match isDep isRec isRet preOpen validRev:
    case True{} True{} True{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case True{} True{} True{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case True{} True{} True{} False{} _:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case True{} True{} False{} _ _:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case True{} False{} _ _ _:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case False{} _ _ _ _:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))

# ====================================================================
# CLAIM 3: Active-history protection and closed-history preservation
# ====================================================================

law claim_3_active_never_admits_non_retired_and_closed_preserved:
  for +isDep: Bool
  for +isRec: Bool
  for +isRet: Bool
  for +hasB: Bool
  for +inB: Bool
  for +hasG: Bool
  {validator_absent_subject_admitted(ValidatorObs{isDep, isRec, False{}, True{}, hasB, inB, hasG}) == False{} : Bool}
  & {validator_absent_subject_admitted(ValidatorObs{True{}, True{}, isRet, False{}, hasB, inB, True{}}) == True{} : Bool}
  & {validator_absent_subject_admitted(ValidatorObs{True{}, True{}, False{}, False{}, hasB, inB, False{}}) == False{} : Bool}

def claim_3_active_never_admits_non_retired_and_closed_preserved(isDep, isRec, isRet, hasB, inB, hasG):
  match isDep isRec isRet hasB:
    case True{} True{} True{} True{}:
      ({==}, ({==}, {==}))
    case True{} True{} True{} False{}:
      ({==}, ({==}, {==}))
    case True{} True{} False{} _:
      ({==}, ({==}, {==}))
    case True{} False{} True{} True{}:
      ({==}, ({==}, {==}))
    case True{} False{} True{} False{}:
      ({==}, ({==}, {==}))
    case True{} False{} False{} _:
      ({==}, ({==}, {==}))
    case False{} _ True{} True{}:
      ({==}, ({==}, {==}))
    case False{} _ True{} False{}:
      ({==}, ({==}, {==}))
    case False{} _ False{} _:
      ({==}, ({==}, {==}))

law claim_3_writer_never_admits_non_retired:
  for +isDep: Bool
  for +isRec: Bool
  for +remNow: Bool
  for +hasB: Bool
  for +inBDep: Bool
  for +inBHist: Bool
  for +preOpen: Bool
  for +validRev: Bool
  {writer_owner_history_admitted(WriterObs{isDep, isRec, False{}, remNow, hasB, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{isDep, isRec, False{}, remNow, hasB, inBDep, inBHist, preOpen, validRev}) == False{} : Bool}

def claim_3_writer_never_admits_non_retired(isDep, isRec, remNow, hasB, inBDep, inBHist, preOpen, validRev):
  match isDep isRec:
    case True{} True{}:
      ({==}, {==})
    case True{} False{}:
      ({==}, {==})
    case False{} _:
      ({==}, {==})

# ====================================================================
# CLAIM 4: Multi-write idempotence and 3-boundary agreement
# ====================================================================

law claim_4_multiwrite_idempotence_and_agreement:
  for +remNow: Bool
  for +inBHist: Bool
  for +hasG: Bool
  {writer_owner_history_admitted(WriterObs{True{}, True{}, True{}, remNow, True{}, True{}, inBHist, True{}, True{}}) == True{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{True{}, True{}, True{}, remNow, True{}, True{}, inBHist, True{}, True{}}) == True{} : Bool}
  & {validator_absent_subject_admitted(ValidatorObs{True{}, True{}, True{}, True{}, True{}, True{}, hasG}) == True{} : Bool}

def claim_4_multiwrite_idempotence_and_agreement(remNow, inBHist, hasG):
  match remNow:
    case True{}:
      ({==}, ({==}, {==}))
    case False{}:
      ({==}, ({==}, {==}))

law claim_4_reauthor_requires_prewrite_open_row_and_valid_revision:
  for +isDep: Bool
  for +isRec: Bool
  for +isRet: Bool
  for +remNow: Bool
  for +hasB: Bool
  for +inBDep: Bool
  for +inBHist: Bool
  for +preOpen: Bool
  for +validRev: Bool
  {writer_reauthor_absent_subject_admitted(WriterObs{isDep, isRec, isRet, remNow, hasB, inBDep, inBHist, False{}, validRev}) == False{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{isDep, isRec, isRet, remNow, hasB, inBDep, inBHist, preOpen, False{}}) == False{} : Bool}

def claim_4_reauthor_requires_prewrite_open_row_and_valid_revision(isDep, isRec, isRet, remNow, hasB, inBDep, inBHist, preOpen, validRev):
  match isDep isRec isRet preOpen:
    case True{} True{} True{} True{}:
      ({==}, {==})
    case True{} True{} True{} False{}:
      ({==}, {==})
    case True{} True{} False{} _:
      ({==}, {==})
    case True{} False{} _ _:
      ({==}, {==})
    case False{} _ _ _:
      ({==}, {==})

law claim_4_same_owner_base_history_grounding:
  for +remNow: Bool
  for +inBDep: Bool
  {writer_owner_history_admitted(WriterObs{True{}, True{}, True{}, remNow, True{}, inBDep, True{}, True{}, True{}}) == True{} : Bool}
  & {writer_reauthor_absent_subject_admitted(WriterObs{True{}, True{}, True{}, remNow, True{}, inBDep, True{}, True{}, True{}}) == True{} : Bool}

def claim_4_same_owner_base_history_grounding(remNow, inBDep):
  match remNow inBDep:
    case True{} _:
      ({==}, {==})
    case False{} True{}:
      ({==}, {==})
    case False{} False{}:
      ({==}, {==})
