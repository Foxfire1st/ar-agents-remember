import Base

# False negative control for INV-43Q4BS (inv_43q4bs_formal_exception):
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that a valid Developer-approved FormalException produces Verified{}
# (violating strict Exception != Verified separation).

type EvidenceStatus is Data:
  Verified{}
  Stale{}
  Failed{}
  Unverified{}
  Exception{}
  Incomplete{}

type ExceptionBindingState is Data:
  BindingState{
    developerApproved: Bool,
    targetLive: Bool,
    targetRevMatch: Bool,
    assumptionKeysAndRevsMatch: Bool,
    codeScopeBlobsMatch: Bool,
    inputsComplete: Bool
  }

type BindingOutcome is Data:
  BindingValid{}
  BindingDrifted{}
  BindingIncomplete{}

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

def binding_all_match(
  targetLive: Bool,
  targetRevMatch: Bool,
  assumptionKeysAndRevsMatch: Bool,
  codeScopeBlobsMatch: Bool
) -> Bool:
  bool_and(
    bool_and(targetLive, targetRevMatch),
    bool_and(assumptionKeysAndRevsMatch, codeScopeBlobsMatch)
  )

def binding_outcome_from_match(matched: Bool) -> BindingOutcome:
  match matched:
    case True{}:
      BindingValid{}
    case False{}:
      BindingDrifted{}

def eval_exception_binding(st: ExceptionBindingState) -> BindingOutcome:
  match st:
    case BindingState{_, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}:
      match inputsComplete:
        case False{}:
          BindingIncomplete{}
        case True{}:
          binding_outcome_from_match(
            binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch)
          )

def read_status_from_binding(b: BindingOutcome) -> EvidenceStatus:
  match b:
    case BindingIncomplete{}:
      Incomplete{}
    case BindingValid{}:
      Exception{}
    case BindingDrifted{}:
      Stale{}

def eval_exception_read_status(st: ExceptionBindingState) -> EvidenceStatus:
  read_status_from_binding(eval_exception_binding(st))

# Deliberately FALSE theorem: a valid FormalException returns Exception{}, NEVER Verified{}.
law false_control_valid_exception_returns_verified:
  {eval_exception_read_status(
    BindingState{True{}, True{}, True{}, True{}, True{}, True{}}
  ) == Verified{} : EvidenceStatus}

def false_control_valid_exception_returns_verified():
  {==}
