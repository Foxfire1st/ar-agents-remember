import Base

# Formalization of INV-XTCNNG (repeat-checkpoint landing, closeout guidance,
# per-leg monotonicity, partial-landing tip containment, open-master final
# refusals A3d/A3e, debt/sidecar clearing A4, and unconditional abandon guard A5).
#
# Direct 1-to-1 model of:
# - mcp/src/agents_remember/worktrees/integration/landing_debt/landing_policy.py
#     (ContractKind, IntegrationState, CloseoutState, JudgedCodeSource,
#      CheckpointTransitionAction, TipContainmentSource, AbandonGuardAction,
#      GuidanceCheckpointRoute, CarryoverCommitSource, StaleEntriesAction,
#      JudgedMasterCodeObservation, CheckpointRecordObservation,
#      PartialLandingRowObservation, AbandonGuardObservation,
#      CheckpointGuidanceObservation, DebtSidecarMatchObservation,
#      select_judged_master_code, master_can_record_final,
#      _is_monotonic_advance, _evaluate_checkpoint_repeat,
#      _evaluate_checkpoint_promotion, _evaluate_checkpointed_transition,
#      evaluate_checkpoint_record_transition, select_partial_landing_tip,
#      partial_landing_row_acknowledges_tips, evaluate_abandon_guard,
#      evaluate_checkpoint_guidance, select_carryover_commit_source,
#      evaluate_stale_entries_action, sidecar_matches_contract_landing,
#      retirement_allows_contract_stale_entries_fallback)

# ---- Core policy enums (landing_policy.py) ----

type ContractKind is Data:
  Series{}
  Leaf{}
  Other{}

type IntegrationState is Data:
  NotStarted{}
  Checkpointed{}
  Completed{}
  Blocked{}

type CloseoutState is Data:
  CloseoutNotStarted{}
  CloseoutCompleted{}

type JudgedCodeSource is Data:
  IncomingLanded{}
  CloseoutRecorded{}
  IntegratedRecorded{}

type CheckpointTransitionAction is Data:
  Proceed{}
  AlreadyRecordedCompleted{}
  AlreadyRecordedCheckpointed{}
  RefuseNotASeries{}
  RefuseMasterNotCompleted{}
  RefuseNonMonotonic{}

type TipContainmentSource is Data:
  WorkBranchTip{}
  LandedCommit{}

type AbandonGuardAction is Data:
  AllowAbandon{}
  RefuseSeriesLanded{}
  RefuseLeafLanded{}

type GuidanceCheckpointRoute is Data:
  KeepWorking{}
  IntegrationPending{}

type CarryoverCommitSource is Data:
  CloseoutPair{}
  IntegratedOrCloseout{}

type StaleEntriesAction is Data:
  ClearStale{}
  RecordStale{}

# ---- Observation records (landing_policy.py) ----

type JudgedMasterCodeObs is Data:
  JudgedObs{
    checkpoint: Bool,
    integrationStatus: IntegrationState,
    closeoutStatus: CloseoutState,
    hasCloseoutCode: Bool,
    closeoutCodeAncOfLanded: Bool,
    closeoutCodeStrictlyPastIntegrated: Bool,
    isExternalMemory: Bool,
    closeoutMemMatchesIncoming: Bool,
    hasIntegratedCode: Bool,
    integratedCodeAncOfLanded: Bool
  }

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

type PartialLandingRowObs is Data:
  RowObs{
    codeTipMatchesRowTip: Bool,
    memTipMatchesRowTip: Bool,
    codeTipMatchesRowCommit: Bool,
    memTipMatchesRowCommit: Bool,
    isExternalMemory: Bool,
    rowCodeTipContained: Bool,
    rowMemTipContained: Bool
  }

type AbandonGuardObs is Data:
  AbandonObs{
    kind: ContractKind,
    integrationStatus: IntegrationState,
    force: Bool,
    taskStatusIsCompleted: Bool
  }

type CheckpointGuidanceObs is Data:
  GuidanceObs{
    integrationStatus: IntegrationState,
    closeoutStatus: CloseoutState,
    hasCloseoutCode: Bool,
    closeoutAdvancesPastIntegrated: Bool
  }

type DebtSidecarMatchObs is Data:
  DebtSidecarObs{
    integrationStatus: IntegrationState,
    hasIntegratedCode: Bool,
    codeMatches: Bool,
    memMatches: Bool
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

def is_closeout_completed(cs: CloseoutState) -> Bool:
  match cs:
    case CloseoutCompleted{}:
      True{}
    case CloseoutNotStarted{}:
      False{}

# ---- Exact landing_policy.py pure decision functions ----

def select_judged_final_code(
  closeoutEligible: Bool,
  integrationStatus: IntegrationState,
  hasCloseoutCode: Bool,
  hasIntegratedCode: Bool,
  integratedCodeAncOfLanded: Bool
) -> JudgedCodeSource:
  match closeoutEligible:
    case True{}:
      CloseoutRecorded{}
    case False{}:
      match integrationStatus hasCloseoutCode hasIntegratedCode integratedCodeAncOfLanded:
        case Completed{} False{} True{} True{}:
          IntegratedRecorded{}
        case _ _ _ _:
          IncomingLanded{}

def select_judged_master_code_fields(
  checkpoint: Bool,
  integrationStatus: IntegrationState,
  closeoutStatus: CloseoutState,
  +hasCloseoutCode: Bool,
  closeoutCodeAncOfLanded: Bool,
  closeoutCodeStrictlyPastIntegrated: Bool,
  isExternalMemory: Bool,
  closeoutMemMatchesIncoming: Bool,
  +hasIntegratedCode: Bool,
  integratedCodeAncOfLanded: Bool
) -> JudgedCodeSource:
  match checkpoint:
    case True{}:
      IncomingLanded{}
    case False{}:
      select_judged_final_code(
        bool_and(
          is_closeout_completed(closeoutStatus),
          bool_and(
            hasCloseoutCode,
            bool_and(
              closeoutCodeAncOfLanded,
              bool_and(
                bool_or(bool_not(hasIntegratedCode), closeoutCodeStrictlyPastIntegrated),
                bool_or(bool_not(isExternalMemory), closeoutMemMatchesIncoming)
              )
            )
          )
        ),
        integrationStatus,
        hasCloseoutCode,
        hasIntegratedCode,
        integratedCodeAncOfLanded
      )

def select_judged_master_code(obs: JudgedMasterCodeObs) -> JudgedCodeSource:
  match obs:
    case JudgedObs{checkpoint, integrationStatus, closeoutStatus, hasCloseoutCode, closeoutCodeAncOfLanded, closeoutCodeStrictlyPastIntegrated, isExternalMemory, closeoutMemMatchesIncoming, hasIntegratedCode, integratedCodeAncOfLanded}:
      select_judged_master_code_fields(
        checkpoint,
        integrationStatus,
        closeoutStatus,
        hasCloseoutCode,
        closeoutCodeAncOfLanded,
        closeoutCodeStrictlyPastIntegrated,
        isExternalMemory,
        closeoutMemMatchesIncoming,
        hasIntegratedCode,
        integratedCodeAncOfLanded
      )

def master_can_record_final(taskDocReadable: Bool, hasOpenSubtasks: Bool) -> Bool:
  bool_and(taskDocReadable, bool_not(hasOpenSubtasks))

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

def eval_checkpoint_repeat_fields(
  hasLandedCode: Bool,
  samePair: Bool,
  hasPriorCode: Bool,
  priorCodeAncOfLanded: Bool,
  isExternalMemory: Bool,
  hasPriorMem: Bool,
  hasLandedMem: Bool,
  priorMemAncOfLanded: Bool
) -> CheckpointTransitionAction:
  match hasLandedCode samePair:
    case True{} True{}:
      AlreadyRecordedCheckpointed{}
    case True{} False{}:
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
    case False{} _:
      Proceed{}

def evaluate_checkpoint_repeat(obs: CheckpointRecordObs) -> CheckpointTransitionAction:
  match obs:
    case RecordObs{_, _, _, hasLandedCode, hasLandedMem, isExternalMemory, samePair, _, hasPriorCode, hasPriorMem, priorCodeAncOfLanded, priorMemAncOfLanded}:
      eval_checkpoint_repeat_fields(
        hasLandedCode,
        samePair,
        hasPriorCode,
        priorCodeAncOfLanded,
        isExternalMemory,
        hasPriorMem,
        hasLandedMem,
        priorMemAncOfLanded
      )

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

def evaluate_checkpoint_promotion(obs: CheckpointRecordObs) -> CheckpointTransitionAction:
  match obs:
    case RecordObs{kind, _, _, hasLandedCode, hasLandedMem, isExternalMemory, _, isMasterFinalCompleted, hasPriorCode, hasPriorMem, priorCodeAncOfLanded, priorMemAncOfLanded}:
      eval_checkpoint_promotion_fields(
        hasLandedCode,
        kind,
        isMasterFinalCompleted,
        hasPriorCode,
        priorCodeAncOfLanded,
        isExternalMemory,
        hasPriorMem,
        hasLandedMem,
        priorMemAncOfLanded
      )

def evaluate_checkpointed_transition(obs: CheckpointRecordObs) -> CheckpointTransitionAction:
  match obs:
    case RecordObs{kind, _, checkpoint, hasLandedCode, hasLandedMem, isExternalMemory, samePair, isMasterFinalCompleted, hasPriorCode, hasPriorMem, priorCodeAncOfLanded, priorMemAncOfLanded}:
      match checkpoint:
        case True{}:
          eval_checkpoint_repeat_fields(
            hasLandedCode,
            samePair,
            hasPriorCode,
            priorCodeAncOfLanded,
            isExternalMemory,
            hasPriorMem,
            hasLandedMem,
            priorMemAncOfLanded
          )
        case False{}:
          eval_checkpoint_promotion_fields(
            hasLandedCode,
            kind,
            isMasterFinalCompleted,
            hasPriorCode,
            priorCodeAncOfLanded,
            isExternalMemory,
            hasPriorMem,
            hasLandedMem,
            priorMemAncOfLanded
          )

def eval_transition_fields(
  integrationStatus: IntegrationState,
  checkpoint: Bool,
  kind: ContractKind,
  hasLandedCode: Bool,
  isMasterFinalCompleted: Bool,
  samePair: Bool,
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
        case True{} Series{}:
          eval_checkpoint_repeat_fields(
            hasLandedCode,
            samePair,
            hasPriorCode,
            priorCodeAncOfLanded,
            isExternalMemory,
            hasPriorMem,
            hasLandedMem,
            priorMemAncOfLanded
          )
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
    case NotStarted{}:
      match checkpoint kind:
        case True{} Leaf{}:
          RefuseNotASeries{}
        case True{} Other{}:
          RefuseNotASeries{}
        case False{} Series{}:
          match hasLandedCode isMasterFinalCompleted:
            case True{} False{}:
              RefuseMasterNotCompleted{}
            case _ _:
              Proceed{}
        case _ _:
          Proceed{}
    case Blocked{}:
      match checkpoint kind:
        case True{} Leaf{}:
          RefuseNotASeries{}
        case True{} Other{}:
          RefuseNotASeries{}
        case False{} Series{}:
          match hasLandedCode isMasterFinalCompleted:
            case True{} False{}:
              RefuseMasterNotCompleted{}
            case _ _:
              Proceed{}
        case _ _:
          Proceed{}

def evaluate_checkpoint_record_transition(obs: CheckpointRecordObs) -> CheckpointTransitionAction:
  match obs:
    case RecordObs{kind, integrationStatus, checkpoint, hasLandedCode, hasLandedMem, isExternalMemory, samePair, isMasterFinalCompleted, hasPriorCode, hasPriorMem, priorCodeAncOfLanded, priorMemAncOfLanded}:
      eval_transition_fields(
        integrationStatus,
        checkpoint,
        kind,
        hasLandedCode,
        isMasterFinalCompleted,
        samePair,
        hasPriorCode,
        priorCodeAncOfLanded,
        isExternalMemory,
        hasPriorMem,
        hasLandedMem,
        priorMemAncOfLanded
      )

def select_partial_landing_tip(workTipIsAncOfLanded: Bool) -> TipContainmentSource:
  match workTipIsAncOfLanded:
    case True{}:
      WorkBranchTip{}
    case False{}:
      LandedCommit{}

def ack_from_matches(
  commitMatch: Bool,
  codeTipOk: Bool,
  isExternalMemory: Bool,
  memTipOk: Bool
) -> Bool:
  match commitMatch:
    case True{}:
      True{}
    case False{}:
      match codeTipOk:
        case False{}:
          False{}
        case True{}:
          bool_or(bool_not(isExternalMemory), memTipOk)

def partial_landing_row_fields(
  codeTipMatchesRowTip: Bool,
  memTipMatchesRowTip: Bool,
  codeTipMatchesRowCommit: Bool,
  memTipMatchesRowCommit: Bool,
  +isExternalMemory: Bool,
  rowCodeTipContained: Bool,
  rowMemTipContained: Bool
) -> Bool:
  ack_from_matches(
    bool_and(
      codeTipMatchesRowCommit,
      bool_or(bool_not(isExternalMemory), memTipMatchesRowCommit)
    ),
    bool_and(codeTipMatchesRowTip, rowCodeTipContained),
    isExternalMemory,
    bool_and(memTipMatchesRowTip, rowMemTipContained)
  )

def partial_landing_row_acknowledges_tips(obs: PartialLandingRowObs) -> Bool:
  match obs:
    case RowObs{codeTipMatchesRowTip, memTipMatchesRowTip, codeTipMatchesRowCommit, memTipMatchesRowCommit, isExternalMemory, rowCodeTipContained, rowMemTipContained}:
      partial_landing_row_fields(
        codeTipMatchesRowTip,
        memTipMatchesRowTip,
        codeTipMatchesRowCommit,
        memTipMatchesRowCommit,
        isExternalMemory,
        rowCodeTipContained,
        rowMemTipContained
      )

def evaluate_abandon_guard(obs: AbandonGuardObs) -> AbandonGuardAction:
  match obs:
    case AbandonObs{kind, integrationStatus, _, _}:
      match kind integrationStatus:
        case Series{} Completed{}:
          RefuseSeriesLanded{}
        case Series{} Checkpointed{}:
          RefuseSeriesLanded{}
        case Leaf{} Completed{}:
          RefuseLeafLanded{}
        case _ _:
          AllowAbandon{}

def evaluate_checkpoint_guidance(obs: CheckpointGuidanceObs) -> GuidanceCheckpointRoute:
  match obs:
    case GuidanceObs{integrationStatus, closeoutStatus, hasCloseoutCode, closeoutAdvancesPastIntegrated}:
      match integrationStatus closeoutStatus hasCloseoutCode closeoutAdvancesPastIntegrated:
        case Checkpointed{} CloseoutCompleted{} True{} True{}:
          IntegrationPending{}
        case _ _ _ _:
          KeepWorking{}

def carryover_from_route(route: GuidanceCheckpointRoute) -> CarryoverCommitSource:
  match route:
    case IntegrationPending{}:
      CloseoutPair{}
    case KeepWorking{}:
      IntegratedOrCloseout{}

def select_carryover_commit_source(obs: CheckpointGuidanceObs) -> CarryoverCommitSource:
  carryover_from_route(evaluate_checkpoint_guidance(obs))

def evaluate_stale_entries_action(hasStaleEntries: Bool) -> StaleEntriesAction:
  match hasStaleEntries:
    case True{}:
      RecordStale{}
    case False{}:
      ClearStale{}

def sidecar_matches_contract_landing(obs: DebtSidecarMatchObs) -> Bool:
  match obs:
    case DebtSidecarObs{integrationStatus, hasIntegratedCode, codeMatches, memMatches}:
      match integrationStatus hasIntegratedCode:
        case Completed{} True{}:
          bool_and(codeMatches, memMatches)
        case _ _:
          False{}

def retirement_allows_contract_stale_entries_fallback(
  integrationStatus: IntegrationState,
  hasIntegratedCode: Bool,
  hasContractStaleEntries: Bool
) -> Bool:
  match integrationStatus hasIntegratedCode hasContractStaleEntries:
    case Completed{} True{} True{}:
      True{}
    case _ _ _:
      False{}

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

def is_incoming_landed_type(s: JudgedCodeSource) -> Type:
  match s:
    case IncomingLanded{}:
      Unit
    case _:
      Empty

def is_closeout_recorded_type(s: JudgedCodeSource) -> Type:
  match s:
    case CloseoutRecorded{}:
      Unit
    case _:
      Empty

def is_integrated_recorded_type(s: JudgedCodeSource) -> Type:
  match s:
    case IntegratedRecorded{}:
      Unit
    case _:
      Empty

law incoming_ne_closeout:
  for e: {IncomingLanded{} == CloseoutRecorded{} : JudgedCodeSource}
  Empty

def incoming_ne_closeout(e):
  %e : is_incoming_landed_type(_)
  Unit{}

law incoming_ne_integrated:
  for e: {IncomingLanded{} == IntegratedRecorded{} : JudgedCodeSource}
  Empty

def incoming_ne_integrated(e):
  %e : is_incoming_landed_type(_)
  Unit{}

law closeout_ne_integrated:
  for e: {CloseoutRecorded{} == IntegratedRecorded{} : JudgedCodeSource}
  Empty

def closeout_ne_integrated(e):
  %e : is_closeout_recorded_type(_)
  Unit{}

law integrated_ne_closeout:
  for e: {IntegratedRecorded{} == CloseoutRecorded{} : JudgedCodeSource}
  Empty

def integrated_ne_closeout(e):
  closeout_ne_integrated(Equal.sym(JudgedCodeSource, IntegratedRecorded{}, CloseoutRecorded{}, e))

def is_proceed_type(a: CheckpointTransitionAction) -> Type:
  match a:
    case Proceed{}:
      Unit
    case _:
      Empty

def is_refuse_master_not_completed_type(a: CheckpointTransitionAction) -> Type:
  match a:
    case RefuseMasterNotCompleted{}:
      Unit
    case _:
      Empty

def is_refuse_non_monotonic_type(a: CheckpointTransitionAction) -> Type:
  match a:
    case RefuseNonMonotonic{}:
      Unit
    case _:
      Empty

law refuse_non_monotonic_ne_proceed:
  for e: {RefuseNonMonotonic{} == Proceed{} : CheckpointTransitionAction}
  Empty

def refuse_non_monotonic_ne_proceed(e):
  %e : is_refuse_non_monotonic_type(_)
  Unit{}

law refuse_master_ne_proceed:
  for e: {RefuseMasterNotCompleted{} == Proceed{} : CheckpointTransitionAction}
  Empty

def refuse_master_ne_proceed(e):
  %e : is_refuse_master_not_completed_type(_)
  Unit{}

law refuse_master_ne_already_checkpointed:
  for e: {RefuseMasterNotCompleted{} == AlreadyRecordedCheckpointed{} : CheckpointTransitionAction}
  Empty

def refuse_master_ne_already_checkpointed(e):
  %e : is_refuse_master_not_completed_type(_)
  Unit{}

def is_work_branch_tip_type(t: TipContainmentSource) -> Type:
  match t:
    case WorkBranchTip{}:
      Unit
    case LandedCommit{}:
      Empty

law work_tip_ne_landed_commit:
  for e: {WorkBranchTip{} == LandedCommit{} : TipContainmentSource}
  Empty

def work_tip_ne_landed_commit(e):
  %e : is_work_branch_tip_type(_)
  Unit{}

def is_allow_abandon_type(a: AbandonGuardAction) -> Type:
  match a:
    case AllowAbandon{}:
      Unit
    case _:
      Empty

law allow_abandon_ne_refuse_series:
  for e: {AllowAbandon{} == RefuseSeriesLanded{} : AbandonGuardAction}
  Empty

def allow_abandon_ne_refuse_series(e):
  %e : is_allow_abandon_type(_)
  Unit{}

law allow_abandon_ne_refuse_leaf:
  for e: {AllowAbandon{} == RefuseLeafLanded{} : AbandonGuardAction}
  Empty

def allow_abandon_ne_refuse_leaf(e):
  %e : is_allow_abandon_type(_)
  Unit{}

def is_clear_stale_type(a: StaleEntriesAction) -> Type:
  match a:
    case ClearStale{}:
      Unit
    case RecordStale{}:
      Empty

law clear_stale_ne_record_stale:
  for e: {ClearStale{} == RecordStale{} : StaleEntriesAction}
  Empty

def clear_stale_ne_record_stale(e):
  %e : is_clear_stale_type(_)
  Unit{}

def is_integration_pending_type(r: GuidanceCheckpointRoute) -> Type:
  match r:
    case IntegrationPending{}:
      Unit
    case KeepWorking{}:
      Empty

law integration_pending_ne_keep_working:
  for e: {IntegrationPending{} == KeepWorking{} : GuidanceCheckpointRoute}
  Empty

def integration_pending_ne_keep_working(e):
  %e : is_integration_pending_type(_)
  Unit{}

def is_closeout_pair_type(c: CarryoverCommitSource) -> Type:
  match c:
    case CloseoutPair{}:
      Unit
    case IntegratedOrCloseout{}:
      Empty

law closeout_pair_ne_integrated_or_closeout:
  for e: {CloseoutPair{} == IntegratedOrCloseout{} : CarryoverCommitSource}
  Empty

def closeout_pair_ne_integrated_or_closeout(e):
  %e : is_closeout_pair_type(_)
  Unit{}

# ====================================================================
# CLAIM 1 (INV-XTCNNG): Judged-code non-regression (A1)
# ====================================================================

law checkpoint_always_judges_incoming:
  for st: IntegrationState
  for cs: CloseoutState
  for hc: Bool
  for ca: Bool
  for cp: Bool
  for ext: Bool
  for mm: Bool
  for hi: Bool
  for ia: Bool
  {select_judged_master_code(
    JudgedObs{True{}, st, cs, hc, ca, cp, ext, mm, hi, ia}
  ) == IncomingLanded{} : JudgedCodeSource}

def checkpoint_always_judges_incoming(st, cs, hc, ca, cp, ext, mm, hi, ia):
  {==}

law checkpointed_final_never_integrated_recorded:
  for +cs: CloseoutState
  for +hc: Bool
  for +ca: Bool
  for +cp: Bool
  for +ext: Bool
  for +mm: Bool
  for +hi: Bool
  for +ia: Bool
  {select_judged_master_code(
    JudgedObs{False{}, Checkpointed{}, cs, hc, ca, cp, ext, mm, hi, ia}
  ) == IntegratedRecorded{} : JudgedCodeSource} -> Empty

def checkpointed_final_never_integrated_recorded(cs, hc, ca, cp, ext, mm, hi, ia):
  match cs hc ca cp ext mm hi:
    case CloseoutCompleted{} True{} True{} True{} False{} _ True{}:
      e => closeout_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} True{} False{} _ False{}:
      e => closeout_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} True{} True{} True{} True{}:
      e => closeout_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} True{} True{} True{} False{}:
      e => closeout_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} False{} False{} _ False{}:
      e => closeout_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} False{} True{} True{} False{}:
      e => closeout_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} False{} False{} _ True{}:
      e => incoming_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} False{} True{} True{} True{}:
      e => incoming_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} _ True{} False{} True{}:
      e => incoming_ne_integrated(e)
    case CloseoutCompleted{} True{} True{} _ True{} False{} False{}:
      e => incoming_ne_integrated(e)
    case CloseoutCompleted{} True{} False{} _ _ _ _:
      e => incoming_ne_integrated(e)
    case CloseoutCompleted{} False{} _ _ _ _ _:
      e => incoming_ne_integrated(e)
    case CloseoutNotStarted{} _ _ _ _ _ _:
      e => incoming_ne_integrated(e)

law select_judged_final_false_ne_closeout:
  for +st: IntegrationState
  for +hc: Bool
  for +hi: Bool
  for +ia: Bool
  {select_judged_final_code(False{}, st, hc, hi, ia) == CloseoutRecorded{} : JudgedCodeSource} -> Empty

def select_judged_final_false_ne_closeout(st, hc, hi, ia):
  match st hc hi ia:
    case Completed{} False{} True{} True{}:
      e => integrated_ne_closeout(e)
    case Completed{} False{} True{} False{}:
      e => incoming_ne_closeout(e)
    case Completed{} False{} False{} _:
      e => incoming_ne_closeout(e)
    case Completed{} True{} _ _:
      e => incoming_ne_closeout(e)
    case NotStarted{} _ _ _:
      e => incoming_ne_closeout(e)
    case Checkpointed{} _ _ _:
      e => incoming_ne_closeout(e)
    case Blocked{} _ _ _:
      e => incoming_ne_closeout(e)

law stale_closeout_never_selected_ordered:
  for +ck: Bool
  for +cs: CloseoutState
  for +hc: Bool
  for +ca: Bool
  for +ext: Bool
  for +mm: Bool
  for +st: IntegrationState
  for +ia: Bool
  {select_judged_master_code(
    JudgedObs{ck, st, cs, hc, ca, False{}, ext, mm, True{}, ia}
  ) == CloseoutRecorded{} : JudgedCodeSource} -> Empty

def stale_closeout_never_selected_ordered(ck, cs, hc, ca, ext, mm, st, ia):
  match ck:
    case True{}:
      e => incoming_ne_closeout(e)
    case False{}:
      match cs hc ca:
        case CloseoutCompleted{} True{} True{}:
          select_judged_final_false_ne_closeout(st, True{}, True{}, ia)
        case CloseoutCompleted{} True{} False{}:
          select_judged_final_false_ne_closeout(st, True{}, True{}, ia)
        case CloseoutCompleted{} False{} _:
          select_judged_final_false_ne_closeout(st, False{}, True{}, ia)
        case CloseoutNotStarted{} True{} _:
          select_judged_final_false_ne_closeout(st, True{}, True{}, ia)
        case CloseoutNotStarted{} False{} _:
          select_judged_final_false_ne_closeout(st, False{}, True{}, ia)

law stale_closeout_never_selected_any_status:
  for +ck: Bool
  for +st: IntegrationState
  for +cs: CloseoutState
  for +hc: Bool
  for +ca: Bool
  for +ext: Bool
  for +mm: Bool
  for +ia: Bool
  {select_judged_master_code(
    JudgedObs{ck, st, cs, hc, ca, False{}, ext, mm, True{}, ia}
  ) == CloseoutRecorded{} : JudgedCodeSource} -> Empty

def stale_closeout_never_selected_any_status(ck, st, cs, hc, ca, ext, mm, ia):
  stale_closeout_never_selected_ordered(ck, cs, hc, ca, ext, mm, st, ia)

law external_memory_mismatch_ordered:
  for +ck: Bool
  for +cs: CloseoutState
  for +hc: Bool
  for +ca: Bool
  for +cp: Bool
  for +hi: Bool
  for +st: IntegrationState
  for +ia: Bool
  {select_judged_master_code(
    JudgedObs{ck, st, cs, hc, ca, cp, True{}, False{}, hi, ia}
  ) == CloseoutRecorded{} : JudgedCodeSource} -> Empty

def external_memory_mismatch_ordered(ck, cs, hc, ca, cp, hi, st, ia):
  match ck:
    case True{}:
      e => incoming_ne_closeout(e)
    case False{}:
      match cs hc ca cp hi:
        case CloseoutCompleted{} True{} True{} True{} True{}:
          select_judged_final_false_ne_closeout(st, True{}, True{}, ia)
        case CloseoutCompleted{} True{} True{} True{} False{}:
          select_judged_final_false_ne_closeout(st, True{}, False{}, ia)
        case CloseoutCompleted{} True{} True{} False{} True{}:
          select_judged_final_false_ne_closeout(st, True{}, True{}, ia)
        case CloseoutCompleted{} True{} True{} False{} False{}:
          select_judged_final_false_ne_closeout(st, True{}, False{}, ia)
        case CloseoutCompleted{} True{} False{} _ _:
          select_judged_final_false_ne_closeout(st, True{}, hi, ia)
        case CloseoutCompleted{} False{} _ _ _:
          select_judged_final_false_ne_closeout(st, False{}, hi, ia)
        case CloseoutNotStarted{} True{} _ _ _:
          select_judged_final_false_ne_closeout(st, True{}, hi, ia)
        case CloseoutNotStarted{} False{} _ _ _:
          select_judged_final_false_ne_closeout(st, False{}, hi, ia)

law external_memory_mismatch_never_selects_closeout:
  for +ck: Bool
  for +st: IntegrationState
  for +cs: CloseoutState
  for +hc: Bool
  for +ca: Bool
  for +cp: Bool
  for +hi: Bool
  for +ia: Bool
  {select_judged_master_code(
    JudgedObs{ck, st, cs, hc, ca, cp, True{}, False{}, hi, ia}
  ) == CloseoutRecorded{} : JudgedCodeSource} -> Empty

def external_memory_mismatch_never_selects_closeout(ck, st, cs, hc, ca, cp, hi, ia):
  external_memory_mismatch_ordered(ck, cs, hc, ca, cp, hi, st, ia)

law fresh_completed_closeout_selected_when_valid:
  for +st: IntegrationState
  for +ext: Bool
  for +mm: Bool
  for +hi: Bool
  for +ia: Bool
  for hmem: {bool_or(bool_not(ext), mm) == True{} : Bool}
  {select_judged_master_code(
    JudgedObs{False{}, st, CloseoutCompleted{}, True{}, True{}, True{}, ext, mm, hi, ia}
  ) == CloseoutRecorded{} : JudgedCodeSource}

def fresh_completed_closeout_selected_when_valid(st, ext, mm, hi, ia, hmem):
  match ext mm hi:
    case False{} _ True{}:
      {==}
    case False{} _ False{}:
      {==}
    case True{} True{} True{}:
      {==}
    case True{} True{} False{}:
      {==}
    case True{} False{} _:
      Empty.absurd(
        {select_judged_master_code(JudgedObs{False{}, st, CloseoutCompleted{}, True{}, True{}, True{}, True{}, False{}, hi, ia}) == CloseoutRecorded{} : JudgedCodeSource},
        false_ne_true(hmem)
      )

# Claim 1 top-level theorem
law inv_xtcnng_judged_code_non_regression:
  for +ck: Bool
  for +st: IntegrationState
  for +cs: CloseoutState
  for +hc: Bool
  for +ca: Bool
  for +cp: Bool
  for +ext: Bool
  for +mm: Bool
  for +hi: Bool
  for +ia: Bool
  ({IncomingLanded{} == CloseoutRecorded{} : JudgedCodeSource} -> Empty)
  & ({IncomingLanded{} == IntegratedRecorded{} : JudgedCodeSource} -> Empty)
  & ({CloseoutRecorded{} == IntegratedRecorded{} : JudgedCodeSource} -> Empty)
  & {select_judged_master_code(JudgedObs{True{}, st, cs, hc, ca, cp, ext, mm, hi, ia}) == IncomingLanded{} : JudgedCodeSource}
  & ({select_judged_master_code(JudgedObs{False{}, Checkpointed{}, cs, hc, ca, cp, ext, mm, hi, ia}) == IntegratedRecorded{} : JudgedCodeSource} -> Empty)
  & ({select_judged_master_code(JudgedObs{ck, st, cs, hc, ca, False{}, ext, mm, True{}, ia}) == CloseoutRecorded{} : JudgedCodeSource} -> Empty)
  & ({select_judged_master_code(JudgedObs{ck, st, cs, hc, ca, cp, True{}, False{}, hi, ia}) == CloseoutRecorded{} : JudgedCodeSource} -> Empty)

def inv_xtcnng_judged_code_non_regression(ck, st, cs, hc, ca, cp, ext, mm, hi, ia):
  (
    incoming_ne_closeout,
    (
      incoming_ne_integrated,
      (
        closeout_ne_integrated,
        (
          checkpoint_always_judges_incoming(st, cs, hc, ca, cp, ext, mm, hi, ia),
          (
            checkpointed_final_never_integrated_recorded(cs, hc, ca, cp, ext, mm, hi, ia),
            (
              stale_closeout_never_selected_any_status(ck, st, cs, hc, ca, ext, mm, ia),
              external_memory_mismatch_never_selects_closeout(ck, st, cs, hc, ca, cp, hi, ia)
            )
          )
        )
      )
    )
  )

# ====================================================================
# CLAIM 2 (INV-XTCNNG): Per-leg monotonicity & partial-landing tip containment (A3b, A3c)
# ====================================================================

law checkpoint_code_rewind_refuses:
  for hasLandedMem: Bool
  for isExt: Bool
  for isFinal: Bool
  for hasPriorMem: Bool
  for priorMemAnc: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, True{}, True{}, hasLandedMem, isExt, False{}, isFinal, True{}, hasPriorMem, False{}, priorMemAnc}
  ) == RefuseNonMonotonic{} : CheckpointTransitionAction}

def checkpoint_code_rewind_refuses(hasLandedMem, isExt, isFinal, hasPriorMem, priorMemAnc):
  {==}

law checkpoint_memory_rewind_refuses:
  for isFinal: Bool
  for hasPriorCode: Bool
  for priorCodeAnc: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, True{}, True{}, True{}, True{}, False{}, isFinal, hasPriorCode, True{}, priorCodeAnc, False{}}
  ) == RefuseNonMonotonic{} : CheckpointTransitionAction}

def checkpoint_memory_rewind_refuses(isFinal, hasPriorCode, priorCodeAnc):
  match hasPriorCode priorCodeAnc:
    case True{} False{}:
      {==}
    case True{} True{}:
      {==}
    case False{} _:
      {==}

law promotion_code_rewind_refuses:
  for hasLandedMem: Bool
  for isExt: Bool
  for samePair: Bool
  for hasPriorMem: Bool
  for priorMemAnc: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, False{}, True{}, hasLandedMem, isExt, samePair, True{}, True{}, hasPriorMem, False{}, priorMemAnc}
  ) == RefuseNonMonotonic{} : CheckpointTransitionAction}

def promotion_code_rewind_refuses(hasLandedMem, isExt, samePair, hasPriorMem, priorMemAnc):
  {==}

law promotion_memory_rewind_refuses:
  for samePair: Bool
  for hasPriorCode: Bool
  for priorCodeAnc: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, False{}, True{}, True{}, True{}, samePair, True{}, hasPriorCode, True{}, priorCodeAnc, False{}}
  ) == RefuseNonMonotonic{} : CheckpointTransitionAction}

def promotion_memory_rewind_refuses(samePair, hasPriorCode, priorCodeAnc):
  match hasPriorCode priorCodeAnc:
    case True{} False{}:
      {==}
    case True{} True{}:
      {==}
    case False{} _:
      {==}

law monotonic_checkpoint_advance_proceeds:
  for hasLandedMem: Bool
  for isExt: Bool
  for isFinal: Bool
  for hasPriorCode: Bool
  for hasPriorMem: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, True{}, True{}, hasLandedMem, isExt, False{}, isFinal, hasPriorCode, hasPriorMem, True{}, True{}}
  ) == Proceed{} : CheckpointTransitionAction}

def monotonic_checkpoint_advance_proceeds(hasLandedMem, isExt, isFinal, hasPriorCode, hasPriorMem):
  match hasLandedMem isExt hasPriorCode hasPriorMem:
    case True{} True{} True{} True{}:
      {==}
    case True{} True{} True{} False{}:
      {==}
    case True{} True{} False{} True{}:
      {==}
    case True{} True{} False{} False{}:
      {==}
    case True{} False{} True{} _:
      {==}
    case True{} False{} False{} _:
      {==}
    case False{} True{} True{} True{}:
      {==}
    case False{} True{} True{} False{}:
      {==}
    case False{} True{} False{} True{}:
      {==}
    case False{} True{} False{} False{}:
      {==}
    case False{} False{} True{} _:
      {==}
    case False{} False{} False{} _:
      {==}

law same_pair_repeat_is_idempotent_and_final_promotes:
  for +hasLandedMem: Bool
  for +isExt: Bool
  for +isFinal: Bool
  for +hasPriorCode: Bool
  for +hasPriorMem: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, True{}, True{}, hasLandedMem, isExt, True{}, isFinal, hasPriorCode, hasPriorMem, True{}, True{}}
  ) == AlreadyRecordedCheckpointed{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, False{}, True{}, hasLandedMem, isExt, True{}, True{}, hasPriorCode, hasPriorMem, True{}, True{}}
  ) == Proceed{} : CheckpointTransitionAction}

def same_pair_repeat_is_idempotent_and_final_promotes(hasLandedMem, isExt, isFinal, hasPriorCode, hasPriorMem):
  match hasLandedMem isExt hasPriorCode hasPriorMem:
    case True{} True{} True{} True{}:
      ({==}, {==})
    case True{} True{} True{} False{}:
      ({==}, {==})
    case True{} True{} False{} True{}:
      ({==}, {==})
    case True{} True{} False{} False{}:
      ({==}, {==})
    case True{} False{} True{} _:
      ({==}, {==})
    case True{} False{} False{} _:
      ({==}, {==})
    case False{} True{} True{} True{}:
      ({==}, {==})
    case False{} True{} True{} False{}:
      ({==}, {==})
    case False{} True{} False{} True{}:
      ({==}, {==})
    case False{} True{} False{} False{}:
      ({==}, {==})
    case False{} False{} True{} _:
      ({==}, {==})
    case False{} False{} False{} _:
      ({==}, {==})

law tip_write_containment:
  {select_partial_landing_tip(True{}) == WorkBranchTip{} : TipContainmentSource}
  & {select_partial_landing_tip(False{}) == LandedCommit{} : TipContainmentSource}

def tip_write_containment():
  ({==}, {==})

law uncontained_code_tip_row_rejected:
  for codeTipMatchesRowTip: Bool
  for memTipMatchesRowTip: Bool
  for memTipMatchesRowCommit: Bool
  for isExt: Bool
  for rowMemContained: Bool
  {partial_landing_row_acknowledges_tips(
    RowObs{codeTipMatchesRowTip, memTipMatchesRowTip, False{}, memTipMatchesRowCommit, isExt, False{}, rowMemContained}
  ) == False{} : Bool}

def uncontained_code_tip_row_rejected(codeTipMatchesRowTip, memTipMatchesRowTip, memTipMatchesRowCommit, isExt, rowMemContained):
  match codeTipMatchesRowTip:
    case True{}:
      {==}
    case False{}:
      {==}

law uncontained_external_memory_tip_row_rejected:
  for codeTipMatchesRowTip: Bool
  for memTipMatchesRowTip: Bool
  for codeTipMatchesRowCommit: Bool
  for rowCodeContained: Bool
  {partial_landing_row_acknowledges_tips(
    RowObs{codeTipMatchesRowTip, memTipMatchesRowTip, codeTipMatchesRowCommit, False{}, True{}, rowCodeContained, False{}}
  ) == False{} : Bool}

def uncontained_external_memory_tip_row_rejected(codeTipMatchesRowTip, memTipMatchesRowTip, codeTipMatchesRowCommit, rowCodeContained):
  match codeTipMatchesRowTip memTipMatchesRowTip codeTipMatchesRowCommit rowCodeContained:
    case True{} True{} True{} True{}:
      {==}
    case True{} True{} True{} False{}:
      {==}
    case True{} True{} False{} True{}:
      {==}
    case True{} True{} False{} False{}:
      {==}
    case True{} False{} True{} True{}:
      {==}
    case True{} False{} True{} False{}:
      {==}
    case True{} False{} False{} True{}:
      {==}
    case True{} False{} False{} False{}:
      {==}
    case False{} _ True{} _:
      {==}
    case False{} _ False{} _:
      {==}

# Claim 2 top-level theorem
law inv_xtcnng_monotonicity_and_tip_containment:
  for +hasLandedMem: Bool
  for +isExt: Bool
  for +samePair: Bool
  for +isFinal: Bool
  for +hasPriorCode: Bool
  for +hasPriorMem: Bool
  for +priorCodeAnc: Bool
  for +priorMemAnc: Bool
  for +codeTipMatchesRowTip: Bool
  for +memTipMatchesRowTip: Bool
  for +codeTipMatchesRowCommit: Bool
  for +memTipMatchesRowCommit: Bool
  for +rowCodeContained: Bool
  for +rowMemContained: Bool
  ({RefuseNonMonotonic{} == Proceed{} : CheckpointTransitionAction} -> Empty)
  & ({WorkBranchTip{} == LandedCommit{} : TipContainmentSource} -> Empty)
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Checkpointed{}, True{}, True{}, hasLandedMem, isExt, False{}, isFinal, True{}, hasPriorMem, False{}, priorMemAnc}
    ) == RefuseNonMonotonic{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Checkpointed{}, True{}, True{}, True{}, True{}, False{}, isFinal, hasPriorCode, True{}, priorCodeAnc, False{}}
    ) == RefuseNonMonotonic{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Checkpointed{}, False{}, True{}, hasLandedMem, isExt, samePair, True{}, True{}, hasPriorMem, False{}, priorMemAnc}
    ) == RefuseNonMonotonic{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Checkpointed{}, False{}, True{}, True{}, True{}, samePair, True{}, hasPriorCode, True{}, priorCodeAnc, False{}}
    ) == RefuseNonMonotonic{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Checkpointed{}, True{}, True{}, hasLandedMem, isExt, False{}, isFinal, hasPriorCode, hasPriorMem, True{}, True{}}
    ) == Proceed{} : CheckpointTransitionAction}
  & {select_partial_landing_tip(True{}) == WorkBranchTip{} : TipContainmentSource}
  & {select_partial_landing_tip(False{}) == LandedCommit{} : TipContainmentSource}
  & {partial_landing_row_acknowledges_tips(
      RowObs{codeTipMatchesRowTip, memTipMatchesRowTip, False{}, memTipMatchesRowCommit, isExt, False{}, rowMemContained}
    ) == False{} : Bool}
  & {partial_landing_row_acknowledges_tips(
      RowObs{codeTipMatchesRowTip, memTipMatchesRowTip, codeTipMatchesRowCommit, False{}, True{}, rowCodeContained, False{}}
    ) == False{} : Bool}

def inv_xtcnng_monotonicity_and_tip_containment(
  hasLandedMem, isExt, samePair, isFinal, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc,
  codeTipMatchesRowTip, memTipMatchesRowTip, codeTipMatchesRowCommit, memTipMatchesRowCommit,
  rowCodeContained, rowMemContained
):
  (
    refuse_non_monotonic_ne_proceed,
    (
      work_tip_ne_landed_commit,
      (
        checkpoint_code_rewind_refuses(hasLandedMem, isExt, isFinal, hasPriorMem, priorMemAnc),
        (
          checkpoint_memory_rewind_refuses(isFinal, hasPriorCode, priorCodeAnc),
          (
            promotion_code_rewind_refuses(hasLandedMem, isExt, samePair, hasPriorMem, priorMemAnc),
            (
              promotion_memory_rewind_refuses(samePair, hasPriorCode, priorCodeAnc),
              (
                monotonic_checkpoint_advance_proceeds(hasLandedMem, isExt, isFinal, hasPriorCode, hasPriorMem),
                (
                  {==},
                  (
                    {==},
                    (
                      uncontained_code_tip_row_rejected(codeTipMatchesRowTip, memTipMatchesRowTip, memTipMatchesRowCommit, isExt, rowMemContained),
                      uncontained_external_memory_tip_row_rejected(codeTipMatchesRowTip, memTipMatchesRowTip, codeTipMatchesRowCommit, rowCodeContained)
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
# CLAIM 3 (INV-XTCNNG): Terminal guards soundness (A3d, A3e, A5)
# ====================================================================

law a3d_open_not_started_or_blocked_series_refuses_final:
  for +hasLandedMem: Bool
  for +isExt: Bool
  for +samePair: Bool
  for +hasPriorCode: Bool
  for +hasPriorMem: Bool
  for +priorCodeAnc: Bool
  for +priorMemAnc: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, NotStarted{}, False{}, True{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
  ) == RefuseMasterNotCompleted{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Blocked{}, False{}, True{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
  ) == RefuseMasterNotCompleted{} : CheckpointTransitionAction}

def a3d_open_not_started_or_blocked_series_refuses_final(hasLandedMem, isExt, samePair, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc):
  ({==}, {==})

law a3e_open_checkpointed_series_refuses_final_and_keeps_empty_query:
  for +hasLandedMem: Bool
  for +isExt: Bool
  for +samePair: Bool
  for +hasPriorCode: Bool
  for +hasPriorMem: Bool
  for +priorCodeAnc: Bool
  for +priorMemAnc: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, False{}, True{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
  ) == RefuseMasterNotCompleted{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
    RecordObs{Series{}, Checkpointed{}, False{}, False{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
  ) == AlreadyRecordedCheckpointed{} : CheckpointTransitionAction}

def a3e_open_checkpointed_series_refuses_final_and_keeps_empty_query(hasLandedMem, isExt, samePair, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc):
  ({==}, {==})

law master_final_predicate_exact:
  for +readable: Bool
  for +hasOpen: Bool
  {master_can_record_final(False{}, hasOpen) == False{} : Bool}
  & {master_can_record_final(readable, True{}) == False{} : Bool}
  & {master_can_record_final(True{}, False{}) == True{} : Bool}

def master_final_predicate_exact(readable, hasOpen):
  match readable:
    case True{}:
      ({==}, ({==}, {==}))
    case False{}:
      ({==}, ({==}, {==}))

law leaf_cannot_checkpoint_unless_completed:
  for +hasLandedCode: Bool
  for +hasLandedMem: Bool
  for +isExt: Bool
  for +samePair: Bool
  for +isFinal: Bool
  for +hasPriorCode: Bool
  for +hasPriorMem: Bool
  for +priorCodeAnc: Bool
  for +priorMemAnc: Bool
  {evaluate_checkpoint_record_transition(
    RecordObs{Leaf{}, NotStarted{}, True{}, hasLandedCode, hasLandedMem, isExt, samePair, isFinal, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
  ) == RefuseNotASeries{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
    RecordObs{Leaf{}, Checkpointed{}, True{}, hasLandedCode, hasLandedMem, isExt, samePair, isFinal, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
  ) == RefuseNotASeries{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
    RecordObs{Leaf{}, Blocked{}, True{}, hasLandedCode, hasLandedMem, isExt, samePair, isFinal, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
  ) == RefuseNotASeries{} : CheckpointTransitionAction}

def leaf_cannot_checkpoint_unless_completed(hasLandedCode, hasLandedMem, isExt, samePair, isFinal, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc):
  ({==}, ({==}, {==}))

law a5_abandon_guard_unconditional:
  for +force: Bool
  for +taskCompleted: Bool
  {evaluate_abandon_guard(AbandonObs{Series{}, Completed{}, force, taskCompleted}) == RefuseSeriesLanded{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Series{}, Checkpointed{}, force, taskCompleted}) == RefuseSeriesLanded{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Leaf{}, Completed{}, force, taskCompleted}) == RefuseLeafLanded{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Series{}, NotStarted{}, force, taskCompleted}) == AllowAbandon{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Series{}, Blocked{}, force, taskCompleted}) == AllowAbandon{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Leaf{}, NotStarted{}, force, taskCompleted}) == AllowAbandon{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Leaf{}, Checkpointed{}, force, taskCompleted}) == AllowAbandon{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Leaf{}, Blocked{}, force, taskCompleted}) == AllowAbandon{} : AbandonGuardAction}

def a5_abandon_guard_unconditional(force, taskCompleted):
  ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))

# Claim 3 top-level theorem
law inv_xtcnng_terminal_guards_soundness:
  for +hasLandedMem: Bool
  for +isExt: Bool
  for +samePair: Bool
  for +hasPriorCode: Bool
  for +hasPriorMem: Bool
  for +priorCodeAnc: Bool
  for +priorMemAnc: Bool
  for +readable: Bool
  for +hasOpen: Bool
  for +force: Bool
  for +taskCompleted: Bool
  ({RefuseMasterNotCompleted{} == Proceed{} : CheckpointTransitionAction} -> Empty)
  & ({RefuseMasterNotCompleted{} == AlreadyRecordedCheckpointed{} : CheckpointTransitionAction} -> Empty)
  & ({AllowAbandon{} == RefuseSeriesLanded{} : AbandonGuardAction} -> Empty)
  & ({AllowAbandon{} == RefuseLeafLanded{} : AbandonGuardAction} -> Empty)
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, NotStarted{}, False{}, True{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
    ) == RefuseMasterNotCompleted{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Blocked{}, False{}, True{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
    ) == RefuseMasterNotCompleted{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Checkpointed{}, False{}, True{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
    ) == RefuseMasterNotCompleted{} : CheckpointTransitionAction}
  & {evaluate_checkpoint_record_transition(
      RecordObs{Series{}, Checkpointed{}, False{}, False{}, hasLandedMem, isExt, samePair, False{}, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc}
    ) == AlreadyRecordedCheckpointed{} : CheckpointTransitionAction}
  & {master_can_record_final(False{}, hasOpen) == False{} : Bool}
  & {master_can_record_final(readable, True{}) == False{} : Bool}
  & {master_can_record_final(True{}, False{}) == True{} : Bool}
  & {evaluate_abandon_guard(AbandonObs{Series{}, Completed{}, force, taskCompleted}) == RefuseSeriesLanded{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Series{}, Checkpointed{}, force, taskCompleted}) == RefuseSeriesLanded{} : AbandonGuardAction}
  & {evaluate_abandon_guard(AbandonObs{Leaf{}, Completed{}, force, taskCompleted}) == RefuseLeafLanded{} : AbandonGuardAction}

def inv_xtcnng_terminal_guards_soundness(
  hasLandedMem, isExt, samePair, hasPriorCode, hasPriorMem, priorCodeAnc, priorMemAnc,
  readable, hasOpen, force, taskCompleted
):
  match readable:
    case True{}:
      (
        refuse_master_ne_proceed,
        (
          refuse_master_ne_already_checkpointed,
          (
            allow_abandon_ne_refuse_series,
            (
              allow_abandon_ne_refuse_leaf,
              ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))))
            )
          )
        )
      )
    case False{}:
      (
        refuse_master_ne_proceed,
        (
          refuse_master_ne_already_checkpointed,
          (
            allow_abandon_ne_refuse_series,
            (
              allow_abandon_ne_refuse_leaf,
              ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))))))
            )
          )
        )
      )

# ====================================================================
# CLAIM 4 (INV-XTCNNG): Debt & sidecar clearing and post-checkpoint guidance (A2, A4)
# ====================================================================

law sidecar_match_requires_integrated_commit_and_completed:
  for +st: IntegrationState
  for +hi: Bool
  for +cm: Bool
  for +mm: Bool
  {sidecar_matches_contract_landing(DebtSidecarObs{st, False{}, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{NotStarted{}, hi, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Checkpointed{}, hi, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Blocked{}, hi, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Completed{}, True{}, True{}, True{}}) == True{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Completed{}, True{}, False{}, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Completed{}, True{}, cm, False{}}) == False{} : Bool}

def sidecar_match_requires_integrated_commit_and_completed(st, hi, cm, mm):
  match st hi cm:
    case Completed{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Completed{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Completed{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Completed{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case NotStarted{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case NotStarted{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case NotStarted{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case NotStarted{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Checkpointed{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Checkpointed{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Checkpointed{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Checkpointed{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Blocked{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Blocked{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Blocked{} False{} True{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))
    case Blocked{} False{} False{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, ({==}, {==}))))))

law retirement_fallback_requires_completed_and_integrated:
  for +st: IntegrationState
  for +hi: Bool
  for +hs: Bool
  {retirement_allows_contract_stale_entries_fallback(st, False{}, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(NotStarted{}, hi, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(Checkpointed{}, hi, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(Blocked{}, hi, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(Completed{}, True{}, True{}) == True{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(Completed{}, True{}, False{}) == False{} : Bool}

def retirement_fallback_requires_completed_and_integrated(st, hi, hs):
  match st:
    case Completed{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case NotStarted{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case Checkpointed{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))
    case Blocked{}:
      ({==}, ({==}, ({==}, ({==}, ({==}, {==})))))

law guidance_implies_carryover:
  for +st: IntegrationState
  for +cs: CloseoutState
  for +hc: Bool
  for +adv: Bool
  for e: {evaluate_checkpoint_guidance(GuidanceObs{st, cs, hc, adv}) == IntegrationPending{} : GuidanceCheckpointRoute}
  {select_carryover_commit_source(GuidanceObs{st, cs, hc, adv}) == CloseoutPair{} : CarryoverCommitSource}

def guidance_implies_carryover(st, cs, hc, adv, e):
  match st cs hc adv:
    case Checkpointed{} CloseoutCompleted{} True{} True{}:
      {==}
    case Checkpointed{} CloseoutCompleted{} True{} False{}:
      Empty.absurd({IntegratedOrCloseout{} == CloseoutPair{} : CarryoverCommitSource}, integration_pending_ne_keep_working(Equal.sym(GuidanceCheckpointRoute, KeepWorking{}, IntegrationPending{}, e)))
    case Checkpointed{} CloseoutCompleted{} False{} _:
      Empty.absurd({IntegratedOrCloseout{} == CloseoutPair{} : CarryoverCommitSource}, integration_pending_ne_keep_working(Equal.sym(GuidanceCheckpointRoute, KeepWorking{}, IntegrationPending{}, e)))
    case Checkpointed{} CloseoutNotStarted{} _ _:
      Empty.absurd({IntegratedOrCloseout{} == CloseoutPair{} : CarryoverCommitSource}, integration_pending_ne_keep_working(Equal.sym(GuidanceCheckpointRoute, KeepWorking{}, IntegrationPending{}, e)))
    case NotStarted{} _ _ _:
      Empty.absurd({IntegratedOrCloseout{} == CloseoutPair{} : CarryoverCommitSource}, integration_pending_ne_keep_working(Equal.sym(GuidanceCheckpointRoute, KeepWorking{}, IntegrationPending{}, e)))
    case Completed{} _ _ _:
      Empty.absurd({IntegratedOrCloseout{} == CloseoutPair{} : CarryoverCommitSource}, integration_pending_ne_keep_working(Equal.sym(GuidanceCheckpointRoute, KeepWorking{}, IntegrationPending{}, e)))
    case Blocked{} _ _ _:
      Empty.absurd({IntegratedOrCloseout{} == CloseoutPair{} : CarryoverCommitSource}, integration_pending_ne_keep_working(Equal.sym(GuidanceCheckpointRoute, KeepWorking{}, IntegrationPending{}, e)))

law carryover_implies_guidance:
  for +st: IntegrationState
  for +cs: CloseoutState
  for +hc: Bool
  for +adv: Bool
  for e: {select_carryover_commit_source(GuidanceObs{st, cs, hc, adv}) == CloseoutPair{} : CarryoverCommitSource}
  {evaluate_checkpoint_guidance(GuidanceObs{st, cs, hc, adv}) == IntegrationPending{} : GuidanceCheckpointRoute}

def carryover_implies_guidance(st, cs, hc, adv, e):
  match st cs hc adv:
    case Checkpointed{} CloseoutCompleted{} True{} True{}:
      {==}
    case Checkpointed{} CloseoutCompleted{} True{} False{}:
      Empty.absurd({KeepWorking{} == IntegrationPending{} : GuidanceCheckpointRoute}, closeout_pair_ne_integrated_or_closeout(Equal.sym(CarryoverCommitSource, IntegratedOrCloseout{}, CloseoutPair{}, e)))
    case Checkpointed{} CloseoutCompleted{} False{} _:
      Empty.absurd({KeepWorking{} == IntegrationPending{} : GuidanceCheckpointRoute}, closeout_pair_ne_integrated_or_closeout(Equal.sym(CarryoverCommitSource, IntegratedOrCloseout{}, CloseoutPair{}, e)))
    case Checkpointed{} CloseoutNotStarted{} _ _:
      Empty.absurd({KeepWorking{} == IntegrationPending{} : GuidanceCheckpointRoute}, closeout_pair_ne_integrated_or_closeout(Equal.sym(CarryoverCommitSource, IntegratedOrCloseout{}, CloseoutPair{}, e)))
    case NotStarted{} _ _ _:
      Empty.absurd({KeepWorking{} == IntegrationPending{} : GuidanceCheckpointRoute}, closeout_pair_ne_integrated_or_closeout(Equal.sym(CarryoverCommitSource, IntegratedOrCloseout{}, CloseoutPair{}, e)))
    case Completed{} _ _ _:
      Empty.absurd({KeepWorking{} == IntegrationPending{} : GuidanceCheckpointRoute}, closeout_pair_ne_integrated_or_closeout(Equal.sym(CarryoverCommitSource, IntegratedOrCloseout{}, CloseoutPair{}, e)))
    case Blocked{} _ _ _:
      Empty.absurd({KeepWorking{} == IntegrationPending{} : GuidanceCheckpointRoute}, closeout_pair_ne_integrated_or_closeout(Equal.sym(CarryoverCommitSource, IntegratedOrCloseout{}, CloseoutPair{}, e)))

law sidecar_empty_integrated_always_false:
  for st: IntegrationState
  for cm: Bool
  for mm: Bool
  {sidecar_matches_contract_landing(DebtSidecarObs{st, False{}, cm, mm}) == False{} : Bool}

def sidecar_empty_integrated_always_false(st, cm, mm):
  match st:
    case Completed{}:
      {==}
    case NotStarted{}:
      {==}
    case Checkpointed{}:
      {==}
    case Blocked{}:
      {==}

law retirement_empty_integrated_always_false:
  for st: IntegrationState
  for hs: Bool
  {retirement_allows_contract_stale_entries_fallback(st, False{}, hs) == False{} : Bool}

def retirement_empty_integrated_always_false(st, hs):
  match st:
    case Completed{}:
      {==}
    case NotStarted{}:
      {==}
    case Checkpointed{}:
      {==}
    case Blocked{}:
      {==}

# Claim 4 top-level theorem
law inv_xtcnng_debt_clearing_and_guidance:
  for +st: IntegrationState
  for +cs: CloseoutState
  for +hc: Bool
  for +adv: Bool
  for +hi: Bool
  for +cm: Bool
  for +mm: Bool
  for +hs: Bool
  ({ClearStale{} == RecordStale{} : StaleEntriesAction} -> Empty)
  & ({IntegrationPending{} == KeepWorking{} : GuidanceCheckpointRoute} -> Empty)
  & ({CloseoutPair{} == IntegratedOrCloseout{} : CarryoverCommitSource} -> Empty)
  & {evaluate_stale_entries_action(False{}) == ClearStale{} : StaleEntriesAction}
  & {evaluate_stale_entries_action(True{}) == RecordStale{} : StaleEntriesAction}
  & {sidecar_matches_contract_landing(DebtSidecarObs{st, False{}, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{NotStarted{}, hi, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Checkpointed{}, hi, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Blocked{}, hi, cm, mm}) == False{} : Bool}
  & {sidecar_matches_contract_landing(DebtSidecarObs{Completed{}, True{}, True{}, True{}}) == True{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(st, False{}, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(NotStarted{}, hi, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(Checkpointed{}, hi, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(Blocked{}, hi, hs) == False{} : Bool}
  & {retirement_allows_contract_stale_entries_fallback(Completed{}, True{}, True{}) == True{} : Bool}
  & {evaluate_checkpoint_guidance(GuidanceObs{Checkpointed{}, CloseoutCompleted{}, True{}, True{}}) == IntegrationPending{} : GuidanceCheckpointRoute}
  & {select_carryover_commit_source(GuidanceObs{Checkpointed{}, CloseoutCompleted{}, True{}, True{}}) == CloseoutPair{} : CarryoverCommitSource}
  & ({evaluate_checkpoint_guidance(GuidanceObs{st, cs, hc, adv}) == IntegrationPending{} : GuidanceCheckpointRoute}
      -> {select_carryover_commit_source(GuidanceObs{st, cs, hc, adv}) == CloseoutPair{} : CarryoverCommitSource})
  & ({select_carryover_commit_source(GuidanceObs{st, cs, hc, adv}) == CloseoutPair{} : CarryoverCommitSource}
      -> {evaluate_checkpoint_guidance(GuidanceObs{st, cs, hc, adv}) == IntegrationPending{} : GuidanceCheckpointRoute})

def inv_xtcnng_debt_clearing_and_guidance(st, cs, hc, adv, hi, cm, mm, hs):
  match hi:
    case True{}:
      (
        clear_stale_ne_record_stale,
        (
          integration_pending_ne_keep_working,
          (
            closeout_pair_ne_integrated_or_closeout,
            (
              {==},
              (
                {==},
                (
                  sidecar_empty_integrated_always_false(st, cm, mm),
                  (
                    {==},
                    (
                      {==},
                      (
                        {==},
                        (
                          {==},
                          (
                            retirement_empty_integrated_always_false(st, hs),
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
                                          e => guidance_implies_carryover(st, cs, hc, adv, e),
                                          e => carryover_implies_guidance(st, cs, hc, adv, e)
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
      )
    case False{}:
      (
        clear_stale_ne_record_stale,
        (
          integration_pending_ne_keep_working,
          (
            closeout_pair_ne_integrated_or_closeout,
            (
              {==},
              (
                {==},
                (
                  sidecar_empty_integrated_always_false(st, cm, mm),
                  (
                    {==},
                    (
                      {==},
                      (
                        {==},
                        (
                          {==},
                          (
                            retirement_empty_integrated_always_false(st, hs),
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
                                          e => guidance_implies_carryover(st, cs, hc, adv, e),
                                          e => carryover_implies_guidance(st, cs, hc, adv, e)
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
      )
