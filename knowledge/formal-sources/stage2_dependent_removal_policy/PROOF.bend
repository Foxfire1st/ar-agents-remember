import Base

# Formalization of the pure finite Stage 2B dependent removal policy
# (L118-R2 / BUG-R118@v1).
#
# Direct 1-to-1 model of:
# - mcp/src/agents_remember/application/curation_pipeline/stage2/dependent_removal.py:
#     DocumentState, DependentAction, RequiredDisposition,
#     DependentActionObs, DependentActionDecision, decide_dependent_action

# ---- Closed finite policy enums (5 x 2 x 2 x 4 = 80 states) ----

type DocumentState is Data:
  StateLive{}
  StateEdited{}
  StateRenamed{}
  StateDeleted{}
  StateUnknown{}

type DependentAction is Data:
  ActConfirm{}
  ActSkipDeferredUnedited{}
  ActRetire{}
  ActReDefer{}

type RequiredDisposition is Data:
  DispNone{}
  DispChanged{}
  DispChangedOrNoImpact{}
  DispRetired{}
  DispDeferredOrReDeferred{}

# ---- Observation and decision records ----

type DependentActionObs is Data:
  ActionObs{
    docState: DocumentState,
    deferred: Bool,
    stale: Bool,
    action: DependentAction
  }

type DependentActionDecision is Data:
  ActionDecision{
    valid: Bool,
    emitRemove: Bool,
    injectConfirmed: Bool,
    requireRecordNull: Bool,
    requireRecordPresent: Bool,
    requiredDisp: RequiredDisposition
  }

# ---- Boolean and enum helpers ----

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

def bool_not(a: Bool) -> Bool:
  match a:
    case True{}:
      False{}
    case False{}:
      True{}

def bool_or(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      True{}
    case False{}:
      b

def is_deleted_state(st: DocumentState) -> Bool:
  match st:
    case StateDeleted{}:
      True{}
    case _:
      False{}

def is_live_state(st: DocumentState) -> Bool:
  match st:
    case StateLive{}:
      True{}
    case _:
      False{}

def is_retire_action(act: DependentAction) -> Bool:
  match act:
    case ActRetire{}:
      True{}
    case _:
      False{}

def is_retired_disp(d: RequiredDisposition) -> Bool:
  match d:
    case DispRetired{}:
      True{}
    case _:
      False{}

def is_changed_disp(d: RequiredDisposition) -> Bool:
  match d:
    case DispChanged{}:
      True{}
    case _:
      False{}

def is_none_disp(d: RequiredDisposition) -> Bool:
  match d:
    case DispNone{}:
      True{}
    case _:
      False{}

def is_deferred_disp(d: RequiredDisposition) -> Bool:
  match d:
    case DispDeferredOrReDeferred{}:
      True{}
    case _:
      False{}

# ---- Decision field projections ----

def dec_valid(d: DependentActionDecision) -> Bool:
  match d:
    case ActionDecision{valid, emitRemove, injectConfirmed, requireRecordNull, requireRecordPresent, requiredDisp}:
      valid

def dec_emit_remove(d: DependentActionDecision) -> Bool:
  match d:
    case ActionDecision{valid, emitRemove, injectConfirmed, requireRecordNull, requireRecordPresent, requiredDisp}:
      emitRemove

def dec_inject_confirmed(d: DependentActionDecision) -> Bool:
  match d:
    case ActionDecision{valid, emitRemove, injectConfirmed, requireRecordNull, requireRecordPresent, requiredDisp}:
      injectConfirmed

def dec_require_record_null(d: DependentActionDecision) -> Bool:
  match d:
    case ActionDecision{valid, emitRemove, injectConfirmed, requireRecordNull, requireRecordPresent, requiredDisp}:
      requireRecordNull

def dec_require_record_present(d: DependentActionDecision) -> Bool:
  match d:
    case ActionDecision{valid, emitRemove, injectConfirmed, requireRecordNull, requireRecordPresent, requiredDisp}:
      requireRecordPresent

def dec_required_disp(d: DependentActionDecision) -> RequiredDisposition:
  match d:
    case ActionDecision{valid, emitRemove, injectConfirmed, requireRecordNull, requireRecordPresent, requiredDisp}:
      requiredDisp

# ---- Exact pure decision table (dependent_removal.py::decide_dependent_action) ----

def deny_decision() -> DependentActionDecision:
  ActionDecision{False{}, False{}, False{}, False{}, False{}, DispNone{}}

def decide_confirm_non_deleted(st: DocumentState, deferred: Bool, stale: Bool) -> DependentActionDecision:
  match st:
    case StateLive{}:
      match deferred stale:
        case False{} True{}:
          ActionDecision{True{}, False{}, True{}, False{}, True{}, DispChanged{}}
        case _ _:
          ActionDecision{True{}, False{}, True{}, False{}, False{}, DispChangedOrNoImpact{}}
    case _:
      ActionDecision{True{}, False{}, True{}, False{}, True{}, DispChanged{}}

def decide_non_deleted(act: DependentAction, st: DocumentState, deferred: Bool, stale: Bool) -> DependentActionDecision:
  match act:
    case ActRetire{}:
      deny_decision()
    case ActSkipDeferredUnedited{}:
      match st deferred:
        case StateLive{} True{}:
          ActionDecision{True{}, False{}, False{}, True{}, False{}, DispNone{}}
        case _ _:
          deny_decision()
    case ActReDefer{}:
      match st:
        case StateLive{}:
          ActionDecision{True{}, False{}, False{}, False{}, False{}, DispDeferredOrReDeferred{}}
        case _:
          deny_decision()
    case ActConfirm{}:
      decide_confirm_non_deleted(st, deferred, stale)

def decide_fields(st: DocumentState, deferred: Bool, stale: Bool, act: DependentAction) -> DependentActionDecision:
  match st:
    case StateDeleted{}:
      match act:
        case ActRetire{}:
          ActionDecision{True{}, True{}, False{}, True{}, False{}, DispRetired{}}
        case _:
          deny_decision()
    case _:
      decide_non_deleted(act, st, deferred, stale)

def decide_dependent_action(obs: DependentActionObs) -> DependentActionDecision:
  match obs:
    case ActionObs{docState, deferred, stale, action}:
      decide_fields(docState, deferred, stale, action)

# ====================================================================
# CLAIM 1: retire is valid iff document_state == deleted, and emits
#          canonical remove=true / fields={} / retired with zero
#          confirmed injection and record=null
# ====================================================================

law claim_1_retire_iff_deleted_and_canonical_zero_confirmed:
  for +st: DocumentState
  for +deferred: Bool
  for +stale: Bool
  {dec_valid(decide_dependent_action(ActionObs{st, deferred, stale, ActRetire{}})) == is_deleted_state(st) : Bool}
  & {dec_emit_remove(decide_dependent_action(ActionObs{st, deferred, stale, ActRetire{}})) == is_deleted_state(st) : Bool}
  & {dec_inject_confirmed(decide_dependent_action(ActionObs{StateDeleted{}, deferred, stale, ActRetire{}})) == False{} : Bool}
  & {dec_require_record_null(decide_dependent_action(ActionObs{StateDeleted{}, deferred, stale, ActRetire{}})) == True{} : Bool}
  & {dec_require_record_present(decide_dependent_action(ActionObs{StateDeleted{}, deferred, stale, ActRetire{}})) == False{} : Bool}
  & {is_retired_disp(dec_required_disp(decide_dependent_action(ActionObs{StateDeleted{}, deferred, stale, ActRetire{}}))) == True{} : Bool}

def claim_1_retire_iff_deleted_and_canonical_zero_confirmed(st, deferred, stale):
  match st:
    case StateLive{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateEdited{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateRenamed{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateDeleted{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateUnknown{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))

law claim_1_emit_remove_exact_and_disjoint_from_confirmed:
  for +st: DocumentState
  for +deferred: Bool
  for +stale: Bool
  for +act: DependentAction
  {dec_emit_remove(decide_dependent_action(ActionObs{st, deferred, stale, act})) == bool_and(is_deleted_state(st), is_retire_action(act)) : Bool}
  & {bool_and(dec_emit_remove(decide_dependent_action(ActionObs{st, deferred, stale, act})), dec_inject_confirmed(decide_dependent_action(ActionObs{st, deferred, stale, act}))) == False{} : Bool}

def claim_1_emit_remove_exact_and_disjoint_from_confirmed(st, deferred, stale, act):
  match st deferred stale act:
    case StateLive{} False{} True{} ActConfirm{}:
      ({==}, {==})
    case StateLive{} False{} False{} ActConfirm{}:
      ({==}, {==})
    case StateLive{} True{} _ ActConfirm{}:
      ({==}, {==})
    case StateLive{} True{} _ ActSkipDeferredUnedited{}:
      ({==}, {==})
    case StateLive{} False{} _ ActSkipDeferredUnedited{}:
      ({==}, {==})
    case StateLive{} _ _ ActRetire{}:
      ({==}, {==})
    case StateLive{} _ _ ActReDefer{}:
      ({==}, {==})
    case StateEdited{} _ _ ActConfirm{}:
      ({==}, {==})
    case StateEdited{} _ _ ActSkipDeferredUnedited{}:
      ({==}, {==})
    case StateEdited{} _ _ ActRetire{}:
      ({==}, {==})
    case StateEdited{} _ _ ActReDefer{}:
      ({==}, {==})
    case StateRenamed{} _ _ ActConfirm{}:
      ({==}, {==})
    case StateRenamed{} _ _ ActSkipDeferredUnedited{}:
      ({==}, {==})
    case StateRenamed{} _ _ ActRetire{}:
      ({==}, {==})
    case StateRenamed{} _ _ ActReDefer{}:
      ({==}, {==})
    case StateDeleted{} _ _ ActConfirm{}:
      ({==}, {==})
    case StateDeleted{} _ _ ActSkipDeferredUnedited{}:
      ({==}, {==})
    case StateDeleted{} _ _ ActRetire{}:
      ({==}, {==})
    case StateDeleted{} _ _ ActReDefer{}:
      ({==}, {==})
    case StateUnknown{} _ _ ActConfirm{}:
      ({==}, {==})
    case StateUnknown{} _ _ ActSkipDeferredUnedited{}:
      ({==}, {==})
    case StateUnknown{} _ _ ActRetire{}:
      ({==}, {==})
    case StateUnknown{} _ _ ActReDefer{}:
      ({==}, {==})

# ====================================================================
# CLAIM 2: live / edited / renamed / unknown NEVER retire, NEVER
#          emit_remove, and NEVER require DispRetired
# ====================================================================

law claim_2_non_deleted_never_retire_or_remove:
  for +deferred: Bool
  for +stale: Bool
  for +act: DependentAction
  {dec_emit_remove(decide_dependent_action(ActionObs{StateLive{}, deferred, stale, act})) == False{} : Bool}
  & {dec_emit_remove(decide_dependent_action(ActionObs{StateEdited{}, deferred, stale, act})) == False{} : Bool}
  & {dec_emit_remove(decide_dependent_action(ActionObs{StateRenamed{}, deferred, stale, act})) == False{} : Bool}
  & {dec_emit_remove(decide_dependent_action(ActionObs{StateUnknown{}, deferred, stale, act})) == False{} : Bool}
  & {is_retired_disp(dec_required_disp(decide_dependent_action(ActionObs{StateLive{}, deferred, stale, act}))) == False{} : Bool}
  & {is_retired_disp(dec_required_disp(decide_dependent_action(ActionObs{StateEdited{}, deferred, stale, act}))) == False{} : Bool}
  & {is_retired_disp(dec_required_disp(decide_dependent_action(ActionObs{StateRenamed{}, deferred, stale, act}))) == False{} : Bool}
  & {is_retired_disp(dec_required_disp(decide_dependent_action(ActionObs{StateUnknown{}, deferred, stale, act}))) == False{} : Bool}

def claim_2_non_deleted_never_retire_or_remove(deferred, stale, act):
  match deferred stale act:
    case False{} True{} ActConfirm{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))
    case False{} False{} ActConfirm{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))
    case True{} _ ActConfirm{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))
    case True{} _ ActSkipDeferredUnedited{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))
    case False{} _ ActSkipDeferredUnedited{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))
    case _ _ ActRetire{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))
    case _ _ ActReDefer{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))

# ====================================================================
# CLAIM 3: deleted refuses confirm, redefer, and skip_deferred_unedited
#          regardless of deferred or stale; deferred & stale soundness
#          on non-deleted documents + deadlock-freedom
# ====================================================================

law claim_3_deleted_refuses_all_non_retire_actions:
  for +deferred: Bool
  for +stale: Bool
  {dec_valid(decide_dependent_action(ActionObs{StateDeleted{}, deferred, stale, ActConfirm{}})) == False{} : Bool}
  & {dec_valid(decide_dependent_action(ActionObs{StateDeleted{}, deferred, stale, ActSkipDeferredUnedited{}})) == False{} : Bool}
  & {dec_valid(decide_dependent_action(ActionObs{StateDeleted{}, deferred, stale, ActReDefer{}})) == False{} : Bool}

def claim_3_deleted_refuses_all_non_retire_actions(deferred, stale):
  ({==}, ({==}, {==}))

law claim_3_skip_and_redefer_soundness:
  for +st: DocumentState
  for +deferred: Bool
  for +stale: Bool
  {dec_valid(decide_dependent_action(ActionObs{st, deferred, stale, ActSkipDeferredUnedited{}})) == bool_and(is_live_state(st), deferred) : Bool}
  & {dec_valid(decide_dependent_action(ActionObs{st, deferred, stale, ActReDefer{}})) == is_live_state(st) : Bool}
  & {is_none_disp(dec_required_disp(decide_dependent_action(ActionObs{StateLive{}, True{}, stale, ActSkipDeferredUnedited{}}))) == True{} : Bool}
  & {is_deferred_disp(dec_required_disp(decide_dependent_action(ActionObs{StateLive{}, deferred, stale, ActReDefer{}}))) == True{} : Bool}

def claim_3_skip_and_redefer_soundness(st, deferred, stale):
  match st deferred:
    case StateLive{} True{}:
      ({==}, ({==}, ({==}, {==})))
    case StateLive{} False{}:
      ({==}, ({==}, ({==}, {==})))
    case StateEdited{} _:
      ({==}, ({==}, ({==}, {==})))
    case StateRenamed{} _:
      ({==}, ({==}, ({==}, {==})))
    case StateDeleted{} _:
      ({==}, ({==}, ({==}, {==})))
    case StateUnknown{} _:
      ({==}, ({==}, ({==}, {==})))

law claim_3_confirm_non_deleted_stale_and_deadlock_freedom:
  for +st: DocumentState
  for +deferred: Bool
  for +stale: Bool
  {dec_valid(decide_dependent_action(ActionObs{st, deferred, stale, ActConfirm{}})) == bool_not(is_deleted_state(st)) : Bool}
  & {dec_require_record_present(decide_dependent_action(ActionObs{StateLive{}, deferred, stale, ActConfirm{}})) == bool_and(stale, bool_not(deferred)) : Bool}
  & {is_changed_disp(dec_required_disp(decide_dependent_action(ActionObs{StateEdited{}, deferred, stale, ActConfirm{}}))) == True{} : Bool}
  & {is_changed_disp(dec_required_disp(decide_dependent_action(ActionObs{StateRenamed{}, deferred, stale, ActConfirm{}}))) == True{} : Bool}
  & {is_changed_disp(dec_required_disp(decide_dependent_action(ActionObs{StateUnknown{}, deferred, stale, ActConfirm{}}))) == True{} : Bool}
  & {bool_or(dec_valid(decide_dependent_action(ActionObs{st, deferred, stale, ActRetire{}})), dec_valid(decide_dependent_action(ActionObs{st, deferred, stale, ActConfirm{}}))) == True{} : Bool}

def claim_3_confirm_non_deleted_stale_and_deadlock_freedom(st, deferred, stale):
  match st deferred stale:
    case StateLive{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateLive{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateLive{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateLive{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateEdited{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateEdited{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateEdited{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateEdited{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateRenamed{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateRenamed{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateRenamed{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateRenamed{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateDeleted{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateDeleted{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateDeleted{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateDeleted{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateUnknown{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateUnknown{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateUnknown{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case StateUnknown{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
