import Base

# False negative control for sync_activation_policy (FAM-1SEJYW):
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that an already-committed memory merge carrying conflict markers
# (or tracked memory.md) is admitted as AdmitCompleted{}, violating B3 adopted-merge
# validation soundness.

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

# Deliberately FALSE theorem: an already-committed memory merge carrying conflict
# markers MUST return RefuseMemoryConflictMarkers{}, NEVER AdmitCompleted{}.
law false_control_memory_merge_with_conflict_markers_admits:
  {evaluate_adopted_merge_admission(
    AdoptedObs{Memory{}, Merge{}, True{}, True{}, False{}, True{}, True{}, False{}}
  ) == AdmitCompleted{} : AdoptedMergeAdmission}

def false_control_memory_merge_with_conflict_markers_admits():
  {==}
