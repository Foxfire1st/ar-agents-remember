import Base

# False negative control for INV-FTW901 (inv_ftw901_landing_debt_gate):
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that a debt-only verdict (isDebtOnly == True{}) permits recording
# landing debt even when the independent landed-chain proof fails
# (chainProofPassed == False{}), violating INV-FTW901 veto precedence.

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

type RefusalStage is Data:
  ReachabilityCodeRefusal{}
  ReachabilityMemoryRefusal{}
  ValidatorHardVeto{}
  NonDebtVerdictRefusal{}
  ChainProofRefusal{}
  AdmittedDebtRecord{}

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

# Deliberately FALSE theorem: chainProofPassed == False{} MUST yield HardRefusal{},
# NEVER PermitDebtRecord{}, even when isDebtOnly, validatorPassed, codeReachable,
# and memoryReachable are all True{}.
law false_control_debt_only_bypasses_chain_proof:
  {eval_landing_debt_gate(
    GateInput{True{}, True{}, True{}, True{}, False{}, False{}}
  ) == PermitDebtRecord{} : LandingDebtOutcome}

def false_control_debt_only_bypasses_chain_proof():
  {==}
