import Base

# Formalization of INV-FTW901 (rev 2):
# A debt-only LandingGateVerdict (stale entries and/or verifiable master-end stale
# documents) permits recording final master landing debt only after the independent
# validator hard veto, both code and external-memory target reachability checks,
# and the independent landed-chain check pass.
#
# Conditions:
# 1. Validator failures (LandingGateOutcome.hard_refusal) remain an independent hard
#    veto that never classifies as post-landing debt.
# 2. Both code and external-memory target reachability checks and independent
#    landed_chain_refusal must pass before post-landing debt is accepted.
# 3. A validator, reachability, or chain refusal takes precedence over stale-entry
#    or stale-document debt in both dry run and apply.
# Exclusions:
# - No mixed-finding waiver, unverifiable-debt waiver, pre-merge integrate exception,
#   or converted-leaf exception is introduced.
#
# Realized by:
# - mcp/src/agents_remember/worktrees/modules/record_landing.py
#     (_reachability_refusal, _evaluate_knowledge_gate,
#      _master_recorded_evaluation, _master_chain_or_conversion_refusal,
#      _record_preconditions, record_landing_result)

# ---- Core landing-gate input and outcome types ----

type LandingGateInput is Data:
  GateInput{
    isDebtOnly: Bool,
    validatorPassed: Bool,
    codeReachable: Bool,
    memoryReachable: Bool,
    chainProofPassed: Bool,
    isDryRun: Bool
  }

type LandingDebtOutcome is Data:
  PermitDebtRecord{}
  HardRefusal{}

# Ordered refusal stages mirroring record_landing.py control flow:
# 1. _reachability_refusal: code target reachability, then memory target reachability
# 2. _master_recorded_evaluation: independent validator hard_refusal veto,
#    then non-debt / mixed / unverifiable LandingGateVerdict refusal
# 3. _master_chain_or_conversion_refusal: independent landed_chain_refusal proof
# 4. Admitted debt-only master final landing
type RefusalStage is Data:
  ReachabilityCodeRefusal{}
  ReachabilityMemoryRefusal{}
  ValidatorHardVeto{}
  NonDebtVerdictRefusal{}
  ChainProofRefusal{}
  AdmittedDebtRecord{}

# Contract scope distinguishing external converted final master from converted leaf
# (_evaluate_knowledge_gate dispatches contract.kind == "leaf" to _leaf_pair_recorded_refusal)
type ContractScope is Data:
  MasterFinal{}
  ConvertedLeaf{}

# Non-clean verdict classifications mirroring LandingGateVerdict.is_debt_only
type NonCleanVerdictKind is Data:
  DebtOnly{}
  MixedFindings{}
  UnverifiableDebt{}
  UncomputableDebt{}

# ---- Boolean and verdict helpers ----

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

def verdict_is_debt_only(vk: NonCleanVerdictKind) -> Bool:
  match vk:
    case DebtOnly{}:
      True{}
    case MixedFindings{}:
      False{}
    case UnverifiableDebt{}:
      False{}
    case UncomputableDebt{}:
      False{}

def debt_conjunction(inp: LandingGateInput) -> Bool:
  match inp:
    case GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, _}:
      bool_and(
        isDebtOnly,
        bool_and(
          validatorPassed,
          bool_and(
            codeReachable,
            bool_and(memoryReachable, chainProofPassed)
          )
        )
      )

# ---- Exact record_landing.py pipeline evaluators ----

# Mirrors _record_preconditions -> _reachability_refusal -> _master_recorded_evaluation
# -> _master_chain_or_conversion_refusal for a non-clean final master verdict.
# Parameters are ordered in exact runtime check order.
def eval_preconditions_stage(
  codeReachable: Bool,
  memoryReachable: Bool,
  validatorPassed: Bool,
  isDebtOnly: Bool,
  chainProofPassed: Bool
) -> RefusalStage:
  match codeReachable:
    case False{}:
      ReachabilityCodeRefusal{}
    case True{}:
      match memoryReachable:
        case False{}:
          ReachabilityMemoryRefusal{}
        case True{}:
          match validatorPassed:
            case False{}:
              ValidatorHardVeto{}
            case True{}:
              match isDebtOnly:
                case False{}:
                  NonDebtVerdictRefusal{}
                case True{}:
                  match chainProofPassed:
                    case False{}:
                      ChainProofRefusal{}
                    case True{}:
                      AdmittedDebtRecord{}

def eval_refusal_stage(inp: LandingGateInput) -> RefusalStage:
  match inp:
    case GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}:
      match isDryRun:
        case True{}:
          eval_preconditions_stage(
            codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed
          )
        case False{}:
          eval_preconditions_stage(
            codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed
          )

# Mirrors record_landing_result branching on args.dry_run AFTER _record_preconditions:
# any refusal returns immediately in both dry-run and apply; admitted debt permits
# dry-run reporting ("would-record") and apply staging ("recorded") identically.
def outcome_from_stage(st: RefusalStage, isDryRun: Bool) -> LandingDebtOutcome:
  match st:
    case AdmittedDebtRecord{}:
      match isDryRun:
        case True{}:
          PermitDebtRecord{}
        case False{}:
          PermitDebtRecord{}
    case _:
      match isDryRun:
        case True{}:
          HardRefusal{}
        case False{}:
          HardRefusal{}

def eval_landing_debt_gate(inp: LandingGateInput) -> LandingDebtOutcome:
  match inp:
    case GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}:
      outcome_from_stage(
        eval_preconditions_stage(
          codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed
        ),
        isDryRun
      )

# Mirrors _evaluate_knowledge_gate dispatching leaf contracts to _leaf_pair_recorded_refusal
# (converted leaves never enter master post-landing debt admission).
def eval_scoped_landing_debt(scope: ContractScope, inp: LandingGateInput) -> LandingDebtOutcome:
  match scope:
    case MasterFinal{}:
      eval_landing_debt_gate(inp)
    case ConvertedLeaf{}:
      HardRefusal{}

# ---- Constructor disjointness helpers (no opaque stubs) ----

def is_permit_type(o: LandingDebtOutcome) -> Type:
  match o:
    case PermitDebtRecord{}:
      Unit
    case HardRefusal{}:
      Empty

def is_true_type(b: Bool) -> Type:
  match b:
    case True{}:
      Unit
    case False{}:
      Empty

def absurd(A: Type, e: Empty) -> A:
  match e:

law permit_ne_refusal:
  for e: {PermitDebtRecord{} == HardRefusal{} : LandingDebtOutcome}
  Empty

def permit_ne_refusal(e):
  %e : is_permit_type(_)
  Unit{}

law refusal_ne_permit:
  for e: {HardRefusal{} == PermitDebtRecord{} : LandingDebtOutcome}
  Empty

def refusal_ne_permit(e):
  permit_ne_refusal(Equal.sym(LandingDebtOutcome, HardRefusal{}, PermitDebtRecord{}, e))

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

# ---- Pillar 1: Exact conjunction necessity & sufficiency ----

law conjunction_implies_permit_aux:
  for +isDebtOnly: Bool
  for +validatorPassed: Bool
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  for h: {debt_conjunction(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == True{} : Bool}
  {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == PermitDebtRecord{} : LandingDebtOutcome}

def conjunction_implies_permit_aux(
  isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun, h
):
  match isDebtOnly validatorPassed codeReachable memoryReachable chainProofPassed isDryRun:
    case True{} True{} True{} True{} True{} True{}:
      {==}
    case True{} True{} True{} True{} True{} False{}:
      {==}
    case True{} True{} True{} True{} False{} _:
      absurd({eval_landing_debt_gate(GateInput{True{}, True{}, True{}, True{}, False{}, isDryRun}) == PermitDebtRecord{} : LandingDebtOutcome}, false_ne_true(h))
    case True{} True{} True{} False{} _ _:
      absurd({eval_landing_debt_gate(GateInput{True{}, True{}, True{}, False{}, chainProofPassed, isDryRun}) == PermitDebtRecord{} : LandingDebtOutcome}, false_ne_true(h))
    case True{} True{} False{} _ _ _:
      absurd({eval_landing_debt_gate(GateInput{True{}, True{}, False{}, memoryReachable, chainProofPassed, isDryRun}) == PermitDebtRecord{} : LandingDebtOutcome}, false_ne_true(h))
    case True{} False{} _ _ _ _:
      absurd({eval_landing_debt_gate(GateInput{True{}, False{}, codeReachable, memoryReachable, chainProofPassed, isDryRun}) == PermitDebtRecord{} : LandingDebtOutcome}, false_ne_true(h))
    case False{} _ _ _ _ _:
      absurd({eval_landing_debt_gate(GateInput{False{}, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}) == PermitDebtRecord{} : LandingDebtOutcome}, false_ne_true(h))

law conjunction_implies_permit:
  for +inp: LandingGateInput
  for h: {debt_conjunction(inp) == True{} : Bool}
  {eval_landing_debt_gate(inp) == PermitDebtRecord{} : LandingDebtOutcome}

def conjunction_implies_permit(inp, h):
  match inp:
    case GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}:
      conjunction_implies_permit_aux(
        isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun, h
      )

law permit_implies_conjunction_ordered:
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +validatorPassed: Bool
  for +isDebtOnly: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  for h: {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == PermitDebtRecord{} : LandingDebtOutcome}
  {debt_conjunction(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == True{} : Bool}

def permit_implies_conjunction_ordered(
  codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed, isDryRun, h
):
  match codeReachable memoryReachable validatorPassed isDebtOnly chainProofPassed isDryRun:
    case True{} True{} True{} True{} True{} True{}:
      {==}
    case True{} True{} True{} True{} True{} False{}:
      {==}
    case True{} True{} True{} True{} False{} True{}:
      absurd({debt_conjunction(GateInput{True{}, True{}, True{}, True{}, False{}, True{}}) == True{} : Bool}, refusal_ne_permit(h))
    case True{} True{} True{} True{} False{} False{}:
      absurd({debt_conjunction(GateInput{True{}, True{}, True{}, True{}, False{}, False{}}) == True{} : Bool}, refusal_ne_permit(h))
    case True{} True{} True{} False{} _ True{}:
      absurd({debt_conjunction(GateInput{False{}, True{}, True{}, True{}, chainProofPassed, True{}}) == True{} : Bool}, refusal_ne_permit(h))
    case True{} True{} True{} False{} _ False{}:
      absurd({debt_conjunction(GateInput{False{}, True{}, True{}, True{}, chainProofPassed, False{}}) == True{} : Bool}, refusal_ne_permit(h))
    case True{} True{} False{} _ _ True{}:
      absurd({debt_conjunction(GateInput{isDebtOnly, False{}, True{}, True{}, chainProofPassed, True{}}) == True{} : Bool}, refusal_ne_permit(h))
    case True{} True{} False{} _ _ False{}:
      absurd({debt_conjunction(GateInput{isDebtOnly, False{}, True{}, True{}, chainProofPassed, False{}}) == True{} : Bool}, refusal_ne_permit(h))
    case True{} False{} _ _ _ True{}:
      absurd({debt_conjunction(GateInput{isDebtOnly, validatorPassed, True{}, False{}, chainProofPassed, True{}}) == True{} : Bool}, refusal_ne_permit(h))
    case True{} False{} _ _ _ False{}:
      absurd({debt_conjunction(GateInput{isDebtOnly, validatorPassed, True{}, False{}, chainProofPassed, False{}}) == True{} : Bool}, refusal_ne_permit(h))
    case False{} _ _ _ _ True{}:
      absurd({debt_conjunction(GateInput{isDebtOnly, validatorPassed, False{}, memoryReachable, chainProofPassed, True{}}) == True{} : Bool}, refusal_ne_permit(h))
    case False{} _ _ _ _ False{}:
      absurd({debt_conjunction(GateInput{isDebtOnly, validatorPassed, False{}, memoryReachable, chainProofPassed, False{}}) == True{} : Bool}, refusal_ne_permit(h))

law permit_implies_conjunction:
  for +inp: LandingGateInput
  for h: {eval_landing_debt_gate(inp) == PermitDebtRecord{} : LandingDebtOutcome}
  {debt_conjunction(inp) == True{} : Bool}

def permit_implies_conjunction(inp, h):
  match inp:
    case GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}:
      permit_implies_conjunction_ordered(
        codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed, isDryRun, h
      )

law not_conjunction_implies_refusal_ordered:
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +validatorPassed: Bool
  for +isDebtOnly: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  for h: {debt_conjunction(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == False{} : Bool}
  {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}

def not_conjunction_implies_refusal_ordered(
  codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed, isDryRun, h
):
  match codeReachable memoryReachable validatorPassed isDebtOnly chainProofPassed isDryRun:
    case True{} True{} True{} True{} True{} _:
      absurd({eval_landing_debt_gate(GateInput{True{}, True{}, True{}, True{}, True{}, isDryRun}) == HardRefusal{} : LandingDebtOutcome}, true_ne_false(h))
    case True{} True{} True{} True{} False{} True{}:
      {==}
    case True{} True{} True{} True{} False{} False{}:
      {==}
    case True{} True{} True{} False{} _ True{}:
      {==}
    case True{} True{} True{} False{} _ False{}:
      {==}
    case True{} True{} False{} _ _ True{}:
      {==}
    case True{} True{} False{} _ _ False{}:
      {==}
    case True{} False{} _ _ _ True{}:
      {==}
    case True{} False{} _ _ _ False{}:
      {==}
    case False{} _ _ _ _ True{}:
      {==}
    case False{} _ _ _ _ False{}:
      {==}

law not_conjunction_implies_refusal:
  for +inp: LandingGateInput
  for h: {debt_conjunction(inp) == False{} : Bool}
  {eval_landing_debt_gate(inp) == HardRefusal{} : LandingDebtOutcome}

def not_conjunction_implies_refusal(inp, h):
  match inp:
    case GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}:
      not_conjunction_implies_refusal_ordered(
        codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed, isDryRun, h
      )

law refusal_implies_not_conjunction_aux:
  for +isDebtOnly: Bool
  for +validatorPassed: Bool
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  for h: {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}
  {debt_conjunction(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == False{} : Bool}

def refusal_implies_not_conjunction_aux(
  isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun, h
):
  match isDebtOnly validatorPassed codeReachable memoryReachable chainProofPassed isDryRun:
    case True{} True{} True{} True{} True{} True{}:
      absurd({debt_conjunction(GateInput{True{}, True{}, True{}, True{}, True{}, True{}}) == False{} : Bool}, permit_ne_refusal(h))
    case True{} True{} True{} True{} True{} False{}:
      absurd({debt_conjunction(GateInput{True{}, True{}, True{}, True{}, True{}, False{}}) == False{} : Bool}, permit_ne_refusal(h))
    case True{} True{} True{} True{} False{} _:
      {==}
    case True{} True{} True{} False{} _ _:
      {==}
    case True{} True{} False{} _ _ _:
      {==}
    case True{} False{} _ _ _ _:
      {==}
    case False{} _ _ _ _ _:
      {==}

law refusal_implies_not_conjunction:
  for +inp: LandingGateInput
  for h: {eval_landing_debt_gate(inp) == HardRefusal{} : LandingDebtOutcome}
  {debt_conjunction(inp) == False{} : Bool}

def refusal_implies_not_conjunction(inp, h):
  match inp:
    case GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}:
      refusal_implies_not_conjunction_aux(
        isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun, h
      )

law permit_extracts_all_five_clauses_ordered:
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +validatorPassed: Bool
  for +isDebtOnly: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  for h: {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == PermitDebtRecord{} : LandingDebtOutcome}
  {isDebtOnly == True{} : Bool}
  & (
    {validatorPassed == True{} : Bool}
    & (
      {codeReachable == True{} : Bool}
      & (
        {memoryReachable == True{} : Bool}
        & {chainProofPassed == True{} : Bool}
      )
    )
  )

def permit_extracts_all_five_clauses_ordered(
  codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed, isDryRun, h
):
  match codeReachable memoryReachable validatorPassed isDebtOnly chainProofPassed isDryRun:
    case True{} True{} True{} True{} True{} True{}:
      ({==}, ({==}, ({==}, ({==}, {==}))))
    case True{} True{} True{} True{} True{} False{}:
      ({==}, ({==}, ({==}, ({==}, {==}))))
    case True{} True{} True{} True{} False{} True{}:
      absurd(
        {True{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & {False{} == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case True{} True{} True{} True{} False{} False{}:
      absurd(
        {True{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & {False{} == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case True{} True{} True{} False{} _ True{}:
      absurd(
        {False{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case True{} True{} True{} False{} _ False{}:
      absurd(
        {False{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case True{} True{} False{} _ _ True{}:
      absurd(
        {isDebtOnly == True{} : Bool} & ({False{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case True{} True{} False{} _ _ False{}:
      absurd(
        {isDebtOnly == True{} : Bool} & ({False{} == True{} : Bool} & ({True{} == True{} : Bool} & ({True{} == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case True{} False{} _ _ _ True{}:
      absurd(
        {isDebtOnly == True{} : Bool} & ({validatorPassed == True{} : Bool} & ({True{} == True{} : Bool} & ({False{} == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case True{} False{} _ _ _ False{}:
      absurd(
        {isDebtOnly == True{} : Bool} & ({validatorPassed == True{} : Bool} & ({True{} == True{} : Bool} & ({False{} == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case False{} _ _ _ _ True{}:
      absurd(
        {isDebtOnly == True{} : Bool} & ({validatorPassed == True{} : Bool} & ({False{} == True{} : Bool} & ({memoryReachable == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )
    case False{} _ _ _ _ False{}:
      absurd(
        {isDebtOnly == True{} : Bool} & ({validatorPassed == True{} : Bool} & ({False{} == True{} : Bool} & ({memoryReachable == True{} : Bool} & {chainProofPassed == True{} : Bool}))),
        refusal_ne_permit(h)
      )

law permit_extracts_all_five_clauses:
  for +isDebtOnly: Bool
  for +validatorPassed: Bool
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  for h: {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == PermitDebtRecord{} : LandingDebtOutcome}
  {isDebtOnly == True{} : Bool}
  & (
    {validatorPassed == True{} : Bool}
    & (
      {codeReachable == True{} : Bool}
      & (
        {memoryReachable == True{} : Bool}
        & {chainProofPassed == True{} : Bool}
      )
    )
  )

def permit_extracts_all_five_clauses(
  isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun, h
):
  permit_extracts_all_five_clauses_ordered(
    codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed, isDryRun, h
  )

# Claim 1 top-level theorem: Exact conjunction necessity & sufficiency for PermitDebtRecord
law inv_ftw901_conjunction_iff:
  for +isDebtOnly: Bool
  for +validatorPassed: Bool
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  ({PermitDebtRecord{} == HardRefusal{} : LandingDebtOutcome} -> Empty)
  & (
    ({debt_conjunction(
      GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
    ) == True{} : Bool}
      -> {eval_landing_debt_gate(
        GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
      ) == PermitDebtRecord{} : LandingDebtOutcome})
    & (
      ({eval_landing_debt_gate(
        GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
      ) == PermitDebtRecord{} : LandingDebtOutcome}
        -> {debt_conjunction(
          GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
        ) == True{} : Bool})
      & (
        ({debt_conjunction(
          GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
        ) == False{} : Bool}
          -> {eval_landing_debt_gate(
            GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
          ) == HardRefusal{} : LandingDebtOutcome})
        & (
          ({eval_landing_debt_gate(
            GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
          ) == HardRefusal{} : LandingDebtOutcome}
            -> {debt_conjunction(
              GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
            ) == False{} : Bool})
          & ({eval_landing_debt_gate(
            GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
          ) == PermitDebtRecord{} : LandingDebtOutcome}
            -> (
              {isDebtOnly == True{} : Bool}
              & (
                {validatorPassed == True{} : Bool}
                & (
                  {codeReachable == True{} : Bool}
                  & (
                    {memoryReachable == True{} : Bool}
                    & {chainProofPassed == True{} : Bool}
                  )
                )
              )
            ))
        )
      )
    )
  )

def inv_ftw901_conjunction_iff(
  isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun
):
  (
    permit_ne_refusal,
    (
      h => conjunction_implies_permit(
        GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun},
        h
      ),
      (
        h => permit_implies_conjunction(
          GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun},
          h
        ),
        (
          h => not_conjunction_implies_refusal(
            GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun},
            h
          ),
          (
            h => refusal_implies_not_conjunction(
              GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun},
              h
            ),
            h => permit_extracts_all_five_clauses(
              isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun, h
            )
          )
        )
      )
    )
  )

# ---- Pillar 2: Independent veto precedence & non-debt / leaf exclusions ----

law validator_veto_overrides_debt:
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  {eval_landing_debt_gate(
    GateInput{True{}, False{}, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}
  & (
    {eval_landing_debt_gate(
      GateInput{True{}, False{}, codeReachable, memoryReachable, chainProofPassed, isDryRun}
    ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty
  )

def validator_veto_overrides_debt(codeReachable, memoryReachable, chainProofPassed, isDryRun):
  match codeReachable memoryReachable isDryRun:
    case True{} True{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} True{} False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} False{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} False{} False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} _ True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} _ False{}:
      ({==}, eq => refusal_ne_permit(eq))

law validator_veto_stage_when_reachable:
  for chainProofPassed: Bool
  for isDryRun: Bool
  {eval_refusal_stage(
    GateInput{True{}, False{}, True{}, True{}, chainProofPassed, isDryRun}
  ) == ValidatorHardVeto{} : RefusalStage}

def validator_veto_stage_when_reachable(chainProofPassed, isDryRun):
  match isDryRun:
    case True{}:
      {==}
    case False{}:
      {==}

law code_reachability_veto_overrides_debt:
  for +validatorPassed: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  {eval_landing_debt_gate(
    GateInput{True{}, validatorPassed, False{}, memoryReachable, chainProofPassed, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}
  & (
    ({eval_landing_debt_gate(
      GateInput{True{}, validatorPassed, False{}, memoryReachable, chainProofPassed, isDryRun}
    ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty)
    & {eval_refusal_stage(
      GateInput{True{}, validatorPassed, False{}, memoryReachable, chainProofPassed, isDryRun}
    ) == ReachabilityCodeRefusal{} : RefusalStage}
  )

def code_reachability_veto_overrides_debt(validatorPassed, memoryReachable, chainProofPassed, isDryRun):
  match isDryRun:
    case True{}:
      ({==}, (eq => refusal_ne_permit(eq), {==}))
    case False{}:
      ({==}, (eq => refusal_ne_permit(eq), {==}))

law memory_reachability_veto_overrides_debt:
  for +codeReachable: Bool
  for +validatorPassed: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  {eval_landing_debt_gate(
    GateInput{True{}, validatorPassed, codeReachable, False{}, chainProofPassed, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}
  & (
    {eval_landing_debt_gate(
      GateInput{True{}, validatorPassed, codeReachable, False{}, chainProofPassed, isDryRun}
    ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty
  )

def memory_reachability_veto_overrides_debt(codeReachable, validatorPassed, chainProofPassed, isDryRun):
  match codeReachable isDryRun:
    case True{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} False{}:
      ({==}, eq => refusal_ne_permit(eq))

law memory_reachability_stage_when_code_reachable:
  for validatorPassed: Bool
  for chainProofPassed: Bool
  for isDryRun: Bool
  {eval_refusal_stage(
    GateInput{True{}, validatorPassed, True{}, False{}, chainProofPassed, isDryRun}
  ) == ReachabilityMemoryRefusal{} : RefusalStage}

def memory_reachability_stage_when_code_reachable(validatorPassed, chainProofPassed, isDryRun):
  match isDryRun:
    case True{}:
      {==}
    case False{}:
      {==}

law chain_proof_veto_overrides_debt:
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +validatorPassed: Bool
  for +isDryRun: Bool
  {eval_landing_debt_gate(
    GateInput{True{}, validatorPassed, codeReachable, memoryReachable, False{}, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}
  & (
    {eval_landing_debt_gate(
      GateInput{True{}, validatorPassed, codeReachable, memoryReachable, False{}, isDryRun}
    ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty
  )

def chain_proof_veto_overrides_debt(codeReachable, memoryReachable, validatorPassed, isDryRun):
  match codeReachable memoryReachable validatorPassed isDryRun:
    case True{} True{} True{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} True{} True{} False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} True{} False{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} True{} False{} False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} False{} _ True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} False{} _ False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} _ _ True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} _ _ False{}:
      ({==}, eq => refusal_ne_permit(eq))

law chain_proof_stage_when_prior_checks_pass:
  for isDryRun: Bool
  {eval_refusal_stage(
    GateInput{True{}, True{}, True{}, True{}, False{}, isDryRun}
  ) == ChainProofRefusal{} : RefusalStage}

def chain_proof_stage_when_prior_checks_pass(isDryRun):
  match isDryRun:
    case True{}:
      {==}
    case False{}:
      {==}

law non_debt_verdict_always_refuses:
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +validatorPassed: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  {eval_landing_debt_gate(
    GateInput{False{}, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}
  & (
    {eval_landing_debt_gate(
      GateInput{False{}, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
    ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty
  )

def non_debt_verdict_always_refuses(
  codeReachable, memoryReachable, validatorPassed, chainProofPassed, isDryRun
):
  match codeReachable memoryReachable validatorPassed isDryRun:
    case True{} True{} True{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} True{} True{} False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} True{} False{} True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} True{} False{} False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} False{} _ True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case True{} False{} _ False{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} _ _ True{}:
      ({==}, eq => refusal_ne_permit(eq))
    case False{} _ _ False{}:
      ({==}, eq => refusal_ne_permit(eq))

law excluded_verdict_kinds_refuse:
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +validatorPassed: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  {eval_landing_debt_gate(
    GateInput{verdict_is_debt_only(MixedFindings{}), validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
  ) == HardRefusal{} : LandingDebtOutcome}
  & (
    {eval_landing_debt_gate(
      GateInput{verdict_is_debt_only(UnverifiableDebt{}), validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
    ) == HardRefusal{} : LandingDebtOutcome}
    & {eval_landing_debt_gate(
      GateInput{verdict_is_debt_only(UncomputableDebt{}), validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
    ) == HardRefusal{} : LandingDebtOutcome}
  )

def excluded_verdict_kinds_refuse(
  codeReachable, memoryReachable, validatorPassed, chainProofPassed, isDryRun
):
  match codeReachable memoryReachable validatorPassed isDryRun:
    case True{} True{} True{} True{}:
      ({==}, ({==}, {==}))
    case True{} True{} True{} False{}:
      ({==}, ({==}, {==}))
    case True{} True{} False{} True{}:
      ({==}, ({==}, {==}))
    case True{} True{} False{} False{}:
      ({==}, ({==}, {==}))
    case True{} False{} _ True{}:
      ({==}, ({==}, {==}))
    case True{} False{} _ False{}:
      ({==}, ({==}, {==}))
    case False{} _ _ True{}:
      ({==}, ({==}, {==}))
    case False{} _ _ False{}:
      ({==}, ({==}, {==}))

law converted_leaf_always_refuses_debt:
  for inp: LandingGateInput
  {eval_scoped_landing_debt(ConvertedLeaf{}, inp) == HardRefusal{} : LandingDebtOutcome}
  & ({eval_scoped_landing_debt(ConvertedLeaf{}, inp) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty)

def converted_leaf_always_refuses_debt(inp):
  ({==}, eq => refusal_ne_permit(eq))

# Claim 2 top-level theorem: Independent veto precedence over debt-only verdicts
# (validator hard veto, code reachability, memory reachability, chain proof) +
# mixed/unverifiable/uncomputable and converted-leaf exclusions.
law inv_ftw901_independent_veto_precedence:
  for +validatorPassed: Bool
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  for +isDryRun: Bool
  for +inp: LandingGateInput
  ({eval_landing_debt_gate(
      GateInput{True{}, False{}, codeReachable, memoryReachable, chainProofPassed, isDryRun}
    ) == HardRefusal{} : LandingDebtOutcome}
    & ({eval_landing_debt_gate(
      GateInput{True{}, False{}, codeReachable, memoryReachable, chainProofPassed, isDryRun}
    ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty))
  & (
    ({eval_landing_debt_gate(
        GateInput{True{}, validatorPassed, False{}, memoryReachable, chainProofPassed, isDryRun}
      ) == HardRefusal{} : LandingDebtOutcome}
      & (({eval_landing_debt_gate(
          GateInput{True{}, validatorPassed, False{}, memoryReachable, chainProofPassed, isDryRun}
        ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty)
        & {eval_refusal_stage(
          GateInput{True{}, validatorPassed, False{}, memoryReachable, chainProofPassed, isDryRun}
        ) == ReachabilityCodeRefusal{} : RefusalStage}))
    & (
      ({eval_landing_debt_gate(
          GateInput{True{}, validatorPassed, codeReachable, False{}, chainProofPassed, isDryRun}
        ) == HardRefusal{} : LandingDebtOutcome}
        & ({eval_landing_debt_gate(
          GateInput{True{}, validatorPassed, codeReachable, False{}, chainProofPassed, isDryRun}
        ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty))
      & (
        ({eval_landing_debt_gate(
            GateInput{True{}, validatorPassed, codeReachable, memoryReachable, False{}, isDryRun}
          ) == HardRefusal{} : LandingDebtOutcome}
          & ({eval_landing_debt_gate(
            GateInput{True{}, validatorPassed, codeReachable, memoryReachable, False{}, isDryRun}
          ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty))
        & (
          ({eval_landing_debt_gate(
              GateInput{False{}, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
            ) == HardRefusal{} : LandingDebtOutcome}
            & ({eval_landing_debt_gate(
              GateInput{False{}, validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
            ) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty))
          & (
            ({eval_landing_debt_gate(
                GateInput{verdict_is_debt_only(MixedFindings{}), validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
              ) == HardRefusal{} : LandingDebtOutcome}
              & ({eval_landing_debt_gate(
                GateInput{verdict_is_debt_only(UnverifiableDebt{}), validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
              ) == HardRefusal{} : LandingDebtOutcome}
              & {eval_landing_debt_gate(
                GateInput{verdict_is_debt_only(UncomputableDebt{}), validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun}
              ) == HardRefusal{} : LandingDebtOutcome}))
            & (
              ({eval_scoped_landing_debt(ConvertedLeaf{}, inp) == HardRefusal{} : LandingDebtOutcome}
                & ({eval_scoped_landing_debt(ConvertedLeaf{}, inp) == PermitDebtRecord{} : LandingDebtOutcome} -> Empty))
              & (
                {eval_refusal_stage(GateInput{True{}, False{}, True{}, True{}, chainProofPassed, isDryRun}) == ValidatorHardVeto{} : RefusalStage}
                & (
                  {eval_refusal_stage(GateInput{True{}, validatorPassed, True{}, False{}, chainProofPassed, isDryRun}) == ReachabilityMemoryRefusal{} : RefusalStage}
                  & {eval_refusal_stage(GateInput{True{}, True{}, True{}, True{}, False{}, isDryRun}) == ChainProofRefusal{} : RefusalStage}
                )
              )
            )
          )
        )
      )
    )
  )

def inv_ftw901_independent_veto_precedence(
  validatorPassed, codeReachable, memoryReachable, chainProofPassed, isDryRun, inp
):
  (
    validator_veto_overrides_debt(codeReachable, memoryReachable, chainProofPassed, isDryRun),
    (
      code_reachability_veto_overrides_debt(validatorPassed, memoryReachable, chainProofPassed, isDryRun),
      (
        memory_reachability_veto_overrides_debt(codeReachable, validatorPassed, chainProofPassed, isDryRun),
        (
          chain_proof_veto_overrides_debt(codeReachable, memoryReachable, validatorPassed, isDryRun),
          (
            non_debt_verdict_always_refuses(codeReachable, memoryReachable, validatorPassed, chainProofPassed, isDryRun),
            (
              excluded_verdict_kinds_refuse(codeReachable, memoryReachable, validatorPassed, chainProofPassed, isDryRun),
              (
                converted_leaf_always_refuses_debt(inp),
                (
                  validator_veto_stage_when_reachable(chainProofPassed, isDryRun),
                  (
                    memory_reachability_stage_when_code_reachable(validatorPassed, chainProofPassed, isDryRun),
                    chain_proof_stage_when_prior_checks_pass(isDryRun)
                  )
                )
              )
            )
          )
        )
      )
    )
  )

# ---- Pillar 3: Dry-run / apply parity on every input state ----

law outcome_from_stage_mode_invariant:
  for st: RefusalStage
  {outcome_from_stage(st, True{}) == outcome_from_stage(st, False{}) : LandingDebtOutcome}

def outcome_from_stage_mode_invariant(st):
  match st:
    case ReachabilityCodeRefusal{}:
      {==}
    case ReachabilityMemoryRefusal{}:
      {==}
    case ValidatorHardVeto{}:
      {==}
    case NonDebtVerdictRefusal{}:
      {==}
    case ChainProofRefusal{}:
      {==}
    case AdmittedDebtRecord{}:
      {==}

law dry_run_apply_stage_parity:
  for isDebtOnly: Bool
  for validatorPassed: Bool
  for codeReachable: Bool
  for memoryReachable: Bool
  for chainProofPassed: Bool
  {eval_refusal_stage(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, True{}}
  ) == eval_refusal_stage(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, False{}}
  ) : RefusalStage}

def dry_run_apply_stage_parity(
  isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
):
  {==}

law dry_run_apply_outcome_parity:
  for isDebtOnly: Bool
  for validatorPassed: Bool
  for codeReachable: Bool
  for memoryReachable: Bool
  for chainProofPassed: Bool
  {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, True{}}
  ) == eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, False{}}
  ) : LandingDebtOutcome}

def dry_run_apply_outcome_parity(
  isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
):
  outcome_from_stage_mode_invariant(
    eval_preconditions_stage(
      codeReachable, memoryReachable, validatorPassed, isDebtOnly, chainProofPassed
    )
  )

law dry_run_apply_scoped_parity:
  for scope: ContractScope
  for isDebtOnly: Bool
  for validatorPassed: Bool
  for codeReachable: Bool
  for memoryReachable: Bool
  for chainProofPassed: Bool
  {eval_scoped_landing_debt(
    scope,
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, True{}}
  ) == eval_scoped_landing_debt(
    scope,
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, False{}}
  ) : LandingDebtOutcome}

def dry_run_apply_scoped_parity(
  scope, isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
):
  match scope:
    case MasterFinal{}:
      dry_run_apply_outcome_parity(
        isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
      )
    case ConvertedLeaf{}:
      {==}

# Claim 3 top-level theorem: Dry-run and apply enforce identical refusal stage,
# refusal precedence, and PermitDebtRecord / HardRefusal outcome on every input state.
law inv_ftw901_dry_run_apply_parity:
  for +scope: ContractScope
  for +isDebtOnly: Bool
  for +validatorPassed: Bool
  for +codeReachable: Bool
  for +memoryReachable: Bool
  for +chainProofPassed: Bool
  {eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, True{}}
  ) == eval_landing_debt_gate(
    GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, False{}}
  ) : LandingDebtOutcome}
  & (
    {eval_refusal_stage(
      GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, True{}}
    ) == eval_refusal_stage(
      GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, False{}}
    ) : RefusalStage}
    & {eval_scoped_landing_debt(
      scope,
      GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, True{}}
    ) == eval_scoped_landing_debt(
      scope,
      GateInput{isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed, False{}}
    ) : LandingDebtOutcome}
  )

def inv_ftw901_dry_run_apply_parity(
  scope, isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
):
  (
    dry_run_apply_outcome_parity(
      isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
    ),
    (
      dry_run_apply_stage_parity(
        isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
      ),
      dry_run_apply_scoped_parity(
        scope, isDebtOnly, validatorPassed, codeReachable, memoryReachable, chainProofPassed
      )
    )
  )
