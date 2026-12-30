import Base

# Formalization of FAM-1SEJYW pure policy core (GIT-R02@v1):
# - B2: Atomic-series reconciling -> vacant cancel release safety
# - B3: Adopted-merge validation soundness & validationRefusal clearing guard
# - B1: Incomplete-series lagging-leg classification accuracy
#
# Direct 1-to-1 model of:
# - mcp/src/agents_remember/worktrees/activation/sync_activation_policy.py
#     (ActivationState, CancelSyncResultState, SeriesCancelReleaseAction,
#      SyncSideKind, SyncPlanKind, AdoptedMergeAdmission, IncompleteSeriesLag,
#      SeriesCancelReleaseObservation, AdoptedMergeObservation,
#      IncompleteSeriesObservation, evaluate_series_cancel_release,
#      _evaluate_adopted_memory_merge, evaluate_adopted_merge_admission,
#      can_clear_validation_refusal, classify_incomplete_series_lag)

# ---- Core policy enums (sync_activation_policy.py) ----

type ActivationState is Data:
  Vacant{}
  Reconciling{}
  Active{}
  Unreadable{}

type CancelSyncResultState is Data:
  SyncCancelled{}
  SyncCancelledNoAuthority{}
  SyncResolutionNotActive{}
  SyncAlreadyCompleted{}
  Other{}

type SeriesCancelReleaseAction is Data:
  ReleaseToVacant{}
  KeepState{}

type SyncSideKind is Data:
  Code{}
  Memory{}

type SyncPlanKind is Data:
  AlreadyCurrent{}
  FastForward{}
  Merge{}
  Skip{}

type AdoptedMergeAdmission is Data:
  AdmitCompleted{}
  RefuseParentMismatch{}
  RefuseMemoryTrackedLedger{}
  RefuseMemoryConflictMarkers{}
  RefuseMemoryValidation{}
  RefuseCodeCommitCheck{}

type IncompleteSeriesLag is Data:
  LagNone{}
  LagCodeOnly{}
  LagMemoryOnly{}
  LagBoth{}

# ---- Observation records (sync_activation_policy.py) ----

type SeriesCancelReleaseObs is Data:
  CancelObs{
    activationState: ActivationState,
    exactSelectedOwner: Bool,
    syncResultState: CancelSyncResultState,
    hasActiveTransaction: Bool,
    hasActivePins: Bool,
    hasOrphanedWork: Bool,
    hasUnresolvedConflict: Bool
  }

type AdoptedMergeObs is Data:
  AdoptedObs{
    side: SyncSideKind,
    plan: SyncPlanKind,
    parentsMatchAdmitted: Bool,
    memoryValidatorPassed: Bool,
    memoryHasTrackedLedger: Bool,
    memoryHasConflictMarkers: Bool,
    codeCommitCheckVerified: Bool,
    hooksRunnable: Bool
  }

type IncompleteSeriesObs is Data:
  IncompleteObs{
    codeBaseLags: Bool,
    externalMemory: Bool,
    memoryBaseLags: Bool
  }

# ---- Exact sync_activation_policy.py pure decision functions ----

def is_releasable_cancel_state(s: CancelSyncResultState) -> Bool:
  match s:
    case SyncCancelled{}:
      True{}
    case SyncCancelledNoAuthority{}:
      True{}
    case SyncResolutionNotActive{}:
      True{}
    case SyncAlreadyCompleted{}:
      True{}
    case Other{}:
      False{}

def eval_series_cancel_fields(
  activationState: ActivationState,
  exactSelectedOwner: Bool,
  syncResultState: CancelSyncResultState,
  hasActiveTransaction: Bool,
  hasActivePins: Bool,
  hasOrphanedWork: Bool,
  hasUnresolvedConflict: Bool
) -> SeriesCancelReleaseAction:
  match activationState:
    case Reconciling{}:
      match exactSelectedOwner:
        case False{}:
          KeepState{}
        case True{}:
          match syncResultState:
            case Other{}:
              KeepState{}
            case _:
              match hasActiveTransaction hasActivePins hasOrphanedWork hasUnresolvedConflict:
                case False{} False{} False{} False{}:
                  ReleaseToVacant{}
                case _ _ _ _:
                  KeepState{}
    case _:
      KeepState{}

def evaluate_series_cancel_release(obs: SeriesCancelReleaseObs) -> SeriesCancelReleaseAction:
  match obs:
    case CancelObs{activationState, exactSelectedOwner, syncResultState, hasActiveTransaction, hasActivePins, hasOrphanedWork, hasUnresolvedConflict}:
      eval_series_cancel_fields(
        activationState,
        exactSelectedOwner,
        syncResultState,
        hasActiveTransaction,
        hasActivePins,
        hasOrphanedWork,
        hasUnresolvedConflict
      )

def evaluate_adopted_memory_merge(
  memoryHasTrackedLedger: Bool,
  memoryHasConflictMarkers: Bool,
  memoryValidatorPassed: Bool
) -> AdoptedMergeAdmission:
  match memoryHasTrackedLedger:
    case True{}:
      RefuseMemoryTrackedLedger{}
    case False{}:
      match memoryHasConflictMarkers:
        case True{}:
          RefuseMemoryConflictMarkers{}
        case False{}:
          match memoryValidatorPassed:
            case False{}:
              RefuseMemoryValidation{}
            case True{}:
              AdmitCompleted{}

def eval_adopted_merge_fields(
  parentsMatchAdmitted: Bool,
  side: SyncSideKind,
  plan: SyncPlanKind,
  memoryHasTrackedLedger: Bool,
  memoryHasConflictMarkers: Bool,
  memoryValidatorPassed: Bool,
  hooksRunnable: Bool,
  codeCommitCheckVerified: Bool
) -> AdoptedMergeAdmission:
  match parentsMatchAdmitted:
    case False{}:
      RefuseParentMismatch{}
    case True{}:
      match side plan:
        case Memory{} Merge{}:
          evaluate_adopted_memory_merge(
            memoryHasTrackedLedger,
            memoryHasConflictMarkers,
            memoryValidatorPassed
          )
        case Memory{} FastForward{}:
          match memoryValidatorPassed:
            case False{}:
              RefuseMemoryValidation{}
            case True{}:
              AdmitCompleted{}
        case Code{} Merge{}:
          match hooksRunnable codeCommitCheckVerified:
            case True{} False{}:
              RefuseCodeCommitCheck{}
            case _ _:
              AdmitCompleted{}
        case _ _:
          AdmitCompleted{}

def evaluate_adopted_merge_admission(obs: AdoptedMergeObs) -> AdoptedMergeAdmission:
  match obs:
    case AdoptedObs{side, plan, parentsMatchAdmitted, memoryValidatorPassed, memoryHasTrackedLedger, memoryHasConflictMarkers, codeCommitCheckVerified, hooksRunnable}:
      eval_adopted_merge_fields(
        parentsMatchAdmitted,
        side,
        plan,
        memoryHasTrackedLedger,
        memoryHasConflictMarkers,
        memoryValidatorPassed,
        hooksRunnable,
        codeCommitCheckVerified
      )

def is_admit_completed(a: AdoptedMergeAdmission) -> Bool:
  match a:
    case AdmitCompleted{}:
      True{}
    case _:
      False{}

def can_clear_validation_refusal(obs: AdoptedMergeObs) -> Bool:
  match obs:
    case AdoptedObs{side, plan, parentsMatchAdmitted, memoryValidatorPassed, memoryHasTrackedLedger, memoryHasConflictMarkers, codeCommitCheckVerified, hooksRunnable}:
      match side:
        case Code{}:
          False{}
        case Memory{}:
          is_admit_completed(
            eval_adopted_merge_fields(
              parentsMatchAdmitted,
              Memory{},
              plan,
              memoryHasTrackedLedger,
              memoryHasConflictMarkers,
              memoryValidatorPassed,
              hooksRunnable,
              codeCommitCheckVerified
            )
          )

def classify_incomplete_series_lag_fields(
  codeBaseLags: Bool,
  externalMemory: Bool,
  memoryBaseLags: Bool
) -> IncompleteSeriesLag:
  match codeBaseLags externalMemory memoryBaseLags:
    case True{} True{} True{}:
      LagBoth{}
    case True{} _ _:
      LagCodeOnly{}
    case False{} True{} True{}:
      LagMemoryOnly{}
    case False{} _ _:
      LagNone{}

def classify_incomplete_series_lag(obs: IncompleteSeriesObs) -> IncompleteSeriesLag:
  match obs:
    case IncompleteObs{codeBaseLags, externalMemory, memoryBaseLags}:
      classify_incomplete_series_lag_fields(codeBaseLags, externalMemory, memoryBaseLags)

# ---- Constructor disjointness helpers ----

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

law false_ne_true:
  for e: {False{} == True{} : Bool}
  Empty

def false_ne_true(e):
  true_ne_false(Equal.sym(Bool, False{}, True{}, e))

def is_release_type(a: SeriesCancelReleaseAction) -> Type:
  match a:
    case ReleaseToVacant{}:
      Unit
    case KeepState{}:
      Empty

law release_ne_keep:
  for e: {ReleaseToVacant{} == KeepState{} : SeriesCancelReleaseAction}
  Empty

def release_ne_keep(e):
  %e : is_release_type(_)
  Unit{}

law keep_ne_release:
  for e: {KeepState{} == ReleaseToVacant{} : SeriesCancelReleaseAction}
  Empty

def keep_ne_release(e):
  release_ne_keep(Equal.sym(SeriesCancelReleaseAction, KeepState{}, ReleaseToVacant{}, e))

def is_admit_completed_type(a: AdoptedMergeAdmission) -> Type:
  match a:
    case AdmitCompleted{}:
      Unit
    case _:
      Empty

law admit_ne_parent_mismatch:
  for e: {AdmitCompleted{} == RefuseParentMismatch{} : AdoptedMergeAdmission}
  Empty

def admit_ne_parent_mismatch(e):
  %e : is_admit_completed_type(_)
  Unit{}

law admit_ne_tracked_ledger:
  for e: {AdmitCompleted{} == RefuseMemoryTrackedLedger{} : AdoptedMergeAdmission}
  Empty

def admit_ne_tracked_ledger(e):
  %e : is_admit_completed_type(_)
  Unit{}

law admit_ne_conflict_markers:
  for e: {AdmitCompleted{} == RefuseMemoryConflictMarkers{} : AdoptedMergeAdmission}
  Empty

def admit_ne_conflict_markers(e):
  %e : is_admit_completed_type(_)
  Unit{}

law admit_ne_memory_validation:
  for e: {AdmitCompleted{} == RefuseMemoryValidation{} : AdoptedMergeAdmission}
  Empty

def admit_ne_memory_validation(e):
  %e : is_admit_completed_type(_)
  Unit{}

law admit_ne_code_commit_check:
  for e: {AdmitCompleted{} == RefuseCodeCommitCheck{} : AdoptedMergeAdmission}
  Empty

def admit_ne_code_commit_check(e):
  %e : is_admit_completed_type(_)
  Unit{}

def is_lag_both_type(l: IncompleteSeriesLag) -> Type:
  match l:
    case LagBoth{}:
      Unit
    case _:
      Empty

def is_lag_code_only_type(l: IncompleteSeriesLag) -> Type:
  match l:
    case LagCodeOnly{}:
      Unit
    case _:
      Empty

def is_lag_memory_only_type(l: IncompleteSeriesLag) -> Type:
  match l:
    case LagMemoryOnly{}:
      Unit
    case _:
      Empty

law lag_both_ne_memory_only:
  for e: {LagBoth{} == LagMemoryOnly{} : IncompleteSeriesLag}
  Empty

def lag_both_ne_memory_only(e):
  %e : is_lag_both_type(_)
  Unit{}

law lag_both_ne_code_only:
  for e: {LagBoth{} == LagCodeOnly{} : IncompleteSeriesLag}
  Empty

def lag_both_ne_code_only(e):
  %e : is_lag_both_type(_)
  Unit{}

law lag_code_only_ne_memory_only:
  for e: {LagCodeOnly{} == LagMemoryOnly{} : IncompleteSeriesLag}
  Empty

def lag_code_only_ne_memory_only(e):
  %e : is_lag_code_only_type(_)
  Unit{}

law lag_both_ne_none:
  for e: {LagBoth{} == LagNone{} : IncompleteSeriesLag}
  Empty

def lag_both_ne_none(e):
  %e : is_lag_both_type(_)
  Unit{}

law lag_code_only_ne_none:
  for e: {LagCodeOnly{} == LagNone{} : IncompleteSeriesLag}
  Empty

def lag_code_only_ne_none(e):
  %e : is_lag_code_only_type(_)
  Unit{}

law lag_memory_only_ne_none:
  for e: {LagMemoryOnly{} == LagNone{} : IncompleteSeriesLag}
  Empty

def lag_memory_only_ne_none(e):
  %e : is_lag_memory_only_type(_)
  Unit{}

# ====================================================================
# CLAIM 1 (FAM-1SEJYW): Safe reconciling -> vacant cancel release (B2)
# ====================================================================

law non_reconciling_keeps_state:
  for +owner: Bool
  for +res: CancelSyncResultState
  for +tx: Bool
  for +pins: Bool
  for +orphan: Bool
  for +conflict: Bool
  {evaluate_series_cancel_release(CancelObs{Vacant{}, owner, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Active{}, owner, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Unreadable{}, owner, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}

def non_reconciling_keeps_state(owner, res, tx, pins, orphan, conflict):
  ({==}, ({==}, {==}))

law wrong_owner_keeps_state:
  for +act: ActivationState
  for +res: CancelSyncResultState
  for +tx: Bool
  for +pins: Bool
  for +orphan: Bool
  for +conflict: Bool
  {evaluate_series_cancel_release(CancelObs{act, False{}, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}

def wrong_owner_keeps_state(act, res, tx, pins, orphan, conflict):
  match act:
    case Reconciling{}:
      {==}
    case Vacant{}:
      {==}
    case Active{}:
      {==}
    case Unreadable{}:
      {==}

law other_sync_result_keeps_state:
  for +act: ActivationState
  for +owner: Bool
  for +tx: Bool
  for +pins: Bool
  for +orphan: Bool
  for +conflict: Bool
  {evaluate_series_cancel_release(CancelObs{act, owner, Other{}, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}

def other_sync_result_keeps_state(act, owner, tx, pins, orphan, conflict):
  match act owner:
    case Reconciling{} True{}:
      {==}
    case Reconciling{} False{}:
      {==}
    case Vacant{} _:
      {==}
    case Active{} _:
      {==}
    case Unreadable{} _:
      {==}

law active_transaction_keeps_state:
  for +act: ActivationState
  for +owner: Bool
  for +res: CancelSyncResultState
  for +pins: Bool
  for +orphan: Bool
  for +conflict: Bool
  {evaluate_series_cancel_release(CancelObs{act, owner, res, True{}, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}

def active_transaction_keeps_state(act, owner, res, pins, orphan, conflict):
  match act owner res:
    case Reconciling{} True{} SyncCancelled{}:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{}:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{}:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{}:
      {==}
    case Reconciling{} True{} Other{}:
      {==}
    case Reconciling{} False{} _:
      {==}
    case Vacant{} _ _:
      {==}
    case Active{} _ _:
      {==}
    case Unreadable{} _ _:
      {==}

law active_pins_keeps_state:
  for +act: ActivationState
  for +owner: Bool
  for +res: CancelSyncResultState
  for +tx: Bool
  for +orphan: Bool
  for +conflict: Bool
  {evaluate_series_cancel_release(CancelObs{act, owner, res, tx, True{}, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}

def active_pins_keeps_state(act, owner, res, tx, orphan, conflict):
  match act owner res tx:
    case Reconciling{} True{} SyncCancelled{} True{}:
      {==}
    case Reconciling{} True{} SyncCancelled{} False{}:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} True{}:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{}:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} True{}:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} False{}:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} True{}:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} False{}:
      {==}
    case Reconciling{} True{} Other{} _:
      {==}
    case Reconciling{} False{} _ _:
      {==}
    case Vacant{} _ _ _:
      {==}
    case Active{} _ _ _:
      {==}
    case Unreadable{} _ _ _:
      {==}

law orphaned_work_keeps_state:
  for +act: ActivationState
  for +owner: Bool
  for +res: CancelSyncResultState
  for +tx: Bool
  for +pins: Bool
  for +conflict: Bool
  {evaluate_series_cancel_release(CancelObs{act, owner, res, tx, pins, True{}, conflict}) == KeepState{} : SeriesCancelReleaseAction}

def orphaned_work_keeps_state(act, owner, res, tx, pins, conflict):
  match act owner res tx pins:
    case Reconciling{} True{} SyncCancelled{} True{} _:
      {==}
    case Reconciling{} True{} SyncCancelled{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncCancelled{} False{} False{}:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} True{} _:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} False{}:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} True{} _:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} False{} False{}:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} True{} _:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} False{}:
      {==}
    case Reconciling{} True{} Other{} _ _:
      {==}
    case Reconciling{} False{} _ _ _:
      {==}
    case Vacant{} _ _ _ _:
      {==}
    case Active{} _ _ _ _:
      {==}
    case Unreadable{} _ _ _ _:
      {==}

law unresolved_conflict_keeps_state:
  for +act: ActivationState
  for +owner: Bool
  for +res: CancelSyncResultState
  for +tx: Bool
  for +pins: Bool
  for +orphan: Bool
  {evaluate_series_cancel_release(CancelObs{act, owner, res, tx, pins, orphan, True{}}) == KeepState{} : SeriesCancelReleaseAction}

def unresolved_conflict_keeps_state(act, owner, res, tx, pins, orphan):
  match act owner res tx pins orphan:
    case Reconciling{} True{} SyncCancelled{} False{} False{} False{}:
      {==}
    case Reconciling{} True{} SyncCancelled{} False{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncCancelled{} False{} True{} _:
      {==}
    case Reconciling{} True{} SyncCancelled{} True{} _ _:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} False{} False{}:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} True{} _:
      {==}
    case Reconciling{} True{} SyncCancelledNoAuthority{} True{} _ _:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} False{} False{} False{}:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} False{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} False{} True{} _:
      {==}
    case Reconciling{} True{} SyncResolutionNotActive{} True{} _ _:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} False{} False{}:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} False{} True{}:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} True{} _:
      {==}
    case Reconciling{} True{} SyncAlreadyCompleted{} True{} _ _:
      {==}
    case Reconciling{} True{} Other{} _ _ _:
      {==}
    case Reconciling{} False{} _ _ _ _:
      {==}
    case Vacant{} _ _ _ _ _:
      {==}
    case Active{} _ _ _ _ _:
      {==}
    case Unreadable{} _ _ _ _ _:
      {==}

law exact_admitted_cancel_releases:
  {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncCancelled{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncCancelledNoAuthority{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncResolutionNotActive{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncAlreadyCompleted{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}

def exact_admitted_cancel_releases():
  ({==}, ({==}, ({==}, {==})))

def release_guards_type(
  act: ActivationState,
  owner: Bool,
  res: CancelSyncResultState,
  tx: Bool,
  pins: Bool,
  orphan: Bool,
  conflict: Bool
) -> Type:
  {act == Reconciling{} : ActivationState}
  & {owner == True{} : Bool}
  & {is_releasable_cancel_state(res) == True{} : Bool}
  & {tx == False{} : Bool}
  & {pins == False{} : Bool}
  & {orphan == False{} : Bool}
  & {conflict == False{} : Bool}

law release_implies_all_guards_satisfied:
  for +act: ActivationState
  for +owner: Bool
  for +res: CancelSyncResultState
  for +tx: Bool
  for +pins: Bool
  for +orphan: Bool
  for +conflict: Bool
  for hrel: {evaluate_series_cancel_release(CancelObs{act, owner, res, tx, pins, orphan, conflict}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  release_guards_type(act, owner, res, tx, pins, orphan, conflict)

def release_implies_all_guards_satisfied(act, owner, res, tx, pins, orphan, conflict, hrel):
  match act owner res tx pins orphan conflict:
    case Reconciling{} True{} SyncCancelled{} False{} False{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} False{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Reconciling{} True{} SyncResolutionNotActive{} False{} False{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} False{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Reconciling{} True{} SyncCancelled{} False{} False{} False{} True{}:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelled{}, False{}, False{}, False{}, True{}), keep_ne_release(hrel))
    case Reconciling{} True{} SyncCancelled{} False{} False{} True{} c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelled{}, False{}, False{}, True{}, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncCancelled{} False{} True{} o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelled{}, False{}, True{}, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncCancelled{} True{} p o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelled{}, True{}, p, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} False{} False{} True{}:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelledNoAuthority{}, False{}, False{}, False{}, True{}), keep_ne_release(hrel))
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} False{} True{} c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelledNoAuthority{}, False{}, False{}, True{}, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncCancelledNoAuthority{} False{} True{} o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelledNoAuthority{}, False{}, True{}, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncCancelledNoAuthority{} True{} p o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncCancelledNoAuthority{}, True{}, p, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncResolutionNotActive{} False{} False{} False{} True{}:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncResolutionNotActive{}, False{}, False{}, False{}, True{}), keep_ne_release(hrel))
    case Reconciling{} True{} SyncResolutionNotActive{} False{} False{} True{} c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncResolutionNotActive{}, False{}, False{}, True{}, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncResolutionNotActive{} False{} True{} o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncResolutionNotActive{}, False{}, True{}, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncResolutionNotActive{} True{} p o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncResolutionNotActive{}, True{}, p, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} False{} False{} True{}:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncAlreadyCompleted{}, False{}, False{}, False{}, True{}), keep_ne_release(hrel))
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} False{} True{} c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncAlreadyCompleted{}, False{}, False{}, True{}, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncAlreadyCompleted{} False{} True{} o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncAlreadyCompleted{}, False{}, True{}, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} SyncAlreadyCompleted{} True{} p o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, SyncAlreadyCompleted{}, True{}, p, o, c), keep_ne_release(hrel))
    case Reconciling{} True{} Other{} t p o c:
      Empty.absurd(release_guards_type(Reconciling{}, True{}, Other{}, t, p, o, c), keep_ne_release(hrel))
    case Reconciling{} False{} r t p o c:
      Empty.absurd(release_guards_type(Reconciling{}, False{}, r, t, p, o, c), keep_ne_release(hrel))
    case Vacant{} ow r t p o c:
      Empty.absurd(release_guards_type(Vacant{}, ow, r, t, p, o, c), keep_ne_release(hrel))
    case Active{} ow r t p o c:
      Empty.absurd(release_guards_type(Active{}, ow, r, t, p, o, c), keep_ne_release(hrel))
    case Unreadable{} ow r t p o c:
      Empty.absurd(release_guards_type(Unreadable{}, ow, r, t, p, o, c), keep_ne_release(hrel))

# Claim 1 top-level theorem
law fam_1sejyw_series_cancel_release_soundness:
  for +act: ActivationState
  for +owner: Bool
  for +res: CancelSyncResultState
  for +tx: Bool
  for +pins: Bool
  for +orphan: Bool
  for +conflict: Bool
  ({ReleaseToVacant{} == KeepState{} : SeriesCancelReleaseAction} -> Empty)
  & {evaluate_series_cancel_release(CancelObs{Vacant{}, owner, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Active{}, owner, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Unreadable{}, owner, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{act, False{}, res, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{act, owner, Other{}, tx, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{act, owner, res, True{}, pins, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{act, owner, res, tx, True{}, orphan, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{act, owner, res, tx, pins, True{}, conflict}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{act, owner, res, tx, pins, orphan, True{}}) == KeepState{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncCancelled{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncCancelledNoAuthority{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncResolutionNotActive{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  & {evaluate_series_cancel_release(CancelObs{Reconciling{}, True{}, SyncAlreadyCompleted{}, False{}, False{}, False{}, False{}}) == ReleaseToVacant{} : SeriesCancelReleaseAction}
  & ({evaluate_series_cancel_release(CancelObs{act, owner, res, tx, pins, orphan, conflict}) == ReleaseToVacant{} : SeriesCancelReleaseAction} ->
      ({act == Reconciling{} : ActivationState}
      & {owner == True{} : Bool}
      & {is_releasable_cancel_state(res) == True{} : Bool}
      & {tx == False{} : Bool}
      & {pins == False{} : Bool}
      & {orphan == False{} : Bool}
      & {conflict == False{} : Bool}))

def fam_1sejyw_series_cancel_release_soundness(act, owner, res, tx, pins, orphan, conflict):
  (
    release_ne_keep,
    (
      {==},
      (
        {==},
        (
          {==},
          (
            wrong_owner_keeps_state(act, res, tx, pins, orphan, conflict),
            (
              other_sync_result_keeps_state(act, owner, tx, pins, orphan, conflict),
              (
                active_transaction_keeps_state(act, owner, res, pins, orphan, conflict),
                (
                  active_pins_keeps_state(act, owner, res, tx, orphan, conflict),
                  (
                    orphaned_work_keeps_state(act, owner, res, tx, pins, conflict),
                    (
                      unresolved_conflict_keeps_state(act, owner, res, tx, pins, orphan),
                      (
                        {==},
                        (
                          {==},
                          (
                            {==},
                            (
                              {==},
                              hrel => release_implies_all_guards_satisfied(act, owner, res, tx, pins, orphan, conflict, hrel)
                            )
                          )
                        )
                      )
                    )
                  )
                )
              )
            )
          )
        )
      )
    )
  )

# ====================================================================
# CLAIM 2 (FAM-1SEJYW): Adopted-merge validation & refusal guard (B3)
# ====================================================================

law parent_mismatch_always_refuses:
  for +side: SyncSideKind
  for +plan: SyncPlanKind
  for +memValid: Bool
  for +tracked: Bool
  for +markers: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  {evaluate_adopted_merge_admission(AdoptedObs{side, plan, False{}, memValid, tracked, markers, codeCheck, hooks}) == RefuseParentMismatch{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{side, plan, False{}, memValid, tracked, markers, codeCheck, hooks}) == False{} : Bool}

def parent_mismatch_always_refuses(side, plan, memValid, tracked, markers, codeCheck, hooks):
  match side:
    case Code{}:
      ({==}, {==})
    case Memory{}:
      ({==}, {==})

law memory_merge_tracked_ledger_refuses:
  for +memValid: Bool
  for +markers: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, memValid, True{}, markers, codeCheck, hooks}) == RefuseMemoryTrackedLedger{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{Memory{}, Merge{}, True{}, memValid, True{}, markers, codeCheck, hooks}) == False{} : Bool}

def memory_merge_tracked_ledger_refuses(memValid, markers, codeCheck, hooks):
  ({==}, {==})

law memory_merge_conflict_markers_refuses:
  for +memValid: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, memValid, False{}, True{}, codeCheck, hooks}) == RefuseMemoryConflictMarkers{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{Memory{}, Merge{}, True{}, memValid, False{}, True{}, codeCheck, hooks}) == False{} : Bool}

def memory_merge_conflict_markers_refuses(memValid, codeCheck, hooks):
  ({==}, {==})

law memory_merge_validator_failed_refuses:
  for +codeCheck: Bool
  for +hooks: Bool
  {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, False{}, False{}, False{}, codeCheck, hooks}) == RefuseMemoryValidation{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{Memory{}, Merge{}, True{}, False{}, False{}, False{}, codeCheck, hooks}) == False{} : Bool}

def memory_merge_validator_failed_refuses(codeCheck, hooks):
  ({==}, {==})

law memory_merge_valid_admits_and_clears:
  for +codeCheck: Bool
  for +hooks: Bool
  {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, True{}, False{}, False{}, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{Memory{}, Merge{}, True{}, True{}, False{}, False{}, codeCheck, hooks}) == True{} : Bool}

def memory_merge_valid_admits_and_clears(codeCheck, hooks):
  ({==}, {==})

def memory_merge_guards_type(
  parents: Bool,
  memValid: Bool,
  tracked: Bool,
  markers: Bool
) -> Type:
  {parents == True{} : Bool}
  & {memValid == True{} : Bool}
  & {tracked == False{} : Bool}
  & {markers == False{} : Bool}

law memory_merge_admit_requires_all_guards:
  for +parents: Bool
  for +tracked: Bool
  for +markers: Bool
  for +memValid: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  for hadmit: {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, parents, memValid, tracked, markers, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}
  memory_merge_guards_type(parents, memValid, tracked, markers)

def memory_merge_admit_requires_all_guards(parents, tracked, markers, memValid, codeCheck, hooks, hadmit):
  match parents tracked markers memValid:
    case True{} False{} False{} True{}:
      ({==}, ({==}, ({==}, {==})))
    case True{} False{} False{} False{}:
      Empty.absurd(memory_merge_guards_type(True{}, False{}, False{}, False{}), admit_ne_memory_validation(Equal.sym(AdoptedMergeAdmission, RefuseMemoryValidation{}, AdmitCompleted{}, hadmit)))
    case True{} False{} True{} mv:
      Empty.absurd(memory_merge_guards_type(True{}, mv, False{}, True{}), admit_ne_conflict_markers(Equal.sym(AdoptedMergeAdmission, RefuseMemoryConflictMarkers{}, AdmitCompleted{}, hadmit)))
    case True{} True{} mk mv:
      Empty.absurd(memory_merge_guards_type(True{}, mv, True{}, mk), admit_ne_tracked_ledger(Equal.sym(AdoptedMergeAdmission, RefuseMemoryTrackedLedger{}, AdmitCompleted{}, hadmit)))
    case False{} tr mk mv:
      Empty.absurd(memory_merge_guards_type(False{}, mv, tr, mk), admit_ne_parent_mismatch(Equal.sym(AdoptedMergeAdmission, RefuseParentMismatch{}, AdmitCompleted{}, hadmit)))

law memory_ff_validator_exact:
  for +tracked: Bool
  for +markers: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, FastForward{}, True{}, False{}, tracked, markers, codeCheck, hooks}) == RefuseMemoryValidation{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{Memory{}, FastForward{}, True{}, False{}, tracked, markers, codeCheck, hooks}) == False{} : Bool}
  & {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, FastForward{}, True{}, True{}, tracked, markers, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{Memory{}, FastForward{}, True{}, True{}, tracked, markers, codeCheck, hooks}) == True{} : Bool}

def memory_ff_validator_exact(tracked, markers, codeCheck, hooks):
  ({==}, ({==}, ({==}, {==})))

law code_merge_commit_check_soundness:
  for +memValid: Bool
  for +tracked: Bool
  for +markers: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  {evaluate_adopted_merge_admission(AdoptedObs{Code{}, Merge{}, True{}, memValid, tracked, markers, False{}, True{}}) == RefuseCodeCommitCheck{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Code{}, Merge{}, True{}, memValid, tracked, markers, codeCheck, False{}}) == AdmitCompleted{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Code{}, Merge{}, True{}, memValid, tracked, markers, True{}, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}

def code_merge_commit_check_soundness(memValid, tracked, markers, codeCheck, hooks):
  match hooks:
    case True{}:
      ({==}, ({==}, {==}))
    case False{}:
      ({==}, ({==}, {==}))

law code_side_never_clears_validation_refusal:
  for +plan: SyncPlanKind
  for +parents: Bool
  for +memValid: Bool
  for +tracked: Bool
  for +markers: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  {can_clear_validation_refusal(AdoptedObs{Code{}, plan, parents, memValid, tracked, markers, codeCheck, hooks}) == False{} : Bool}

def code_side_never_clears_validation_refusal(plan, parents, memValid, tracked, markers, codeCheck, hooks):
  {==}

def clear_refusal_guards_type(
  side: SyncSideKind,
  plan: SyncPlanKind,
  parents: Bool,
  memValid: Bool,
  tracked: Bool,
  markers: Bool,
  codeCheck: Bool,
  hooks: Bool
) -> Type:
  {side == Memory{} : SyncSideKind}
  & {evaluate_adopted_merge_admission(AdoptedObs{side, plan, parents, memValid, tracked, markers, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}

law clear_validation_refusal_implies_memory_and_admit:
  for +side: SyncSideKind
  for +parents: Bool
  for +plan: SyncPlanKind
  for +tracked: Bool
  for +markers: Bool
  for +memValid: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  for hclr: {can_clear_validation_refusal(AdoptedObs{side, plan, parents, memValid, tracked, markers, codeCheck, hooks}) == True{} : Bool}
  clear_refusal_guards_type(side, plan, parents, memValid, tracked, markers, codeCheck, hooks)

def clear_validation_refusal_implies_memory_and_admit(side, parents, plan, tracked, markers, memValid, codeCheck, hooks, hclr):
  match side parents plan tracked markers memValid:
    case Code{} pa pl tr mk mv:
      Empty.absurd(clear_refusal_guards_type(Code{}, pl, pa, mv, tr, mk, codeCheck, hooks), false_ne_true(hclr))
    case Memory{} False{} pl tr mk mv:
      Empty.absurd(clear_refusal_guards_type(Memory{}, pl, False{}, mv, tr, mk, codeCheck, hooks), false_ne_true(hclr))
    case Memory{} True{} Merge{} True{} mk mv:
      Empty.absurd(clear_refusal_guards_type(Memory{}, Merge{}, True{}, mv, True{}, mk, codeCheck, hooks), false_ne_true(hclr))
    case Memory{} True{} Merge{} False{} True{} mv:
      Empty.absurd(clear_refusal_guards_type(Memory{}, Merge{}, True{}, mv, False{}, True{}, codeCheck, hooks), false_ne_true(hclr))
    case Memory{} True{} Merge{} False{} False{} False{}:
      Empty.absurd(clear_refusal_guards_type(Memory{}, Merge{}, True{}, False{}, False{}, False{}, codeCheck, hooks), false_ne_true(hclr))
    case Memory{} True{} Merge{} False{} False{} True{}:
      ({==}, {==})
    case Memory{} True{} FastForward{} tr mk False{}:
      Empty.absurd(clear_refusal_guards_type(Memory{}, FastForward{}, True{}, False{}, tr, mk, codeCheck, hooks), false_ne_true(hclr))
    case Memory{} True{} FastForward{} tr mk True{}:
      ({==}, {==})
    case Memory{} True{} AlreadyCurrent{} tr mk mv:
      ({==}, {==})
    case Memory{} True{} Skip{} tr mk mv:
      ({==}, {==})

# Claim 2 top-level theorem
law fam_1sejyw_adopted_merge_validation_soundness:
  for +side: SyncSideKind
  for +plan: SyncPlanKind
  for +parents: Bool
  for +memValid: Bool
  for +tracked: Bool
  for +markers: Bool
  for +codeCheck: Bool
  for +hooks: Bool
  ({AdmitCompleted{} == RefuseParentMismatch{} : AdoptedMergeAdmission} -> Empty)
  & ({AdmitCompleted{} == RefuseMemoryTrackedLedger{} : AdoptedMergeAdmission} -> Empty)
  & ({AdmitCompleted{} == RefuseMemoryConflictMarkers{} : AdoptedMergeAdmission} -> Empty)
  & ({AdmitCompleted{} == RefuseMemoryValidation{} : AdoptedMergeAdmission} -> Empty)
  & ({AdmitCompleted{} == RefuseCodeCommitCheck{} : AdoptedMergeAdmission} -> Empty)
  & {evaluate_adopted_merge_admission(AdoptedObs{side, plan, False{}, memValid, tracked, markers, codeCheck, hooks}) == RefuseParentMismatch{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, memValid, True{}, markers, codeCheck, hooks}) == RefuseMemoryTrackedLedger{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, memValid, False{}, True{}, codeCheck, hooks}) == RefuseMemoryConflictMarkers{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, False{}, False{}, False{}, codeCheck, hooks}) == RefuseMemoryValidation{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, True{}, True{}, False{}, False{}, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, FastForward{}, True{}, False{}, tracked, markers, codeCheck, hooks}) == RefuseMemoryValidation{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Memory{}, FastForward{}, True{}, True{}, tracked, markers, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Code{}, Merge{}, True{}, memValid, tracked, markers, False{}, True{}}) == RefuseCodeCommitCheck{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Code{}, Merge{}, True{}, memValid, tracked, markers, codeCheck, False{}}) == AdmitCompleted{} : AdoptedMergeAdmission}
  & {evaluate_adopted_merge_admission(AdoptedObs{Code{}, Merge{}, True{}, memValid, tracked, markers, True{}, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}
  & {can_clear_validation_refusal(AdoptedObs{Code{}, plan, parents, memValid, tracked, markers, codeCheck, hooks}) == False{} : Bool}
  & ({evaluate_adopted_merge_admission(AdoptedObs{Memory{}, Merge{}, parents, memValid, tracked, markers, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission} ->
      ({parents == True{} : Bool}
      & {memValid == True{} : Bool}
      & {tracked == False{} : Bool}
      & {markers == False{} : Bool}))
  & ({can_clear_validation_refusal(AdoptedObs{side, plan, parents, memValid, tracked, markers, codeCheck, hooks}) == True{} : Bool} ->
      ({side == Memory{} : SyncSideKind}
      & {evaluate_adopted_merge_admission(AdoptedObs{side, plan, parents, memValid, tracked, markers, codeCheck, hooks}) == AdmitCompleted{} : AdoptedMergeAdmission}))

def fam_1sejyw_adopted_merge_validation_soundness(side, plan, parents, memValid, tracked, markers, codeCheck, hooks):
  match hooks:
    case True{}:
      (
        admit_ne_parent_mismatch,
        (
          admit_ne_tracked_ledger,
          (
            admit_ne_conflict_markers,
            (
              admit_ne_memory_validation,
              (
                admit_ne_code_commit_check,
                (
                  {==},
                  (
                    {==},
                    (
                      {==},
                      (
                        {==},
                        (
                          {==},
                          (
                            {==},
                            (
                              {==},
                              (
                                {==},
                                (
                                  {==},
                                  (
                                    {==},
                                    (
                                      {==},
                                      (
                                        hadmit => memory_merge_admit_requires_all_guards(parents, tracked, markers, memValid, codeCheck, True{}, hadmit),
                                        hclr => clear_validation_refusal_implies_memory_and_admit(side, parents, plan, tracked, markers, memValid, codeCheck, True{}, hclr)
                                      )
                                    )
                                  )
                                )
                              )
                            )
                          )
                        )
                      )
                    )
                  )
                )
              )
            )
          )
        )
      )
    case False{}:
      (
        admit_ne_parent_mismatch,
        (
          admit_ne_tracked_ledger,
          (
            admit_ne_conflict_markers,
            (
              admit_ne_memory_validation,
              (
                admit_ne_code_commit_check,
                (
                  {==},
                  (
                    {==},
                    (
                      {==},
                      (
                        {==},
                        (
                          {==},
                          (
                            {==},
                            (
                              {==},
                              (
                                {==},
                                (
                                  {==},
                                  (
                                    {==},
                                    (
                                      {==},
                                      (
                                        hadmit => memory_merge_admit_requires_all_guards(parents, tracked, markers, memValid, codeCheck, False{}, hadmit),
                                        hclr => clear_validation_refusal_implies_memory_and_admit(side, parents, plan, tracked, markers, memValid, codeCheck, False{}, hclr)
                                      )
                                    )
                                  )
                                )
                              )
                            )
                          )
                        )
                      )
                    )
                  )
                )
              )
            )
          )
        )
      )

# ====================================================================
# CLAIM 3 (FAM-1SEJYW): Incomplete-series lagging-leg classification (B1)
# ====================================================================

law incomplete_series_code_only_exact:
  for +memLag: Bool
  {classify_incomplete_series_lag(IncompleteObs{True{}, False{}, memLag}) == LagCodeOnly{} : IncompleteSeriesLag}
  & {classify_incomplete_series_lag(IncompleteObs{True{}, True{}, False{}}) == LagCodeOnly{} : IncompleteSeriesLag}

def incomplete_series_code_only_exact(memLag):
  ({==}, {==})

law incomplete_series_none_exact:
  for +memLag: Bool
  {classify_incomplete_series_lag(IncompleteObs{False{}, False{}, memLag}) == LagNone{} : IncompleteSeriesLag}
  & {classify_incomplete_series_lag(IncompleteObs{False{}, True{}, False{}}) == LagNone{} : IncompleteSeriesLag}

def incomplete_series_none_exact(memLag):
  ({==}, {==})

# Claim 3 top-level theorem
law fam_1sejyw_incomplete_series_lag_classification:
  for +memLag: Bool
  ({LagBoth{} == LagMemoryOnly{} : IncompleteSeriesLag} -> Empty)
  & ({LagBoth{} == LagCodeOnly{} : IncompleteSeriesLag} -> Empty)
  & ({LagCodeOnly{} == LagMemoryOnly{} : IncompleteSeriesLag} -> Empty)
  & ({LagBoth{} == LagNone{} : IncompleteSeriesLag} -> Empty)
  & ({LagCodeOnly{} == LagNone{} : IncompleteSeriesLag} -> Empty)
  & ({LagMemoryOnly{} == LagNone{} : IncompleteSeriesLag} -> Empty)
  & {classify_incomplete_series_lag(IncompleteObs{True{}, True{}, True{}}) == LagBoth{} : IncompleteSeriesLag}
  & {classify_incomplete_series_lag(IncompleteObs{True{}, False{}, memLag}) == LagCodeOnly{} : IncompleteSeriesLag}
  & {classify_incomplete_series_lag(IncompleteObs{True{}, True{}, False{}}) == LagCodeOnly{} : IncompleteSeriesLag}
  & {classify_incomplete_series_lag(IncompleteObs{False{}, True{}, True{}}) == LagMemoryOnly{} : IncompleteSeriesLag}
  & {classify_incomplete_series_lag(IncompleteObs{False{}, False{}, memLag}) == LagNone{} : IncompleteSeriesLag}
  & {classify_incomplete_series_lag(IncompleteObs{False{}, True{}, False{}}) == LagNone{} : IncompleteSeriesLag}

def fam_1sejyw_incomplete_series_lag_classification(memLag):
  (
    lag_both_ne_memory_only,
    (
      lag_both_ne_code_only,
      (
        lag_code_only_ne_memory_only,
        (
          lag_both_ne_none,
          (
            lag_code_only_ne_none,
            (
              lag_memory_only_ne_none,
              ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
            )
          )
        )
      )
    )
  )
