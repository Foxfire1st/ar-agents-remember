import Base

# Formalization of Stage 1 deleted-uncarded short-circuit, allowed_actions derivation,
# and narrow deterministic provenance admission (BUG-R116@v1, INV-YAWCR1, INV-0GBWN7,
# INV-K478W9, FAM-Q20PAQ).
#
# Direct 1-to-1 finite model of:
# - mcp/src/agents_remember/models/curation_pipeline/records.py
#     (CardPresence, ScopeActionKind, Stage1TargetObs,
#      should_short_circuit_deleted_uncarded, derive_allowed_actions,
#      ProvenanceItemKind, ProvenanceAdmissionObs,
#      deterministic_provenance_exempt, provenance_item_admitted)

# ---- Core policy enums ----

type CardPresence is Data:
  CardAbsent{}
  CardRegularFile{}
  CardNonRegularOrError{}

type ScopeActionKind is Data:
  ScopeNormal{}
  ScopeEdit{}
  ScopeNoteOnly{}

# Non-empty image of derive_allowed_actions (totality witnesses non-emptiness).
type ActionSet is Data:
  ActionsUnchanged{}
  ActionsUnchangedCreate{}
  ActionsCreate{}
  ActionsUnchangedUpdate{}
  ActionsUpdate{}
  ActionsUnchangedUpdateDelete{}
  ActionsUpdateDelete{}

type ProvenanceItemKind is Data:
  KindEntry{}
  KindRecord{}
  KindHistory{}

# ---- Observation records ----

type Stage1TargetObs is Data:
  TargetObs{
    isOverview: Bool,
    cardState: CardPresence,
    sidecarAbsent: Bool,
    memoryPairOtherSide: Bool,
    hasRefAnchorEntry: Bool,
    sidecarUnreadable: Bool,
    countedCardChange: Bool,
    hasRequiredStaleRefs: Bool,
    hasBoundSources: Bool,
    allSourcesBundleDeleted: Bool,
    allSourcesLstatAbsent: Bool,
    sourceLiveRegular: Bool,
    renameOrMixedGroup: Bool,
    scopeKind: ScopeActionKind
  }

type ProvenanceAdmissionObs is Data:
  ProvObs{
    itemKind: ProvenanceItemKind,
    hasProvenanceItem: Bool,
    loggedCallPresent: Bool,
    hasSourceCallId: Bool,
    keyIsOnboarding: Bool,
    hasDeterministicOrigin: Bool,
    deterministicRuleOk: Bool,
    deterministicPhaseOk: Bool,
    deterministicSubjectMatches: Bool,
    deterministicEvidenceValid: Bool,
    historyDispositionNoImpact: Bool
  }

# ---- Boolean helpers ----

def bool_not(a: Bool) -> Bool:
  match a:
    case True{}:
      False{}
    case False{}:
      True{}

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

def bool_or(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      True{}
    case False{}:
      b

# ---- ActionSet membership queries ----

def action_allows_unchanged(s: ActionSet) -> Bool:
  match s:
    case ActionsUnchanged{}:
      True{}
    case ActionsUnchangedCreate{}:
      True{}
    case ActionsUnchangedUpdate{}:
      True{}
    case ActionsUnchangedUpdateDelete{}:
      True{}
    case _:
      False{}

def action_allows_create(s: ActionSet) -> Bool:
  match s:
    case ActionsUnchangedCreate{}:
      True{}
    case ActionsCreate{}:
      True{}
    case _:
      False{}

def action_allows_update(s: ActionSet) -> Bool:
  match s:
    case ActionsUnchangedUpdate{}:
      True{}
    case ActionsUpdate{}:
      True{}
    case ActionsUnchangedUpdateDelete{}:
      True{}
    case ActionsUpdateDelete{}:
      True{}
    case _:
      False{}

def action_allows_delete(s: ActionSet) -> Bool:
  match s:
    case ActionsUnchangedUpdateDelete{}:
      True{}
    case ActionsUpdateDelete{}:
      True{}
    case _:
      False{}

# ---- Exact Stage 1 pure decision functions ----

def is_normal_scope(sk: ScopeActionKind) -> Bool:
  match sk:
    case ScopeNormal{}:
      True{}
    case _:
      False{}

def is_card_absent(cp: CardPresence) -> Bool:
  match cp:
    case CardAbsent{}:
      True{}
    case _:
      False{}

def sc_tail_1(rmix: Bool) -> Bool:
  bool_not(rmix)

def sc_tail_2(liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(bool_not(liveReg), sc_tail_1(rmix))

def sc_tail_3(allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(allAbs, sc_tail_2(liveReg, rmix))

def sc_tail_4(allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(allDel, sc_tail_3(allAbs, liveReg, rmix))

def sc_tail_5(hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(hasBound, sc_tail_4(allDel, allAbs, liveReg, rmix))

def sc_tail_6(stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(bool_not(stale), sc_tail_5(hasBound, allDel, allAbs, liveReg, rmix))

def sc_tail_7(counted: Bool, stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(bool_not(counted), sc_tail_6(stale, hasBound, allDel, allAbs, liveReg, rmix))

def sc_tail_8(scUnr: Bool, counted: Bool, stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(bool_not(scUnr), sc_tail_7(counted, stale, hasBound, allDel, allAbs, liveReg, rmix))

def sc_tail_9(hasRef: Bool, scUnr: Bool, counted: Bool, stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(bool_not(hasRef), sc_tail_8(scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix))

def sc_tail_10(otherSide: Bool, hasRef: Bool, scUnr: Bool, counted: Bool, stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(bool_not(otherSide), sc_tail_9(hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix))

def sc_tail_11(scAbs: Bool, otherSide: Bool, hasRef: Bool, scUnr: Bool, counted: Bool, stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(scAbs, sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix))

def sc_tail_12(cp: CardPresence, scAbs: Bool, otherSide: Bool, hasRef: Bool, scUnr: Bool, counted: Bool, stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(is_card_absent(cp), sc_tail_11(scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix))

def sc_tail_13(isOv: Bool, cp: CardPresence, scAbs: Bool, otherSide: Bool, hasRef: Bool, scUnr: Bool, counted: Bool, stale: Bool, hasBound: Bool, allDel: Bool, allAbs: Bool, liveReg: Bool, rmix: Bool) -> Bool:
  bool_and(bool_not(isOv), sc_tail_12(cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix))

def should_short_circuit_deleted_uncarded(obs: Stage1TargetObs) -> Bool:
  match obs:
    case TargetObs{isOverview, cardState, sidecarAbsent, memoryPairOtherSide, hasRefAnchorEntry, sidecarUnreadable, countedCardChange, hasRequiredStaleRefs, hasBoundSources, allSourcesBundleDeleted, allSourcesLstatAbsent, sourceLiveRegular, renameOrMixedGroup, scopeKind}:
      bool_and(
        is_normal_scope(scopeKind),
        sc_tail_13(isOverview, cardState, sidecarAbsent, memoryPairOtherSide, hasRefAnchorEntry, sidecarUnreadable, countedCardChange, hasRequiredStaleRefs, hasBoundSources, allSourcesBundleDeleted, allSourcesLstatAbsent, sourceLiveRegular, renameOrMixedGroup)
      )

def derive_regular_card_actions(scopeKind: ScopeActionKind, hasRequiredStaleRefs: Bool) -> ActionSet:
  match scopeKind hasRequiredStaleRefs:
    case ScopeNormal{} False{}:
      ActionsUnchangedUpdateDelete{}
    case ScopeNormal{} True{}:
      ActionsUpdateDelete{}
    case ScopeEdit{} False{}:
      ActionsUnchangedUpdate{}
    case ScopeEdit{} True{}:
      ActionsUpdate{}
    case ScopeNoteOnly{} False{}:
      ActionsUnchangedUpdate{}
    case ScopeNoteOnly{} True{}:
      ActionsUpdate{}

def derive_nonregular_card_actions(canCreate: Bool, scopeKind: ScopeActionKind, hasRequiredStaleRefs: Bool) -> ActionSet:
  match canCreate scopeKind hasRequiredStaleRefs:
    case True{} ScopeNormal{} False{}:
      ActionsUnchangedCreate{}
    case True{} ScopeNormal{} True{}:
      ActionsCreate{}
    case True{} ScopeEdit{} False{}:
      ActionsUnchangedCreate{}
    case True{} ScopeEdit{} True{}:
      ActionsCreate{}
    case _ _ _:
      ActionsUnchanged{}

def derive_allowed_actions(obs: Stage1TargetObs) -> ActionSet:
  match obs:
    case TargetObs{isOverview, cardState, sidecarAbsent, _, _, _, _, hasRequiredStaleRefs, _, allSourcesBundleDeleted, _, sourceLiveRegular, _, scopeKind}:
      match cardState:
        case CardRegularFile{}:
          derive_regular_card_actions(scopeKind, hasRequiredStaleRefs)
        case CardAbsent{}:
          derive_nonregular_card_actions(
            bool_and(
              sidecarAbsent,
              bool_or(isOverview, bool_and(sourceLiveRegular, bool_not(allSourcesBundleDeleted)))
            ),
            scopeKind,
            hasRequiredStaleRefs
          )
        case CardNonRegularOrError{}:
          ActionsUnchanged{}

# ---- Exact provenance admission pure decision functions ----

def is_history_kind(k: ProvenanceItemKind) -> Bool:
  match k:
    case KindHistory{}:
      True{}
    case _:
      False{}

def deterministic_provenance_exempt(obs: ProvenanceAdmissionObs) -> Bool:
  match obs:
    case ProvObs{itemKind, hasProvenanceItem, _, hasSourceCallId, keyIsOnboarding, hasDeterministicOrigin, deterministicRuleOk, deterministicPhaseOk, deterministicSubjectMatches, deterministicEvidenceValid, historyDispositionNoImpact}:
      bool_and(
        hasProvenanceItem,
        bool_and(
          is_history_kind(itemKind),
          bool_and(
            keyIsOnboarding,
            bool_and(
              hasDeterministicOrigin,
              bool_and(
                bool_not(hasSourceCallId),
                bool_and(
                  deterministicRuleOk,
                  bool_and(
                    deterministicPhaseOk,
                    bool_and(
                      deterministicSubjectMatches,
                      bool_and(deterministicEvidenceValid, historyDispositionNoImpact)
                    )
                  )
                )
              )
            )
          )
        )
      )

def provenance_item_admitted(obs: ProvenanceAdmissionObs) -> Bool:
  match obs:
    case ProvObs{itemKind, hasProvenanceItem, loggedCallPresent, hasSourceCallId, keyIsOnboarding, hasDeterministicOrigin, deterministicRuleOk, deterministicPhaseOk, deterministicSubjectMatches, deterministicEvidenceValid, historyDispositionNoImpact}:
      match hasProvenanceItem:
        case False{}:
          False{}
        case True{}:
          match hasDeterministicOrigin:
            case True{}:
              deterministic_provenance_exempt(
                ProvObs{itemKind, True{}, loggedCallPresent, hasSourceCallId, keyIsOnboarding, True{}, deterministicRuleOk, deterministicPhaseOk, deterministicSubjectMatches, deterministicEvidenceValid, historyDispositionNoImpact}
              )
            case False{}:
              bool_and(hasSourceCallId, loggedCallPresent)

# ====================================================================
# CLAIM 1: Stage 1 deleted-uncarded short-circuit necessity & witness
# ====================================================================

law bool_and_cong_false:
  for +a: Bool
  for +b: Bool
  for e: {b == False{} : Bool}
  {bool_and(a, b) == False{} : Bool}

def bool_and_cong_false(a, b, e):
  match a:
    case True{}:
      e
    case False{}:
      {==}

def sc_tail_false(
  +isOv: Bool, +cp: CardPresence, +scAbs: Bool, +otherSide: Bool, +hasRef: Bool, +scUnr: Bool,
  +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool,
  +rmix: Bool, +sk: ScopeActionKind,
  e: {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}
) -> {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}:
  bool_and_cong_false(
    is_normal_scope(sk),
    sc_tail_13(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix),
    bool_and_cong_false(
      bool_not(isOv),
      sc_tail_12(cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix),
      bool_and_cong_false(
        is_card_absent(cp),
        sc_tail_11(scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix),
        bool_and_cong_false(
          scAbs,
          sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix),
          e
        )
      )
    )
  )

law short_circuit_requires_normal_scope:
  for +isOv: Bool
  for +cp: CardPresence
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, ScopeEdit{}}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, ScopeNoteOnly{}}) == False{} : Bool}

def short_circuit_requires_normal_scope(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix):
  ({==}, {==})

law short_circuit_forbids_overview:
  for +cp: CardPresence
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {should_short_circuit_deleted_uncarded(TargetObs{True{}, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}

def short_circuit_forbids_overview(cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  match sk:
    case ScopeNormal{}:
      {==}
    case ScopeEdit{}:
      {==}
    case ScopeNoteOnly{}:
      {==}

law short_circuit_requires_absent_card:
  for +isOv: Bool
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {should_short_circuit_deleted_uncarded(TargetObs{isOv, CardRegularFile{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, CardNonRegularOrError{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}

def short_circuit_requires_absent_card(isOv, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  match isOv sk:
    case False{} ScopeNormal{}:
      ({==}, {==})
    case False{} ScopeEdit{}:
      ({==}, {==})
    case False{} ScopeNoteOnly{}:
      ({==}, {==})
    case True{} ScopeNormal{}:
      ({==}, {==})
    case True{} ScopeEdit{}:
      ({==}, {==})
    case True{} ScopeNoteOnly{}:
      ({==}, {==})

law short_circuit_requires_absent_sidecar:
  for +isOv: Bool
  for +cp: CardPresence
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, False{}, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}

def short_circuit_requires_absent_sidecar(isOv, cp, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  match isOv cp sk:
    case False{} CardAbsent{} ScopeNormal{}:
      {==}
    case False{} CardRegularFile{} ScopeNormal{}:
      {==}
    case False{} CardNonRegularOrError{} ScopeNormal{}:
      {==}
    case True{} _ ScopeNormal{}:
      {==}
    case _ _ ScopeEdit{}:
      {==}
    case _ _ ScopeNoteOnly{}:
      {==}

law short_circuit_forbids_memory_or_worklist_guards:
  for +isOv: Bool
  for +cp: CardPresence
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, True{}, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, True{}, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, True{}, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, True{}, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, True{}, hasBound, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, False{}, allDel, allAbs, liveReg, rmix, sk}) == False{} : Bool}

def sc_t9_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_9(hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  bool_and_cong_false(bool_not(otherSide), sc_tail_9(hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix), e)

def sc_t8_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_8(scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t9_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(bool_not(hasRef), sc_tail_8(scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix), e))

def sc_t7_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_7(counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t8_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(bool_not(scUnr), sc_tail_7(counted, stale, hasBound, allDel, allAbs, liveReg, rmix), e))

def sc_t6_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_6(stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t7_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(bool_not(counted), sc_tail_6(stale, hasBound, allDel, allAbs, liveReg, rmix), e))

def sc_t5_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_5(hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t6_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(bool_not(stale), sc_tail_5(hasBound, allDel, allAbs, liveReg, rmix), e))

def sc_t4_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_4(allDel, allAbs, liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t5_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(hasBound, sc_tail_4(allDel, allAbs, liveReg, rmix), e))

def sc_t3_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_3(allAbs, liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t4_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(allDel, sc_tail_3(allAbs, liveReg, rmix), e))

def sc_t2_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_2(liveReg, rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t3_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(allAbs, sc_tail_2(liveReg, rmix), e))

def sc_t1_false(+otherSide: Bool, +hasRef: Bool, +scUnr: Bool, +counted: Bool, +stale: Bool, +hasBound: Bool, +allDel: Bool, +allAbs: Bool, +liveReg: Bool, +rmix: Bool, e: {sc_tail_1(rmix) == False{} : Bool}) -> {sc_tail_10(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix) == False{} : Bool}:
  sc_t2_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, bool_and_cong_false(bool_not(liveReg), sc_tail_1(rmix), e))

def short_circuit_forbids_memory_or_worklist_guards(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  (
    sc_tail_false(isOv, cp, scAbs, True{}, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk, {==}),
    (
      sc_tail_false(isOv, cp, scAbs, otherSide, True{}, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk, sc_t9_false(otherSide, True{}, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, {==})),
      (
        sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, True{}, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk, sc_t8_false(otherSide, hasRef, True{}, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, {==})),
        (
          sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, scUnr, True{}, stale, hasBound, allDel, allAbs, liveReg, rmix, sk, sc_t7_false(otherSide, hasRef, scUnr, True{}, stale, hasBound, allDel, allAbs, liveReg, rmix, {==})),
          (
            sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, True{}, hasBound, allDel, allAbs, liveReg, rmix, sk, sc_t6_false(otherSide, hasRef, scUnr, counted, True{}, hasBound, allDel, allAbs, liveReg, rmix, {==})),
            sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, False{}, allDel, allAbs, liveReg, rmix, sk, sc_t5_false(otherSide, hasRef, scUnr, counted, stale, False{}, allDel, allAbs, liveReg, rmix, {==}))
          )
        )
      )
    )
  )

law short_circuit_forbids_non_deleted_or_live_or_rename:
  for +isOv: Bool
  for +cp: CardPresence
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, False{}, allAbs, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, False{}, liveReg, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, True{}, rmix, sk}) == False{} : Bool}
  & {should_short_circuit_deleted_uncarded(TargetObs{isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, True{}, sk}) == False{} : Bool}

def short_circuit_forbids_non_deleted_or_live_or_rename(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  (
    sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, False{}, allAbs, liveReg, rmix, sk, sc_t4_false(otherSide, hasRef, scUnr, counted, stale, hasBound, False{}, allAbs, liveReg, rmix, {==})),
    (
      sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, False{}, liveReg, rmix, sk, sc_t3_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, False{}, liveReg, rmix, {==})),
      (
        sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, True{}, rmix, sk, sc_t2_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, True{}, rmix, {==})),
        sc_tail_false(isOv, cp, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, True{}, sk, sc_t1_false(otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, True{}, {==}))
      )
    )
  )

law short_circuit_exact_positive_witness:
  {should_short_circuit_deleted_uncarded(TargetObs{False{}, CardAbsent{}, True{}, False{}, False{}, False{}, False{}, False{}, True{}, True{}, True{}, False{}, False{}, ScopeNormal{}}) == True{} : Bool}

def short_circuit_exact_positive_witness():
  {==}

# ====================================================================
# CLAIM 2: allowed_actions safety & overview-delete preservation
# ====================================================================

law absent_or_nonregular_forbids_update_and_delete:
  for +isOv: Bool
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {action_allows_update(derive_allowed_actions(TargetObs{isOv, CardAbsent{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk})) == False{} : Bool}
  & {action_allows_delete(derive_allowed_actions(TargetObs{isOv, CardAbsent{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk})) == False{} : Bool}
  & {action_allows_update(derive_allowed_actions(TargetObs{isOv, CardNonRegularOrError{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk})) == False{} : Bool}
  & {action_allows_delete(derive_allowed_actions(TargetObs{isOv, CardNonRegularOrError{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk})) == False{} : Bool}

def absent_or_nonregular_forbids_update_and_delete(isOv, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  match isOv scAbs stale allDel liveReg sk:
    case True{} True{} False{} _ _ ScopeNormal{}:
      ({==}, ({==}, ({==}, {==})))
    case True{} True{} True{} _ _ ScopeNormal{}:
      ({==}, ({==}, ({==}, {==})))
    case True{} True{} False{} _ _ ScopeEdit{}:
      ({==}, ({==}, ({==}, {==})))
    case True{} True{} True{} _ _ ScopeEdit{}:
      ({==}, ({==}, ({==}, {==})))
    case True{} True{} _ _ _ ScopeNoteOnly{}:
      ({==}, ({==}, ({==}, {==})))
    case False{} True{} False{} False{} True{} ScopeNormal{}:
      ({==}, ({==}, ({==}, {==})))
    case False{} True{} True{} False{} True{} ScopeNormal{}:
      ({==}, ({==}, ({==}, {==})))
    case False{} True{} False{} False{} True{} ScopeEdit{}:
      ({==}, ({==}, ({==}, {==})))
    case False{} True{} True{} False{} True{} ScopeEdit{}:
      ({==}, ({==}, ({==}, {==})))
    case False{} True{} _ False{} True{} ScopeNoteOnly{}:
      ({==}, ({==}, ({==}, {==})))
    case False{} True{} _ True{} True{} _:
      ({==}, ({==}, ({==}, {==})))
    case False{} True{} _ _ False{} _:
      ({==}, ({==}, ({==}, {==})))
    case _ False{} _ _ _ _:
      ({==}, ({==}, ({==}, {==})))

law existing_card_forbids_create_and_normal_preserves_delete:
  for +isOv: Bool
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {action_allows_create(derive_allowed_actions(TargetObs{isOv, CardRegularFile{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk})) == False{} : Bool}
  & {action_allows_delete(derive_allowed_actions(TargetObs{isOv, CardRegularFile{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, ScopeNormal{}})) == True{} : Bool}

def existing_card_forbids_create_and_normal_preserves_delete(isOv, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  match stale sk:
    case False{} ScopeNormal{}:
      ({==}, {==})
    case True{} ScopeNormal{}:
      ({==}, {==})
    case False{} ScopeEdit{}:
      ({==}, {==})
    case True{} ScopeEdit{}:
      ({==}, {==})
    case False{} ScopeNoteOnly{}:
      ({==}, {==})
    case True{} ScopeNoteOnly{}:
      ({==}, {==})

law orphan_sidecar_allows_only_unchanged:
  for +isOv: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {derive_allowed_actions(TargetObs{isOv, CardAbsent{}, False{}, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk}) == ActionsUnchanged{} : ActionSet}

def orphan_sidecar_allows_only_unchanged(isOv, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  {==}

law deleted_or_missing_leaf_forbids_create:
  for +scAbs: Bool
  for +otherSide: Bool
  for +hasRef: Bool
  for +scUnr: Bool
  for +counted: Bool
  for +stale: Bool
  for +hasBound: Bool
  for +allDel: Bool
  for +allAbs: Bool
  for +liveReg: Bool
  for +rmix: Bool
  for +sk: ScopeActionKind
  {action_allows_create(derive_allowed_actions(TargetObs{False{}, CardAbsent{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, False{}, rmix, sk})) == False{} : Bool}
  & {action_allows_create(derive_allowed_actions(TargetObs{False{}, CardAbsent{}, scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, True{}, allAbs, liveReg, rmix, sk})) == False{} : Bool}

def deleted_or_missing_leaf_forbids_create(scAbs, otherSide, hasRef, scUnr, counted, stale, hasBound, allDel, allAbs, liveReg, rmix, sk):
  match scAbs liveReg:
    case True{} True{}:
      ({==}, {==})
    case True{} False{}:
      ({==}, {==})
    case False{} _:
      ({==}, {==})

# ====================================================================
# CLAIM 3: Provenance non-widening & zero-call strictness
# ====================================================================

law missing_provenance_rejected:
  for +k: ProvenanceItemKind
  for +logged: Bool
  for +hasCall: Bool
  for +isOnb: Bool
  for +hasDet: Bool
  for +ruleOk: Bool
  for +phaseOk: Bool
  for +subjOk: Bool
  for +evOk: Bool
  for +dispOk: Bool
  {provenance_item_admitted(ProvObs{k, False{}, logged, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk}) == False{} : Bool}

def missing_provenance_rejected(k, logged, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk):
  {==}

law non_history_never_deterministic_exempt:
  for +hasItem: Bool
  for +logged: Bool
  for +hasCall: Bool
  for +isOnb: Bool
  for +hasDet: Bool
  for +ruleOk: Bool
  for +phaseOk: Bool
  for +subjOk: Bool
  for +evOk: Bool
  for +dispOk: Bool
  {deterministic_provenance_exempt(ProvObs{KindEntry{}, hasItem, logged, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk}) == False{} : Bool}
  & {deterministic_provenance_exempt(ProvObs{KindRecord{}, hasItem, logged, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk}) == False{} : Bool}

def non_history_never_deterministic_exempt(hasItem, logged, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk):
  match hasItem:
    case True{}:
      ({==}, {==})
    case False{}:
      ({==}, {==})

law hybrid_deterministic_and_call_rejected:
  for +k: ProvenanceItemKind
  for +hasItem: Bool
  for +logged: Bool
  for +isOnb: Bool
  for +ruleOk: Bool
  for +phaseOk: Bool
  for +subjOk: Bool
  for +evOk: Bool
  for +dispOk: Bool
  {provenance_item_admitted(ProvObs{k, hasItem, logged, True{}, isOnb, True{}, ruleOk, phaseOk, subjOk, evOk, dispOk}) == False{} : Bool}

def hybrid_deterministic_and_call_rejected(k, hasItem, logged, isOnb, ruleOk, phaseOk, subjOk, evOk, dispOk):
  match k hasItem isOnb:
    case _ False{} _:
      {==}
    case KindEntry{} True{} _:
      {==}
    case KindRecord{} True{} _:
      {==}
    case KindHistory{} True{} False{}:
      {==}
    case KindHistory{} True{} True{}:
      {==}

law zero_logged_calls_admits_iff_exempt:
  for +k: ProvenanceItemKind
  for +hasItem: Bool
  for +hasCall: Bool
  for +isOnb: Bool
  for +hasDet: Bool
  for +ruleOk: Bool
  for +phaseOk: Bool
  for +subjOk: Bool
  for +evOk: Bool
  for +dispOk: Bool
  {provenance_item_admitted(ProvObs{k, hasItem, False{}, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk}) == deterministic_provenance_exempt(ProvObs{k, hasItem, False{}, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk}) : Bool}

def zero_logged_calls_admits_iff_exempt(k, hasItem, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk):
  match k hasItem hasCall isOnb hasDet:
    case _ False{} _ _ _:
      {==}
    case _ True{} _ _ True{}:
      {==}
    case KindEntry{} True{} False{} _ False{}:
      {==}
    case KindRecord{} True{} False{} _ False{}:
      {==}
    case KindHistory{} True{} False{} False{} False{}:
      {==}
    case KindHistory{} True{} False{} True{} False{}:
      {==}
    case KindEntry{} True{} True{} _ False{}:
      {==}
    case KindRecord{} True{} True{} _ False{}:
      {==}
    case KindHistory{} True{} True{} False{} False{}:
      {==}
    case KindHistory{} True{} True{} True{} False{}:
      {==}

law non_onboarding_or_non_no_impact_rejected_at_zero_calls:
  for +hasItem: Bool
  for +hasCall: Bool
  for +hasDet: Bool
  for +isOnb: Bool
  for +ruleOk: Bool
  for +phaseOk: Bool
  for +subjOk: Bool
  for +evOk: Bool
  for +dispOk: Bool
  {provenance_item_admitted(ProvObs{KindHistory{}, hasItem, False{}, hasCall, False{}, hasDet, ruleOk, phaseOk, subjOk, evOk, dispOk}) == False{} : Bool}
  & {provenance_item_admitted(ProvObs{KindHistory{}, hasItem, False{}, hasCall, isOnb, hasDet, ruleOk, phaseOk, subjOk, evOk, False{}}) == False{} : Bool}

def non_onboarding_or_non_no_impact_rejected_at_zero_calls(hasItem, hasCall, hasDet, isOnb, ruleOk, phaseOk, subjOk, evOk, dispOk):
  match hasItem hasCall hasDet isOnb ruleOk phaseOk subjOk evOk:
    case False{} _ _ _ _ _ _ _:
      ({==}, {==})
    case True{} True{} False{} _ _ _ _ _:
      ({==}, {==})
    case True{} False{} False{} _ _ _ _ _:
      ({==}, {==})
    case True{} True{} True{} True{} _ _ _ _:
      ({==}, {==})
    case True{} True{} True{} False{} _ _ _ _:
      ({==}, {==})
    case True{} False{} True{} False{} _ _ _ _:
      ({==}, {==})
    case True{} False{} True{} True{} False{} _ _ _:
      ({==}, {==})
    case True{} False{} True{} True{} True{} False{} _ _:
      ({==}, {==})
    case True{} False{} True{} True{} True{} True{} False{} _:
      ({==}, {==})
    case True{} False{} True{} True{} True{} True{} True{} False{}:
      ({==}, {==})
    case True{} False{} True{} True{} True{} True{} True{} True{}:
      ({==}, {==})
