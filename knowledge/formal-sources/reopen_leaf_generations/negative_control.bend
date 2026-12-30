import Base

# False negative control for reopen_leaf_generations (INV-M3N2Y5):
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that a valid archived Generation 1 (both as State A and as a
# predecessor hop) satisfies require_all=True when live_landed=False,
# violating the strict live require_all gate in policy.py::decide_live_leaf_entry.

type LocatorObservationKind is Data:
  Missing{}
  Unreadable{}
  Reserved{}
  ManifestProven{}
  Addressable{}
  TerminalArchived{}

type AuthoritySource is Data:
  LiveOrArchive{}
  ArchiveOnly{}

type ExpansionRefusalReason is Data:
  LiveNotLanded{}
  LocatorMissingOnReopen{}
  LocatorMissingWithSuccessorMarker{}
  LocatorUnreadable{}
  LocatorIdentityMismatch{}
  IncompletePublication{}
  TerminalAuthorityInvalid{}
  HopCycle{}
  HopTampered{}
  CleanupContractMalformed{}
  CommitUnreadable{}
  SplitBrainAncestry{}

type HopDisposition is Data:
  Admit{}
  ExcludeAbandoned{}
  ExcludeUnlanded{}
  ExcludeOffTip{}
  Refuse{}

type HopObservation is Data:
  HopObs{
    cycleDetected: Bool,
    cryptoAndIdentityValid: Bool,
    isWorktreeCleanup: Bool,
    integrationCompleted: Bool,
    metadataBindingValid: Bool,
    commitsReadable: Bool,
    codeOnTip: Bool,
    memoryOnTip: Bool,
    baseToIntegratedValid: Bool
  }

type LiveLeafObservation is Data:
  LiveObs{
    requireAll: Bool,
    liveLanded: Bool,
    liveIsReopened: Bool,
    locatorKind: LocatorObservationKind,
    hasSuccessorMarkers: Bool,
    liveLocatorIdentityValid: Bool,
    terminalAuthorityValid: Bool,
    stateAHop: Maybe<&2, HopObservation>
  }

type HopDecision is Data:
  HopDec{
    disposition: HopDisposition,
    refusal: Maybe<&2, ExpansionRefusalReason>
  }

type LiveEntryDecision is Data:
  LiveDec{
    refusal: Maybe<&2, ExpansionRefusalReason>,
    admitLive: Bool,
    admitStateA: Bool,
    walkPredecessors: Bool,
    liveAuthoritySource: AuthoritySource
  }

type ChainExpansionDecision is Data:
  ChainDec{
    refusal: Maybe<&2, ExpansionRefusalReason>,
    admitLive: Bool,
    admitStateA: Bool,
    admittedHopIndices: List<&2, Nat>,
    liveAuthoritySource: AuthoritySource,
    archivedAuthoritySource: AuthoritySource
  }

type HopsOutcome is Data:
  HopsOk{indices: List<&2, Nat>}
  HopsRefused{reason: ExpansionRefusalReason}

def select_authority_source(isLive: Bool) -> AuthoritySource:
  match isLive:
    case True{}:
      LiveOrArchive{}
    case False{}:
      ArchiveOnly{}

def classify_completed_cleanup_hop(obs: HopObservation) -> HopDecision:
  match obs:
    case HopObs{_, _, _, _, metadataBindingValid, commitsReadable, codeOnTip, memoryOnTip, baseToIntegratedValid}:
      match metadataBindingValid:
        case False{}:
          HopDec{Refuse{}, Some{CleanupContractMalformed{}}}
        case True{}:
          match commitsReadable:
            case False{}:
              HopDec{Refuse{}, Some{CommitUnreadable{}}}
            case True{}:
              match codeOnTip memoryOnTip:
                case True{} False{}:
                  HopDec{Refuse{}, Some{SplitBrainAncestry{}}}
                case False{} True{}:
                  HopDec{Refuse{}, Some{SplitBrainAncestry{}}}
                case False{} False{}:
                  HopDec{ExcludeOffTip{}, None{}}
                case True{} True{}:
                  match baseToIntegratedValid:
                    case False{}:
                      HopDec{Refuse{}, Some{CleanupContractMalformed{}}}
                    case True{}:
                      HopDec{Admit{}, None{}}

def classify_archived_hop(obs: HopObservation) -> HopDecision:
  match obs:
    case HopObs{cycleDetected, cryptoAndIdentityValid, isWorktreeCleanup, integrationCompleted, metadataBindingValid, commitsReadable, codeOnTip, memoryOnTip, baseToIntegratedValid}:
      match cycleDetected:
        case True{}:
          HopDec{Refuse{}, Some{HopCycle{}}}
        case False{}:
          match cryptoAndIdentityValid:
            case False{}:
              HopDec{Refuse{}, Some{HopTampered{}}}
            case True{}:
              match isWorktreeCleanup:
                case False{}:
                  HopDec{ExcludeAbandoned{}, None{}}
                case True{}:
                  match integrationCompleted:
                    case False{}:
                      HopDec{ExcludeUnlanded{}, None{}}
                    case True{}:
                      classify_completed_cleanup_hop(
                        HopObs{
                          False{},
                          True{},
                          True{},
                          True{},
                          metadataBindingValid,
                          commitsReadable,
                          codeOnTip,
                          memoryOnTip,
                          baseToIntegratedValid
                        }
                      )

def refused_live_entry(reason: ExpansionRefusalReason) -> LiveEntryDecision:
  LiveDec{Some{reason}, False{}, False{}, False{}, select_authority_source(True{})}

def decide_state_a_from_decision(d: HopDecision) -> LiveEntryDecision:
  match d:
    case HopDec{Refuse{}, Some{reason}}:
      refused_live_entry(reason)
    case HopDec{Refuse{}, None{}}:
      refused_live_entry(TerminalAuthorityInvalid{})
    case HopDec{Admit{}, _}:
      LiveDec{None{}, False{}, True{}, True{}, select_authority_source(True{})}
    case HopDec{_, _}:
      LiveDec{None{}, False{}, False{}, True{}, select_authority_source(True{})}

def decide_terminal_locator(
  terminalAuthorityValid: Bool,
  liveIsReopened: Bool,
  stateAHop: Maybe<&2, HopObservation>,
  liveLanded: Bool
) -> LiveEntryDecision:
  match terminalAuthorityValid:
    case False{}:
      refused_live_entry(TerminalAuthorityInvalid{})
    case True{}:
      match liveIsReopened:
        case False{}:
          LiveDec{None{}, liveLanded, False{}, True{}, select_authority_source(True{})}
        case True{}:
          match stateAHop:
            case None{}:
              refused_live_entry(TerminalAuthorityInvalid{})
            case Some{h}:
              decide_state_a_from_decision(classify_archived_hop(h))

def decide_live_leaf_entry(obs: LiveLeafObservation) -> LiveEntryDecision:
  match obs:
    case LiveObs{requireAll, liveLanded, liveIsReopened, locatorKind, _, _, terminalAuthorityValid, stateAHop}:
      match requireAll liveLanded:
        case True{} False{}:
          refused_live_entry(LiveNotLanded{})
        case _ _:
          match locatorKind:
            case TerminalArchived{}:
              decide_terminal_locator(terminalAuthorityValid, liveIsReopened, stateAHop, liveLanded)
            case _:
              refused_live_entry(LocatorUnreadable{})

def cons_hop_index(o: HopsOutcome, idx: Nat) -> HopsOutcome:
  match o:
    case HopsRefused{reason}:
      HopsRefused{reason}
    case HopsOk{tail}:
      HopsOk{idx <> tail}

def eval_hops_step(d: HopDecision, tailOutcome: HopsOutcome, idx: Nat) -> HopsOutcome:
  match d:
    case HopDec{Refuse{}, Some{reason}}:
      HopsRefused{reason}
    case HopDec{Refuse{}, None{}}:
      HopsRefused{HopTampered{}}
    case HopDec{Admit{}, _}:
      cons_hop_index(tailOutcome, idx)
    case HopDec{_, _}:
      tailOutcome

def eval_hops(hops: List<&2, HopObservation>, +idx: Nat) -> HopsOutcome:
  match hops:
    case Nil{}:
      HopsOk{Nil{}}
    case h <> rest:
      eval_hops_step(classify_archived_hop(h), eval_hops(rest, 1n+idx), idx)

def finish_chain_with_hops(
  o: HopsOutcome,
  admitLive: Bool,
  admitStateA: Bool
) -> ChainExpansionDecision:
  match o:
    case HopsRefused{reason}:
      ChainDec{Some{reason}, False{}, False{}, Nil{}, select_authority_source(True{}), select_authority_source(False{})}
    case HopsOk{indices}:
      ChainDec{None{}, admitLive, admitStateA, indices, select_authority_source(True{}), select_authority_source(False{})}

def finish_chain_with_entry(
  entry: LiveEntryDecision,
  hops: List<&2, HopObservation>
) -> ChainExpansionDecision:
  match entry:
    case LiveDec{Some{reason}, _, _, _, _}:
      ChainDec{Some{reason}, False{}, False{}, Nil{}, select_authority_source(True{}), select_authority_source(False{})}
    case LiveDec{None{}, admitLive, admitStateA, walkPredecessors, _}:
      match walkPredecessors:
        case False{}:
          ChainDec{None{}, admitLive, admitStateA, Nil{}, select_authority_source(True{}), select_authority_source(False{})}
        case True{}:
          finish_chain_with_hops(eval_hops(hops, 0n), admitLive, admitStateA)

def evaluate_leaf_expansion(
  live: LiveLeafObservation,
  hops: List<&2, HopObservation>
) -> ChainExpansionDecision:
  finish_chain_with_entry(decide_live_leaf_entry(live), hops)

# Deliberately FALSE theorem: requireAll=True{} and liveLanded=False{} MUST refuse
# with Some{LiveNotLanded{}}, NEVER admit an archived Gen 1 with refusal=None{}.
law false_control_archived_gen1_satisfies_require_all:
  {evaluate_leaf_expansion(
    LiveObs{
      True{},
      False{},
      True{},
      TerminalArchived{},
      False{},
      True{},
      True{},
      Some{HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}}}
    },
    [HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}}]
  ) == ChainDec{None{}, False{}, True{}, [0n], LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}

def false_control_archived_gen1_satisfies_require_all():
  {==}
