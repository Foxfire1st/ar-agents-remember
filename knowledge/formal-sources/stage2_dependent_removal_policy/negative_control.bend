import Base

# False negative control for stage2_dependent_removal_policy:
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that a renamed (non-deleted) document admits action="retire" with
# emitRemove=True, violating Claim 2 (non-deleted documents never retire or remove).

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

def dec_emit_remove(d: DependentActionDecision) -> Bool:
  match d:
    case ActionDecision{valid, emitRemove, injectConfirmed, requireRecordNull, requireRecordPresent, requiredDisp}:
      emitRemove

def deny_decision() -> DependentActionDecision:
  ActionDecision{False{}, False{}, False{}, False{}, False{}, DispNone{}}

def decide_dependent_action(obs: DependentActionObs) -> DependentActionDecision:
  match obs:
    case ActionObs{docState, deferred, stale, action}:
      match docState:
        case StateDeleted{}:
          match action:
            case ActRetire{}:
              ActionDecision{True{}, True{}, False{}, True{}, False{}, DispRetired{}}
            case _:
              deny_decision()
        case _:
          deny_decision()

# Deliberately FALSE theorem: a renamed document MUST return emitRemove == False{} on ActRetire{}.
law false_control_renamed_document_retire_removes:
  {dec_emit_remove(decide_dependent_action(ActionObs{StateRenamed{}, False{}, True{}, ActRetire{}})) == True{} : Bool}

def false_control_renamed_document_retire_removes():
  {==}
