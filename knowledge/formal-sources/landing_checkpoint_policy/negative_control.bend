import Base

# False negative control for landing_checkpoint_policy (INV-XTCNNG):
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that an open checkpointed series master called with
# checkpoint=False and a non-empty landed_code_commit returns
# AlreadyRecordedCheckpointed{} (violating A3e RefuseMasterNotCompleted{}).

type ContractKind is Data:
  Series{}
  Leaf{}
  Other{}

type IntegrationState is Data:
  NotStarted{}
  Checkpointed{}
  Completed{}
  Blocked{}

type CheckpointTransitionAction is Data:
  Proceed{}
  AlreadyRecordedCompleted{}
  AlreadyRecordedCheckpointed{}
  RefuseNotASeries{}
  RefuseMasterNotCompleted{}
  RefuseNonMonotonic{}

type CheckpointRecordObs is Data:
  RecordObs{
    kind: ContractKind,
    integrationStatus: IntegrationState,
    checkpoint: Bool,
    hasLandedCode: Bool,
    hasLandedMem: Bool,
    isExternalMemory: Bool,
    samePair: Bool,
    isMasterFinalCompleted: Bool,
    hasPriorCode: Bool,
    hasPriorMem: Bool,
    priorCodeAncOfLanded: Bool,
    priorMemAncOfLanded: Bool
  }

def is_monotonic_legs(
  hasPriorCode: Bool,
  priorCodeAncOfLanded: Bool,
  isExternalMemory: Bool,
  hasPriorMem: Bool,
  hasLandedMem: Bool,
  priorMemAncOfLanded: Bool
) -> Bool:
  match hasPriorCode priorCodeAncOfLanded:
    case True{} False{}:
      False{}
    case _ _:
      match isExternalMemory hasPriorMem hasLandedMem priorMemAncOfLanded:
        case True{} True{} True{} False{}:
          False{}
        case _ _ _ _:
          True{}

def is_monotonic_advance(obs: CheckpointRecordObs) -> Bool:
  match obs:
    case RecordObs{_, _, _, _, hasLandedMem, isExternalMemory, _, _, hasPriorCode, hasPriorMem, priorCodeAncOfLanded, priorMemAncOfLanded}:
      is_monotonic_legs(
        hasPriorCode,
        priorCodeAncOfLanded,
        isExternalMemory,
        hasPriorMem,
        hasLandedMem,
        priorMemAncOfLanded
      )

def action_from_monotonic(monotonic: Bool) -> CheckpointTransitionAction:
  match monotonic:
    case False{}:
      RefuseNonMonotonic{}
    case True{}:
      Proceed{}

def eval_checkpoint_promotion_fields(
  hasLandedCode: Bool,
  kind: ContractKind,
  isMasterFinalCompleted: Bool,
  hasPriorCode: Bool,
  priorCodeAncOfLanded: Bool,
  isExternalMemory: Bool,
  hasPriorMem: Bool,
  hasLandedMem: Bool,
  priorMemAncOfLanded: Bool
) -> CheckpointTransitionAction:
  match hasLandedCode:
    case False{}:
      AlreadyRecordedCheckpointed{}
    case True{}:
      match kind isMasterFinalCompleted:
        case Series{} False{}:
          RefuseMasterNotCompleted{}
        case _ _:
          action_from_monotonic(
            is_monotonic_legs(
              hasPriorCode,
              priorCodeAncOfLanded,
              isExternalMemory,
              hasPriorMem,
              hasLandedMem,
              priorMemAncOfLanded
            )
          )

def eval_transition_fields(
  integrationStatus: IntegrationState,
  checkpoint: Bool,
  kind: ContractKind,
  hasLandedCode: Bool,
  isMasterFinalCompleted: Bool,
  hasPriorCode: Bool,
  priorCodeAncOfLanded: Bool,
  isExternalMemory: Bool,
  hasPriorMem: Bool,
  hasLandedMem: Bool,
  priorMemAncOfLanded: Bool
) -> CheckpointTransitionAction:
  match integrationStatus:
    case Completed{}:
      AlreadyRecordedCompleted{}
    case Checkpointed{}:
      match checkpoint kind:
        case True{} Leaf{}:
          RefuseNotASeries{}
        case True{} Other{}:
          RefuseNotASeries{}
        case False{} Series{}:
          eval_checkpoint_promotion_fields(
            hasLandedCode,
            Series{},
            isMasterFinalCompleted,
            hasPriorCode,
            priorCodeAncOfLanded,
            isExternalMemory,
            hasPriorMem,
            hasLandedMem,
            priorMemAncOfLanded
          )
        case False{} Leaf{}:
          eval_checkpoint_promotion_fields(
            hasLandedCode,
            Leaf{},
            isMasterFinalCompleted,
            hasPriorCode,
            priorCodeAncOfLanded,
            isExternalMemory,
            hasPriorMem,
            hasLandedMem,
            priorMemAncOfLanded
          )
        case False{} Other{}:
          eval_checkpoint_promotion_fields(
            hasLandedCode,
            Other{},
            isMasterFinalCompleted,
            hasPriorCode,
            priorCodeAncOfLanded,
            isExternalMemory,
            hasPriorMem,
            hasLandedMem,
            priorMemAncOfLanded
          )
        case _ _:
          Proceed{}
    case _:
      Proceed{}

def evaluate_checkpoint_record_transition(obs: CheckpointRecordObs) -> CheckpointTransitionAction:
  match obs:
    case RecordObs{kind, integrationStatus, checkpoint, hasLandedCode, hasLandedMem, isExternalMemory, _, isMasterFinalCompleted, hasPriorCode, hasPriorMem, priorCodeAncOfLanded, priorMemAncOfLanded}:
      eval_transition_fields(
        integrationStatus,
        checkpoint,
        kind,
        hasLandedCode,
        isMasterFinalCompleted,
        hasPriorCode,
        priorCodeAncOfLanded,
        isExternalMemory,
        hasPriorMem,
        hasLandedMem,
        priorMemAncOfLanded
      )

# Deliberately FALSE theorem: an open Checkpointed series master called with
# checkpoint=False and a non-empty landed code commit MUST return
# RefuseMasterNotCompleted{}, NEVER AlreadyRecordedCheckpointed{}.
law false_control_open_checkpointed_series_returns_already_recorded:
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, False{}, True{}, True{}, True{}, True{}, False{}, True{}, True{}, True{}, True{}}
  ) == AlreadyRecordedCheckpointed{} : CheckpointTransitionAction}

def false_control_open_checkpointed_series_returns_already_recorded():
  {==}
