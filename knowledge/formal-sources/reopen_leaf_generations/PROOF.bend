import Base

# Formalization of INV-M3N2Y5 (multi-generation archived leaf chain proof &
# ArchiveOnly isolation) and INV-0GV8PA (arbitrary k-generation monotone
# checkpoint cutoff B prefix partitioning).
#
# Direct model of:
# - mcp/src/agents_remember/worktrees/series_chain/policy.py
#     (LocatorObservationKind, AuthoritySource, ExpansionRefusalReason,
#      HopDisposition, HopObservation, LiveLeafObservation, HopDecision,
#      LiveEntryDecision, ChainExpansionDecision, CutoffPrefixIndices,
#      select_authority_source, _classify_completed_cleanup_hop,
#      classify_archived_hop, decide_live_leaf_entry,
#      evaluate_leaf_expansion, partition_cutoff_prefix_indices,
#      admitted_generation_items)
# - mcp/src/agents_remember/worktrees/series_merge_admission.py
#     (_partition_cutoff_prefix -> partition_cutoff_prefix_indices)
# - mcp/src/agents_remember/worktrees/publication_admission.py
#     (_generation_authority_range -> select_authority_source)

# ---- Core policy enums & record types (policy.py) ----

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

type CutoffPrefixIndices is Data:
  CutoffIdx{
    historicalIndices: List<&2, Nat>,
    pendingIndices: List<&2, Nat>
  }

type GenItems is Data:
  GenEntry{
    admitted: Bool,
    items: List<&2, Nat>
  }

# ---- Basic boolean, equality, and list helpers ----

def bool_or(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      True{}
    case False{}:
      b

def nat_eq(a: Nat, b: Nat) -> Bool:
  match a b:
    case 0n 0n:
      True{}
    case 0n 1n+_:
      False{}
    case 1n+_ 0n:
      False{}
    case 1n+ap 1n+bp:
      nat_eq(ap, bp)

def nat_mem(+x: Nat, xs: List<&2, Nat>) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case h <> t:
      bool_or(nat_eq(x, h), nat_mem(x, t))

def list_append_nat(xs: List<&2, Nat>, ys: List<&2, Nat>) -> List<&2, Nat>:
  match xs:
    case Nil{}:
      ys
    case h <> t:
      h <> list_append_nat(t, ys)

def list_append_bool(xs: List<&2, Bool>, ys: List<&2, Bool>) -> List<&2, Bool>:
  match xs:
    case Nil{}:
      ys
    case h <> t:
      h <> list_append_bool(t, ys)

def list_append_hop(
  xs: List<&2, HopObservation>,
  ys: List<&2, HopObservation>
) -> List<&2, HopObservation>:
  match xs:
    case Nil{}:
      ys
    case h <> t:
      h <> list_append_hop(t, ys)

def list_len_bool(xs: List<&2, Bool>) -> Nat:
  match xs:
    case Nil{}:
      0n
    case _ <> t:
      1n+list_len_bool(t)

def index_range(count: Nat, +start: Nat) -> List<&2, Nat>:
  match count:
    case 0n:
      Nil{}
    case 1n+c:
      start <> index_range(c, 1n+start)

def replicate_bool(count: Nat, +val: Bool) -> List<&2, Bool>:
  match count:
    case 0n:
      Nil{}
    case 1n+c:
      val <> replicate_bool(c, val)

def is_refusal_some(r: Maybe<&2, ExpansionRefusalReason>) -> Bool:
  match r:
    case None{}:
      False{}
    case Some{_}:
      True{}

# ---- Exact policy.py pure decision functions ----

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

def decide_missing_locator(
  liveIsReopened: Bool,
  hasSuccessorMarkers: Bool,
  liveLanded: Bool
) -> LiveEntryDecision:
  match liveIsReopened:
    case True{}:
      refused_live_entry(LocatorMissingOnReopen{})
    case False{}:
      match hasSuccessorMarkers:
        case True{}:
          refused_live_entry(LocatorMissingWithSuccessorMarker{})
        case False{}:
          LiveDec{None{}, liveLanded, False{}, False{}, select_authority_source(True{})}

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

def decide_addressable_locator(
  liveIsReopened: Bool,
  liveLocatorIdentityValid: Bool,
  liveLanded: Bool
) -> LiveEntryDecision:
  match liveIsReopened:
    case True{}:
      refused_live_entry(LocatorIdentityMismatch{})
    case False{}:
      match liveLocatorIdentityValid:
        case False{}:
          refused_live_entry(LocatorIdentityMismatch{})
        case True{}:
          LiveDec{None{}, liveLanded, False{}, True{}, select_authority_source(True{})}

def decide_live_leaf_entry(obs: LiveLeafObservation) -> LiveEntryDecision:
  match obs:
    case LiveObs{requireAll, liveLanded, liveIsReopened, locatorKind, hasSuccessorMarkers, liveLocatorIdentityValid, terminalAuthorityValid, stateAHop}:
      match requireAll liveLanded:
        case True{} False{}:
          refused_live_entry(LiveNotLanded{})
        case _ _:
          match locatorKind:
            case Unreadable{}:
              refused_live_entry(LocatorUnreadable{})
            case Reserved{}:
              refused_live_entry(IncompletePublication{})
            case ManifestProven{}:
              refused_live_entry(IncompletePublication{})
            case Missing{}:
              decide_missing_locator(liveIsReopened, hasSuccessorMarkers, liveLanded)
            case Addressable{}:
              decide_addressable_locator(liveIsReopened, liveLocatorIdentityValid, liveLanded)
            case TerminalArchived{}:
              decide_terminal_locator(terminalAuthorityValid, liveIsReopened, stateAHop, liveLanded)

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

# ---- Admission non-widening projection (policy.py::admitted_generation_items) ----

def hop_decision_is_admitted(d: HopDecision) -> Bool:
  match d:
    case HopDec{Admit{}, _}:
      True{}
    case HopDec{_, _}:
      False{}

def hop_is_admitted(obs: HopObservation) -> Bool:
  hop_decision_is_admitted(classify_archived_hop(obs))

def collect_admitted_gen_items(gens: List<&2, GenItems>) -> List<&2, Nat>:
  match gens:
    case Nil{}:
      Nil{}
    case GenEntry{admitted, items} <> rest:
      match admitted:
        case True{}:
          list_append_nat(items, collect_admitted_gen_items(rest))
        case False{}:
          collect_admitted_gen_items(rest)

def admitted_generation_items(
  seriesItems: List<&2, Nat>,
  gens: List<&2, GenItems>
) -> List<&2, Nat>:
  list_append_nat(seriesItems, collect_admitted_gen_items(gens))

def mem_in_admitted_gens(+x: Nat, gens: List<&2, GenItems>) -> Bool:
  match gens:
    case Nil{}:
      False{}
    case GenEntry{admitted, items} <> rest:
      match admitted:
        case True{}:
          bool_or(nat_mem(x, items), mem_in_admitted_gens(x, rest))
        case False{}:
          mem_in_admitted_gens(x, rest)

# ---- Cutoff prefix partitioning (policy.py::partition_cutoff_prefix_indices) ----

def cons_hist(m: Maybe<&2, CutoffPrefixIndices>, idx: Nat) -> Maybe<&2, CutoffPrefixIndices>:
  match m:
    case None{}:
      None{}
    case Some{CutoffIdx{hist, pend}}:
      Some{CutoffIdx{idx <> hist, pend}}

def cons_pend(m: Maybe<&2, CutoffPrefixIndices>, idx: Nat) -> Maybe<&2, CutoffPrefixIndices>:
  match m:
    case None{}:
      None{}
    case Some{CutoffIdx{hist, pend}}:
      Some{CutoffIdx{hist, idx <> pend}}

def partition_cutoff_go(
  flags: List<&2, Bool>,
  +idx: Nat,
  seenPending: Bool
) -> Maybe<&2, CutoffPrefixIndices>:
  match flags:
    case Nil{}:
      Some{CutoffIdx{Nil{}, Nil{}}}
    case covered <> rest:
      match covered:
        case True{}:
          match seenPending:
            case True{}:
              None{}
            case False{}:
              cons_hist(partition_cutoff_go(rest, 1n+idx, False{}), idx)
        case False{}:
          cons_pend(partition_cutoff_go(rest, 1n+idx, True{}), idx)

def partition_cutoff_prefix_indices(
  flags: List<&2, Bool>
) -> Maybe<&2, CutoffPrefixIndices>:
  partition_cutoff_go(flags, 0n, False{})

# ---- Field accessors & contradiction helpers ----

def chain_refusal(d: ChainExpansionDecision) -> Maybe<&2, ExpansionRefusalReason>:
  match d:
    case ChainDec{r, _, _, _, _, _}:
      r

def chain_admit_live(d: ChainExpansionDecision) -> Bool:
  match d:
    case ChainDec{_, al, _, _, _, _}:
      al

def chain_admit_state_a(d: ChainExpansionDecision) -> Bool:
  match d:
    case ChainDec{_, _, asa, _, _, _}:
      asa

def chain_admitted_hops(d: ChainExpansionDecision) -> List<&2, Nat>:
  match d:
    case ChainDec{_, _, _, idxs, _, _}:
      idxs

def chain_archived_source(d: ChainExpansionDecision) -> AuthoritySource:
  match d:
    case ChainDec{_, _, _, _, _, src}:
      src

def live_entry_admit_state_a(d: LiveEntryDecision) -> Bool:
  match d:
    case LiveDec{_, _, asa, _, _}:
      asa

def live_entry_walk(d: LiveEntryDecision) -> Bool:
  match d:
    case LiveDec{_, _, _, w, _}:
      w

def is_hops_refused(o: HopsOutcome) -> Bool:
  match o:
    case HopsRefused{_}:
      True{}
    case HopsOk{_}:
      False{}

def extract_cutoff_hist(m: Maybe<&2, CutoffPrefixIndices>) -> List<&2, Nat>:
  match m:
    case None{}:
      Nil{}
    case Some{CutoffIdx{h, _}}:
      h

def extract_cutoff_pend(m: Maybe<&2, CutoffPrefixIndices>) -> List<&2, Nat>:
  match m:
    case None{}:
      Nil{}
    case Some{CutoffIdx{_, p}}:
      p

def extract_cutoff_concat(m: Maybe<&2, CutoffPrefixIndices>) -> List<&2, Nat>:
  match m:
    case None{}:
      Nil{}
    case Some{CutoffIdx{h, p}}:
      list_append_nat(h, p)

def is_archive_only_type(s: AuthoritySource) -> Type:
  match s:
    case ArchiveOnly{}:
      Unit
    case LiveOrArchive{}:
      Empty

law archive_only_ne_live_or_archive:
  for e: {ArchiveOnly{} == LiveOrArchive{} : AuthoritySource}
  Empty

def archive_only_ne_live_or_archive(e):
  %e : is_archive_only_type(_)
  Unit{}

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

def is_none_cutoff(m: Maybe<&2, CutoffPrefixIndices>) -> Type:
  match m:
    case None{}:
      Unit
    case Some{_}:
      Empty

law none_ne_some_cutoff:
  for c: CutoffPrefixIndices
  for e: {None{} == Some{c} : Maybe<&2, CutoffPrefixIndices>}
  Empty

def none_ne_some_cutoff(c, e):
  %e : is_none_cutoff(_)
  Unit{}

# ====================================================================
# CLAIM 1 (INV-M3N2Y5): Fail-closed verification & split-brain rejection
# over arbitrary finite hop chains (with no partial prefix emitted)
# ====================================================================

law cons_hop_index_preserves_refused:
  for o: HopsOutcome
  for idx: Nat
  for href: {is_hops_refused(o) == True{} : Bool}
  {is_hops_refused(cons_hop_index(o, idx)) == True{} : Bool}

def cons_hop_index_preserves_refused(o, idx, href):
  match o:
    case HopsRefused{_}:
      {==}
    case HopsOk{_}:
      href

law eval_hops_step_refused_tail:
  for d: HopDecision
  for tailOutcome: HopsOutcome
  for idx: Nat
  for href: {is_hops_refused(tailOutcome) == True{} : Bool}
  {is_hops_refused(eval_hops_step(d, tailOutcome, idx)) == True{} : Bool}

def eval_hops_step_refused_tail(d, tailOutcome, idx, href):
  match d:
    case HopDec{Refuse{}, Some{_}}:
      {==}
    case HopDec{Refuse{}, None{}}:
      {==}
    case HopDec{Admit{}, _}:
      cons_hop_index_preserves_refused(tailOutcome, idx, href)
    case HopDec{ExcludeAbandoned{}, _}:
      href
    case HopDec{ExcludeUnlanded{}, _}:
      href
    case HopDec{ExcludeOffTip{}, _}:
      href

law eval_hops_refused_propagates:
  for +pre: List<&2, HopObservation>
  for +bad: HopObservation
  for +suf: List<&2, HopObservation>
  for +reason: ExpansionRefusalReason
  for +idx: Nat
  for +hbad: {classify_archived_hop(bad) == HopDec{Refuse{}, Some{reason}} : HopDecision}
  {is_hops_refused(eval_hops(list_append_hop(pre, bad <> suf), idx)) == True{} : Bool}

def eval_hops_refused_propagates(pre, bad, suf, reason, idx, hbad):
  match pre:
    case Nil{}:
      %Equal.sym(HopDecision, classify_archived_hop(bad), HopDec{Refuse{}, Some{reason}}, hbad) : {is_hops_refused(eval_hops_step(_, eval_hops(suf, 1n+idx), idx)) == True{} : Bool}
      {==}
    case h <> +t:
      eval_hops_step_refused_tail(
        classify_archived_hop(h),
        eval_hops(list_append_hop(t, bad <> suf), 1n+idx),
        idx,
        eval_hops_refused_propagates(t, bad, suf, reason, 1n+idx, hbad)
      )

law finish_chain_with_hops_refused_no_prefix:
  for o: HopsOutcome
  for admitLive: Bool
  for admitStateA: Bool
  for href: {is_hops_refused(o) == True{} : Bool}
  {is_refusal_some(chain_refusal(finish_chain_with_hops(o, admitLive, admitStateA))) == True{} : Bool}
  & {chain_admit_live(finish_chain_with_hops(o, admitLive, admitStateA)) == False{} : Bool}
  & {chain_admit_state_a(finish_chain_with_hops(o, admitLive, admitStateA)) == False{} : Bool}
  & {chain_admitted_hops(finish_chain_with_hops(o, admitLive, admitStateA)) == Nil{} : List<&2, Nat>}

def finish_chain_with_hops_refused_no_prefix(o, admitLive, admitStateA, href):
  match o:
    case HopsRefused{_}:
      ({==}, ({==}, ({==}, {==})))
    case HopsOk{indices}:
      Empty.absurd(
        {is_refusal_some(None{}) == True{} : Bool}
        & {admitLive == False{} : Bool}
        & {admitStateA == False{} : Bool}
        & {indices == Nil{} : List<&2, Nat>},
        false_ne_true(href)
      )

law finish_chain_refused_hops_emits_no_prefix:
  for entry: LiveEntryDecision
  for +hops: List<&2, HopObservation>
  for href: {is_hops_refused(eval_hops(hops, 0n)) == True{} : Bool}
  for hwalk: {live_entry_walk(entry) == True{} : Bool}
  {is_refusal_some(chain_refusal(finish_chain_with_entry(entry, hops))) == True{} : Bool}
  & {chain_admit_live(finish_chain_with_entry(entry, hops)) == False{} : Bool}
  & {chain_admit_state_a(finish_chain_with_entry(entry, hops)) == False{} : Bool}
  & {chain_admitted_hops(finish_chain_with_entry(entry, hops)) == Nil{} : List<&2, Nat>}

def finish_chain_refused_hops_emits_no_prefix(entry, hops, href, hwalk):
  match entry:
    case LiveDec{Some{_}, _, _, _, _}:
      ({==}, ({==}, ({==}, {==})))
    case LiveDec{None{}, admitLive, admitStateA, True{}, _}:
      finish_chain_with_hops_refused_no_prefix(eval_hops(hops, 0n), admitLive, admitStateA, href)
    case LiveDec{None{}, admitLive, admitStateA, False{}, _}:
      Empty.absurd(
        {is_refusal_some(None{}) == True{} : Bool}
        & {admitLive == False{} : Bool}
        & {admitStateA == False{} : Bool}
        & {Nil{} == Nil{} : List<&2, Nat>},
        false_ne_true(hwalk)
      )

# Per-hop refusal precedence: cycle before tamper, tamper before abandon/unlanded/off-tip,
# unreadable OID and split-brain (codeOnTip != memoryOnTip) always refuse.
law cycle_always_refuses_first:
  for crypto: Bool
  for isClean: Bool
  for intDone: Bool
  for metaOk: Bool
  for readable: Bool
  for codeTip: Bool
  for memTip: Bool
  for baseOk: Bool
  {classify_archived_hop(
    HopObs{True{}, crypto, isClean, intDone, metaOk, readable, codeTip, memTip, baseOk}
  ) == HopDec{Refuse{}, Some{HopCycle{}}} : HopDecision}

def cycle_always_refuses_first(crypto, isClean, intDone, metaOk, readable, codeTip, memTip, baseOk):
  {==}

law tamper_refuses_before_clean_skip:
  for isClean: Bool
  for intDone: Bool
  for metaOk: Bool
  for readable: Bool
  for codeTip: Bool
  for memTip: Bool
  for baseOk: Bool
  {classify_archived_hop(
    HopObs{False{}, False{}, isClean, intDone, metaOk, readable, codeTip, memTip, baseOk}
  ) == HopDec{Refuse{}, Some{HopTampered{}}} : HopDecision}

def tamper_refuses_before_clean_skip(isClean, intDone, metaOk, readable, codeTip, memTip, baseOk):
  {==}

law unreadable_commit_refuses_completed_cleanup:
  for codeTip: Bool
  for memTip: Bool
  for baseOk: Bool
  {classify_archived_hop(
    HopObs{False{}, True{}, True{}, True{}, True{}, False{}, codeTip, memTip, baseOk}
  ) == HopDec{Refuse{}, Some{CommitUnreadable{}}} : HopDecision}

def unreadable_commit_refuses_completed_cleanup(codeTip, memTip, baseOk):
  {==}

law split_brain_refuses_both_directions:
  for baseOk: Bool
  {classify_archived_hop(
    HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}, baseOk}
  ) == HopDec{Refuse{}, Some{SplitBrainAncestry{}}} : HopDecision}
  & {classify_archived_hop(
    HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, True{}, baseOk}
  ) == HopDec{Refuse{}, Some{SplitBrainAncestry{}}} : HopDecision}

def split_brain_refuses_both_directions(baseOk):
  ({==}, {==})

# Live-entry refusal rules emit no prefix for any hop list
law live_invalid_locators_refuse_no_prefix:
  for liveLanded: Bool
  for liveReopened: Bool
  for hasMarkers: Bool
  for liveIdValid: Bool
  for termValid: Bool
  for stateA: Maybe<&2, HopObservation>
  for hops: List<&2, HopObservation>
  {evaluate_leaf_expansion(
    LiveObs{False{}, liveLanded, liveReopened, Unreadable{}, hasMarkers, liveIdValid, termValid, stateA},
    hops
  ) == ChainDec{Some{LocatorUnreadable{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
  & {evaluate_leaf_expansion(
    LiveObs{False{}, liveLanded, liveReopened, Reserved{}, hasMarkers, liveIdValid, termValid, stateA},
    hops
  ) == ChainDec{Some{IncompletePublication{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
  & {evaluate_leaf_expansion(
    LiveObs{False{}, liveLanded, liveReopened, ManifestProven{}, hasMarkers, liveIdValid, termValid, stateA},
    hops
  ) == ChainDec{Some{IncompletePublication{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
  & {evaluate_leaf_expansion(
    LiveObs{False{}, liveLanded, False{}, Addressable{}, hasMarkers, False{}, termValid, stateA},
    hops
  ) == ChainDec{Some{LocatorIdentityMismatch{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
  & {evaluate_leaf_expansion(
    LiveObs{False{}, liveLanded, True{}, Missing{}, hasMarkers, liveIdValid, termValid, stateA},
    hops
  ) == ChainDec{Some{LocatorMissingOnReopen{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}

def live_invalid_locators_refuse_no_prefix(liveLanded, liveReopened, hasMarkers, liveIdValid, termValid, stateA, hops):
  ({==}, ({==}, ({==}, ({==}, {==}))))

# Claim 1 top-level theorem
law inv_m3n2y5_fail_closed_and_split_brain:
  for +pre: List<&2, HopObservation>
  for +bad: HopObservation
  for +suf: List<&2, HopObservation>
  for +reason: ExpansionRefusalReason
  for +live: LiveLeafObservation
  for +hbad: {classify_archived_hop(bad) == HopDec{Refuse{}, Some{reason}} : HopDecision}
  for +hwalk: {live_entry_walk(decide_live_leaf_entry(live)) == True{} : Bool}
  for +crypto: Bool
  for +isClean: Bool
  for +intDone: Bool
  for +metaOk: Bool
  for +readable: Bool
  for +codeTip: Bool
  for +memTip: Bool
  for +baseOk: Bool
  for +liveLanded: Bool
  for +liveReopened: Bool
  for +hasMarkers: Bool
  for +liveIdValid: Bool
  for +termValid: Bool
  for +stateA: Maybe<&2, HopObservation>
  for +hops: List<&2, HopObservation>
  ({is_refusal_some(chain_refusal(evaluate_leaf_expansion(live, list_append_hop(pre, bad <> suf)))) == True{} : Bool}
    & {chain_admit_live(evaluate_leaf_expansion(live, list_append_hop(pre, bad <> suf))) == False{} : Bool}
    & {chain_admit_state_a(evaluate_leaf_expansion(live, list_append_hop(pre, bad <> suf))) == False{} : Bool}
    & {chain_admitted_hops(evaluate_leaf_expansion(live, list_append_hop(pre, bad <> suf))) == Nil{} : List<&2, Nat>})
  & {classify_archived_hop(
      HopObs{True{}, crypto, isClean, intDone, metaOk, readable, codeTip, memTip, baseOk}
    ) == HopDec{Refuse{}, Some{HopCycle{}}} : HopDecision}
  & {classify_archived_hop(
      HopObs{False{}, False{}, isClean, intDone, metaOk, readable, codeTip, memTip, baseOk}
    ) == HopDec{Refuse{}, Some{HopTampered{}}} : HopDecision}
  & {classify_archived_hop(
      HopObs{False{}, True{}, True{}, True{}, True{}, False{}, codeTip, memTip, baseOk}
    ) == HopDec{Refuse{}, Some{CommitUnreadable{}}} : HopDecision}
  & ({classify_archived_hop(
      HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}, baseOk}
    ) == HopDec{Refuse{}, Some{SplitBrainAncestry{}}} : HopDecision}
    & {classify_archived_hop(
      HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, True{}, baseOk}
    ) == HopDec{Refuse{}, Some{SplitBrainAncestry{}}} : HopDecision})
  & ({evaluate_leaf_expansion(
      LiveObs{False{}, liveLanded, liveReopened, Unreadable{}, hasMarkers, liveIdValid, termValid, stateA},
      hops
    ) == ChainDec{Some{LocatorUnreadable{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
    & {evaluate_leaf_expansion(
      LiveObs{False{}, liveLanded, liveReopened, Reserved{}, hasMarkers, liveIdValid, termValid, stateA},
      hops
    ) == ChainDec{Some{IncompletePublication{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
    & {evaluate_leaf_expansion(
      LiveObs{False{}, liveLanded, liveReopened, ManifestProven{}, hasMarkers, liveIdValid, termValid, stateA},
      hops
    ) == ChainDec{Some{IncompletePublication{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
    & {evaluate_leaf_expansion(
      LiveObs{False{}, liveLanded, False{}, Addressable{}, hasMarkers, False{}, termValid, stateA},
      hops
    ) == ChainDec{Some{LocatorIdentityMismatch{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
    & {evaluate_leaf_expansion(
      LiveObs{False{}, liveLanded, True{}, Missing{}, hasMarkers, liveIdValid, termValid, stateA},
      hops
    ) == ChainDec{Some{LocatorMissingOnReopen{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision})

def inv_m3n2y5_fail_closed_and_split_brain(
  pre, bad, suf, reason, live, hbad, hwalk,
  crypto, isClean, intDone, metaOk, readable, codeTip, memTip, baseOk,
  liveLanded, liveReopened, hasMarkers, liveIdValid, termValid, stateA, hops
):
  (
    finish_chain_refused_hops_emits_no_prefix(
      decide_live_leaf_entry(live),
      list_append_hop(pre, bad <> suf),
      eval_hops_refused_propagates(pre, bad, suf, reason, 0n, hbad),
      hwalk
    ),
    (
      cycle_always_refuses_first(crypto, isClean, intDone, metaOk, readable, codeTip, memTip, baseOk),
      (
        tamper_refuses_before_clean_skip(isClean, intDone, metaOk, readable, codeTip, memTip, baseOk),
        (
          unreadable_commit_refuses_completed_cleanup(codeTip, memTip, baseOk),
          (
            split_brain_refuses_both_directions(baseOk),
            live_invalid_locators_refuse_no_prefix(liveLanded, liveReopened, hasMarkers, liveIdValid, termValid, stateA, hops)
          )
        )
      )
    )
  )

# ====================================================================
# CLAIM 2 (INV-M3N2Y5): Strict require_all=True live gate & State A
# (reopen-reset) exact iff admission
# ====================================================================

law require_all_unlanded_always_refuses:
  for liveReopened: Bool
  for locKind: LocatorObservationKind
  for hasMarkers: Bool
  for liveIdValid: Bool
  for termValid: Bool
  for stateA: Maybe<&2, HopObservation>
  for hops: List<&2, HopObservation>
  {evaluate_leaf_expansion(
    LiveObs{True{}, False{}, liveReopened, locKind, hasMarkers, liveIdValid, termValid, stateA},
    hops
  ) == ChainDec{Some{LiveNotLanded{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}

def require_all_unlanded_always_refuses(liveReopened, locKind, hasMarkers, liveIdValid, termValid, stateA, hops):
  {==}

law state_a_admit_if_clean_hop:
  for hasMarkers: Bool
  for liveIdValid: Bool
  {decide_live_leaf_entry(
    LiveObs{
      False{},
      False{},
      True{},
      TerminalArchived{},
      hasMarkers,
      liveIdValid,
      True{},
      Some{HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}}}
    }
  ) == LiveDec{None{}, False{}, True{}, True{}, LiveOrArchive{}} : LiveEntryDecision}

def state_a_admit_if_clean_hop(hasMarkers, liveIdValid):
  {==}

law state_a_admitted_only_if_all_checks_pass:
  for hasMarkers: Bool
  for liveIdValid: Bool
  for +h: HopObservation
  for hadmit: {
    live_entry_admit_state_a(
      decide_live_leaf_entry(
        LiveObs{False{}, False{}, True{}, TerminalArchived{}, hasMarkers, liveIdValid, True{}, Some{h}}
      )
    ) == True{} : Bool
  }
  {h == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation}

def state_a_admitted_only_if_all_checks_pass(hasMarkers, liveIdValid, h, hadmit):
  match h:
    case HopObs{True{}, a, b, c, d, e, f, g, k}:
      Empty.absurd(
        {HopObs{True{}, a, b, c, d, e, f, g, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, False{}, b, c, d, e, f, g, k}:
      Empty.absurd(
        {HopObs{False{}, False{}, b, c, d, e, f, g, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, False{}, c, d, e, f, g, k}:
      Empty.absurd(
        {HopObs{False{}, True{}, False{}, c, d, e, f, g, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, False{}, d, e, f, g, k}:
      Empty.absurd(
        {HopObs{False{}, True{}, True{}, False{}, d, e, f, g, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, True{}, False{}, e, f, g, k}:
      Empty.absurd(
        {HopObs{False{}, True{}, True{}, True{}, False{}, e, f, g, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, True{}, True{}, False{}, f, g, k}:
      Empty.absurd(
        {HopObs{False{}, True{}, True{}, True{}, True{}, False{}, f, g, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}, k}:
      Empty.absurd(
        {HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, True{}, k}:
      Empty.absurd(
        {HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, True{}, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, False{}, k}:
      Empty.absurd(
        {HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, False{}, k} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}}:
      Empty.absurd(
        {HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}} == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation},
        false_ne_true(hadmit)
      )
    case HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}}:
      {==}

# Claim 2 top-level theorem
law inv_m3n2y5_require_all_and_state_a:
  for +liveReopened: Bool
  for +locKind: LocatorObservationKind
  for +hasMarkers: Bool
  for +liveIdValid: Bool
  for +termValid: Bool
  for +stateA: Maybe<&2, HopObservation>
  for +hops: List<&2, HopObservation>
  for +h: HopObservation
  for hadmit: {
    live_entry_admit_state_a(
      decide_live_leaf_entry(
        LiveObs{False{}, False{}, True{}, TerminalArchived{}, hasMarkers, liveIdValid, True{}, Some{h}}
      )
    ) == True{} : Bool
  }
  {evaluate_leaf_expansion(
    LiveObs{True{}, False{}, liveReopened, locKind, hasMarkers, liveIdValid, termValid, stateA},
    hops
  ) == ChainDec{Some{LiveNotLanded{}}, False{}, False{}, Nil{}, LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
  & {decide_live_leaf_entry(
    LiveObs{
      False{},
      False{},
      True{},
      TerminalArchived{},
      hasMarkers,
      liveIdValid,
      True{},
      Some{HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}}}
    }
  ) == LiveDec{None{}, False{}, True{}, True{}, LiveOrArchive{}} : LiveEntryDecision}
  & {h == HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}} : HopObservation}

def inv_m3n2y5_require_all_and_state_a(
  liveReopened, locKind, hasMarkers, liveIdValid, termValid, stateA, hops, h, hadmit
):
  (
    require_all_unlanded_always_refuses(liveReopened, locKind, hasMarkers, liveIdValid, termValid, stateA, hops),
    (
      state_a_admit_if_clean_hop(hasMarkers, liveIdValid),
      state_a_admitted_only_if_all_checks_pass(hasMarkers, liveIdValid, h, hadmit)
    )
  )

# ====================================================================
# CLAIM 3 (INV-M3N2Y5): Positive completeness, traversal across verified
# worktree_abandon & off-tip hops (rejecting malformed completed cleanup),
# and strict ArchiveOnly PR authority isolation
# ====================================================================

def clean_hop() -> HopObservation:
  HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}}

def replicate_clean_hops(n: Nat) -> List<&2, HopObservation>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      clean_hop() <> replicate_clean_hops(k)

law eval_clean_hops_admits_all:
  for +n: Nat
  for +idx: Nat
  {eval_hops(replicate_clean_hops(n), idx) == HopsOk{index_range(n, idx)} : HopsOutcome}

def eval_clean_hops_admits_all(n, idx):
  match n:
    case 0n:
      {==}
    case 1n+k:
      %Equal.sym(HopsOutcome, eval_hops(replicate_clean_hops(k), 1n+idx), HopsOk{index_range(k, 1n+idx)}, eval_clean_hops_admits_all(k, 1n+idx)) : {
        cons_hop_index(_, idx) == HopsOk{idx <> index_range(k, 1n+idx)} : HopsOutcome
      }
      {==}

law positive_completeness_addressable:
  for requireAll: Bool
  for hasMarkers: Bool
  for termValid: Bool
  for stateA: Maybe<&2, HopObservation>
  for +n: Nat
  {evaluate_leaf_expansion(
    LiveObs{requireAll, True{}, False{}, Addressable{}, hasMarkers, True{}, termValid, stateA},
    replicate_clean_hops(n)
  ) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}

def positive_completeness_addressable(requireAll, hasMarkers, termValid, stateA, n):
  match requireAll:
    case True{}:
      %Equal.sym(HopsOutcome, eval_hops(replicate_clean_hops(n), 0n), HopsOk{index_range(n, 0n)}, eval_clean_hops_admits_all(n, 0n)) : {
        finish_chain_with_hops(_, True{}, False{}) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision
      }
      {==}
    case False{}:
      %Equal.sym(HopsOutcome, eval_hops(replicate_clean_hops(n), 0n), HopsOk{index_range(n, 0n)}, eval_clean_hops_admits_all(n, 0n)) : {
        finish_chain_with_hops(_, True{}, False{}) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision
      }
      {==}

law positive_completeness_terminal:
  for requireAll: Bool
  for hasMarkers: Bool
  for liveIdValid: Bool
  for stateA: Maybe<&2, HopObservation>
  for +n: Nat
  {evaluate_leaf_expansion(
    LiveObs{requireAll, True{}, False{}, TerminalArchived{}, hasMarkers, liveIdValid, True{}, stateA},
    replicate_clean_hops(n)
  ) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}

def positive_completeness_terminal(requireAll, hasMarkers, liveIdValid, stateA, n):
  match requireAll:
    case True{}:
      %Equal.sym(HopsOutcome, eval_hops(replicate_clean_hops(n), 0n), HopsOk{index_range(n, 0n)}, eval_clean_hops_admits_all(n, 0n)) : {
        finish_chain_with_hops(_, True{}, False{}) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision
      }
      {==}
    case False{}:
      %Equal.sym(HopsOutcome, eval_hops(replicate_clean_hops(n), 0n), HopsOk{index_range(n, 0n)}, eval_clean_hops_admits_all(n, 0n)) : {
        finish_chain_with_hops(_, True{}, False{}) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision
      }
      {==}

law abandon_hop_skips_and_continues:
  for intDone: Bool
  for metaOk: Bool
  for readable: Bool
  for codeTip: Bool
  for memTip: Bool
  for baseOk: Bool
  for rest: List<&2, HopObservation>
  for idx: Nat
  {eval_hops(
    HopObs{False{}, True{}, False{}, intDone, metaOk, readable, codeTip, memTip, baseOk} <> rest,
    idx
  ) == eval_hops(rest, 1n+idx) : HopsOutcome}

def abandon_hop_skips_and_continues(intDone, metaOk, readable, codeTip, memTip, baseOk, rest, idx):
  {==}

law off_tip_both_false_skips_and_continues:
  for baseOk: Bool
  for rest: List<&2, HopObservation>
  for idx: Nat
  {eval_hops(
    HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, False{}, baseOk} <> rest,
    idx
  ) == eval_hops(rest, 1n+idx) : HopsOutcome}

def off_tip_both_false_skips_and_continues(baseOk, rest, idx):
  {==}

law malformed_completed_cleanup_refuses:
  for readable: Bool
  for codeTip: Bool
  for memTip: Bool
  for baseOk: Bool
  {classify_archived_hop(
    HopObs{False{}, True{}, True{}, True{}, False{}, readable, codeTip, memTip, baseOk}
  ) == HopDec{Refuse{}, Some{CleanupContractMalformed{}}} : HopDecision}
  & {classify_archived_hop(
    HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}}
  ) == HopDec{Refuse{}, Some{CleanupContractMalformed{}}} : HopDecision}

def malformed_completed_cleanup_refuses(readable, codeTip, memTip, baseOk):
  ({==}, {==})

law finish_chain_with_hops_always_archive_only:
  for o: HopsOutcome
  for admitLive: Bool
  for admitStateA: Bool
  {chain_archived_source(finish_chain_with_hops(o, admitLive, admitStateA)) == ArchiveOnly{} : AuthoritySource}

def finish_chain_with_hops_always_archive_only(o, admitLive, admitStateA):
  match o:
    case HopsRefused{_}:
      {==}
    case HopsOk{_}:
      {==}

law finish_chain_always_archive_only:
  for entry: LiveEntryDecision
  for hops: List<&2, HopObservation>
  {chain_archived_source(finish_chain_with_entry(entry, hops)) == ArchiveOnly{} : AuthoritySource}

def finish_chain_always_archive_only(entry, hops):
  match entry:
    case LiveDec{Some{_}, _, _, _, _}:
      {==}
    case LiveDec{None{}, _, _, False{}, _}:
      {==}
    case LiveDec{None{}, admitLive, admitStateA, True{}, _}:
      finish_chain_with_hops_always_archive_only(eval_hops(hops, 0n), admitLive, admitStateA)

# Claim 3 top-level theorem
law inv_m3n2y5_completeness_traversal_and_archive_only:
  for +requireAll: Bool
  for +hasMarkers: Bool
  for +termValid: Bool
  for +liveIdValid: Bool
  for +stateA: Maybe<&2, HopObservation>
  for +n: Nat
  for +intDone: Bool
  for +metaOk: Bool
  for +readable: Bool
  for +codeTip: Bool
  for +memTip: Bool
  for +baseOk: Bool
  for +rest: List<&2, HopObservation>
  for +idx: Nat
  for +live: LiveLeafObservation
  for +hops: List<&2, HopObservation>
  ({evaluate_leaf_expansion(
      LiveObs{requireAll, True{}, False{}, Addressable{}, hasMarkers, True{}, termValid, stateA},
      replicate_clean_hops(n)
    ) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision}
    & {evaluate_leaf_expansion(
      LiveObs{requireAll, True{}, False{}, TerminalArchived{}, hasMarkers, liveIdValid, True{}, stateA},
      replicate_clean_hops(n)
    ) == ChainDec{None{}, True{}, False{}, index_range(n, 0n), LiveOrArchive{}, ArchiveOnly{}} : ChainExpansionDecision})
  & {eval_hops(
      HopObs{False{}, True{}, False{}, intDone, metaOk, readable, codeTip, memTip, baseOk} <> rest,
      idx
    ) == eval_hops(rest, 1n+idx) : HopsOutcome}
  & {eval_hops(
      HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, False{}, baseOk} <> rest,
      idx
    ) == eval_hops(rest, 1n+idx) : HopsOutcome}
  & ({classify_archived_hop(
      HopObs{False{}, True{}, True{}, True{}, False{}, readable, codeTip, memTip, baseOk}
    ) == HopDec{Refuse{}, Some{CleanupContractMalformed{}}} : HopDecision}
    & {classify_archived_hop(
      HopObs{False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}, False{}}
    ) == HopDec{Refuse{}, Some{CleanupContractMalformed{}}} : HopDecision})
  & {select_authority_source(False{}) == ArchiveOnly{} : AuthoritySource}
  & {chain_archived_source(evaluate_leaf_expansion(live, hops)) == ArchiveOnly{} : AuthoritySource}

def inv_m3n2y5_completeness_traversal_and_archive_only(
  requireAll, hasMarkers, termValid, liveIdValid, stateA, n,
  intDone, metaOk, readable, codeTip, memTip, baseOk, rest, idx,
  live, hops
):
  (
    (
      positive_completeness_addressable(requireAll, hasMarkers, termValid, stateA, n),
      positive_completeness_terminal(requireAll, hasMarkers, liveIdValid, stateA, n)
    ),
    (
      abandon_hop_skips_and_continues(intDone, metaOk, readable, codeTip, memTip, baseOk, rest, idx),
      (
        off_tip_both_false_skips_and_continues(baseOk, rest, idx),
        (
          malformed_completed_cleanup_refuses(readable, codeTip, memTip, baseOk),
          (
            {==},
            finish_chain_always_archive_only(decide_live_leaf_entry(live), hops)
          )
        )
      )
    )
  )

# ====================================================================
# CLAIM 4 (INV-M3N2Y5): Authority Non-Widening over arbitrary item lists
# ====================================================================

law bool_or_assoc:
  for a: Bool
  for b: Bool
  for c: Bool
  {bool_or(bool_or(a, b), c) == bool_or(a, bool_or(b, c)) : Bool}

def bool_or_assoc(a, b, c):
  match a:
    case True{}:
      {==}
    case False{}:
      {==}

law nat_mem_append:
  for +x: Nat
  for +xs: List<&2, Nat>
  for +ys: List<&2, Nat>
  {nat_mem(x, list_append_nat(xs, ys)) == bool_or(nat_mem(x, xs), nat_mem(x, ys)) : Bool}

def nat_mem_append(x, xs, ys):
  match xs:
    case Nil{}:
      {==}
    case +h <> +t:
      %Equal.sym(Bool, nat_mem(x, list_append_nat(t, ys)), bool_or(nat_mem(x, t), nat_mem(x, ys)), nat_mem_append(x, t, ys)) : {bool_or(nat_eq(x, h), _) == bool_or(bool_or(nat_eq(x, h), nat_mem(x, t)), nat_mem(x, ys)) : Bool}
      Equal.sym(
        Bool,
        bool_or(bool_or(nat_eq(x, h), nat_mem(x, t)), nat_mem(x, ys)),
        bool_or(nat_eq(x, h), bool_or(nat_mem(x, t), nat_mem(x, ys))),
        bool_or_assoc(nat_eq(x, h), nat_mem(x, t), nat_mem(x, ys))
      )

law mem_collect_admitted_eq:
  for +x: Nat
  for +gens: List<&2, GenItems>
  {nat_mem(x, collect_admitted_gen_items(gens)) == mem_in_admitted_gens(x, gens) : Bool}

def mem_collect_admitted_eq(x, gens):
  match gens:
    case Nil{}:
      {==}
    case GenEntry{True{}, +items} <> +rest:
      Equal.trans(
        Bool,
        nat_mem(x, list_append_nat(items, collect_admitted_gen_items(rest))),
        bool_or(nat_mem(x, items), nat_mem(x, collect_admitted_gen_items(rest))),
        bool_or(nat_mem(x, items), mem_in_admitted_gens(x, rest)),
        nat_mem_append(x, items, collect_admitted_gen_items(rest)),
        Equal.cong(
          Bool,
          Bool,
          b => bool_or(nat_mem(x, items), b),
          nat_mem(x, collect_admitted_gen_items(rest)),
          mem_in_admitted_gens(x, rest),
          mem_collect_admitted_eq(x, rest)
        )
      )
    case GenEntry{False{}, _} <> rest:
      mem_collect_admitted_eq(x, rest)

law admitted_items_origin_exact:
  for +x: Nat
  for +series: List<&2, Nat>
  for +gens: List<&2, GenItems>
  {nat_mem(x, admitted_generation_items(series, gens)) == bool_or(nat_mem(x, series), mem_in_admitted_gens(x, gens)) : Bool}

def admitted_items_origin_exact(x, series, gens):
  Equal.trans(
    Bool,
    nat_mem(x, list_append_nat(series, collect_admitted_gen_items(gens))),
    bool_or(nat_mem(x, series), nat_mem(x, collect_admitted_gen_items(gens))),
    bool_or(nat_mem(x, series), mem_in_admitted_gens(x, gens)),
    nat_mem_append(x, series, collect_admitted_gen_items(gens)),
    Equal.cong(
      Bool,
      Bool,
      b => bool_or(nat_mem(x, series), b),
      nat_mem(x, collect_admitted_gen_items(gens)),
      mem_in_admitted_gens(x, gens),
      mem_collect_admitted_eq(x, gens)
    )
  )

law excluded_gen_contributes_zero:
  for series: List<&2, Nat>
  for items: List<&2, Nat>
  for rest: List<&2, GenItems>
  {admitted_generation_items(series, GenEntry{False{}, items} <> rest) == admitted_generation_items(series, rest) : List<&2, Nat>}

def excluded_gen_contributes_zero(series, items, rest):
  {==}

law abandoned_unlanded_offtip_not_admitted:
  for intDone: Bool
  for metaOk: Bool
  for readable: Bool
  for codeTip: Bool
  for memTip: Bool
  for baseOk: Bool
  {hop_is_admitted(HopObs{False{}, True{}, False{}, intDone, metaOk, readable, codeTip, memTip, baseOk}) == False{} : Bool}
  & {hop_is_admitted(HopObs{False{}, True{}, True{}, False{}, metaOk, readable, codeTip, memTip, baseOk}) == False{} : Bool}
  & {hop_is_admitted(HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, False{}, baseOk}) == False{} : Bool}

def abandoned_unlanded_offtip_not_admitted(intDone, metaOk, readable, codeTip, memTip, baseOk):
  ({==}, ({==}, {==}))

# Claim 4 top-level theorem
law inv_m3n2y5_authority_non_widening:
  for +x: Nat
  for +series: List<&2, Nat>
  for +items: List<&2, Nat>
  for +gens: List<&2, GenItems>
  for +intDone: Bool
  for +metaOk: Bool
  for +readable: Bool
  for +codeTip: Bool
  for +memTip: Bool
  for +baseOk: Bool
  {nat_mem(x, admitted_generation_items(series, gens)) == bool_or(nat_mem(x, series), mem_in_admitted_gens(x, gens)) : Bool}
  & {admitted_generation_items(series, GenEntry{False{}, items} <> gens) == admitted_generation_items(series, gens) : List<&2, Nat>}
  & ({hop_is_admitted(HopObs{False{}, True{}, False{}, intDone, metaOk, readable, codeTip, memTip, baseOk}) == False{} : Bool}
    & {hop_is_admitted(HopObs{False{}, True{}, True{}, False{}, metaOk, readable, codeTip, memTip, baseOk}) == False{} : Bool}
    & {hop_is_admitted(HopObs{False{}, True{}, True{}, True{}, True{}, True{}, False{}, False{}, baseOk}) == False{} : Bool})

def inv_m3n2y5_authority_non_widening(
  x, series, items, gens, intDone, metaOk, readable, codeTip, memTip, baseOk
):
  (
    admitted_items_origin_exact(x, series, gens),
    (
      excluded_gen_contributes_zero(series, items, gens),
      abandoned_unlanded_offtip_not_admitted(intDone, metaOk, readable, codeTip, memTip, baseOk)
    )
  )

# ====================================================================
# CLAIM 5 (INV-0GV8PA): Arbitrary k-generation monotone cutoff B
# prefix partitioning
# ====================================================================

def all_false_flags(flags: List<&2, Bool>) -> Bool:
  match flags:
    case Nil{}:
      True{}
    case True{} <> _:
      False{}
    case False{} <> t:
      all_false_flags(t)

def count_leading_true(flags: List<&2, Bool>) -> Nat:
  match flags:
    case Nil{}:
      0n
    case False{} <> _:
      0n
    case True{} <> t:
      1n+count_leading_true(t)

def drop_leading_true(flags: List<&2, Bool>) -> List<&2, Bool>:
  match flags:
    case Nil{}:
      Nil{}
    case False{} <> t:
      False{} <> t
    case True{} <> t:
      drop_leading_true(t)

def is_monotone_flags(flags: List<&2, Bool>) -> Bool:
  all_false_flags(drop_leading_true(flags))

law nat_add_succ_r:
  for +a: Nat
  for +b: Nat
  {Nat.add(1n+a, b) == Nat.add(a, 1n+b) : Nat}

def nat_add_succ_r(a, b):
  match a:
    case 0n:
      {==}
    case 1n+ap:
      Equal.cong(Nat, Nat, n => 1n+n, Nat.add(1n+ap, b), Nat.add(ap, 1n+b), nat_add_succ_r(ap, b))

law nat_add_zero_r:
  for +a: Nat
  {Nat.add(a, 0n) == a : Nat}

def nat_add_zero_r(a):
  match a:
    case 0n:
      {==}
    case 1n+ap:
      Equal.cong(Nat, Nat, n => 1n+n, Nat.add(ap, 0n), ap, nat_add_zero_r(ap))

law index_range_append:
  for +a: Nat
  for +b: Nat
  for +start: Nat
  {list_append_nat(index_range(a, start), index_range(b, Nat.add(start, a))) == index_range(Nat.add(a, b), start) : List<&2, Nat>}

def index_range_append(a, b, start):
  match a:
    case 0n:
      %Equal.sym(Nat, Nat.add(start, 0n), start, nat_add_zero_r(start)) : {index_range(b, _) == index_range(b, start) : List<&2, Nat>}
      {==}
    case 1n+ak:
      %nat_add_succ_r(start, ak) : {
        start <> list_append_nat(index_range(ak, 1n+start), index_range(b, _)) == start <> index_range(Nat.add(ak, b), 1n+start) : List<&2, Nat>
      }
      Equal.cong(
        List<&2, Nat>,
        List<&2, Nat>,
        t => start <> t,
        list_append_nat(index_range(ak, 1n+start), index_range(b, Nat.add(1n+start, ak))),
        index_range(Nat.add(ak, b), 1n+start),
        index_range_append(ak, b, 1n+start)
      )

law len_split_leading_true:
  for +flags: List<&2, Bool>
  {Nat.add(count_leading_true(flags), list_len_bool(drop_leading_true(flags))) == list_len_bool(flags) : Nat}

def len_split_leading_true(flags):
  match flags:
    case Nil{}:
      {==}
    case False{} <> _:
      {==}
    case True{} <> +t:
      Equal.cong(
        Nat,
        Nat,
        n => 1n+n,
        Nat.add(count_leading_true(t), list_len_bool(drop_leading_true(t))),
        list_len_bool(t),
        len_split_leading_true(t)
      )

law partition_go_seen_pending_all_false:
  for +flags: List<&2, Bool>
  for +idx: Nat
  for hall: {all_false_flags(flags) == True{} : Bool}
  {partition_cutoff_go(flags, idx, True{}) == Some{CutoffIdx{Nil{}, index_range(list_len_bool(flags), idx)}} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_seen_pending_all_false(flags, idx, hall):
  match flags:
    case Nil{}:
      {==}
    case True{} <> t:
      Empty.absurd(
        {None{} == Some{CutoffIdx{Nil{}, idx <> index_range(list_len_bool(t), 1n+idx)}} : Maybe<&2, CutoffPrefixIndices>},
        false_ne_true(hall)
      )
    case False{} <> +t:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(t, 1n+idx, True{}),
        Some{CutoffIdx{Nil{}, index_range(list_len_bool(t), 1n+idx)}},
        partition_go_seen_pending_all_false(t, 1n+idx, hall)
      ) : {
        cons_pend(_, idx) == Some{CutoffIdx{Nil{}, idx <> index_range(list_len_bool(t), 1n+idx)}} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

law partition_go_seen_pending_not_all_false:
  for +flags: List<&2, Bool>
  for +idx: Nat
  for hnot: {all_false_flags(flags) == False{} : Bool}
  {partition_cutoff_go(flags, idx, True{}) == None{} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_seen_pending_not_all_false(flags, idx, hnot):
  match flags:
    case Nil{}:
      Empty.absurd(
        {Some{CutoffIdx{Nil{}, Nil{}}} == None{} : Maybe<&2, CutoffPrefixIndices>},
        true_ne_false(hnot)
      )
    case True{} <> _:
      {==}
    case False{} <> +t:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(t, 1n+idx, True{}),
        None{},
        partition_go_seen_pending_not_all_false(t, 1n+idx, hnot)
      ) : {
        cons_pend(_, idx) == None{} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

law partition_go_monotone_characterize:
  for +flags: List<&2, Bool>
  for +idx: Nat
  for hmono: {is_monotone_flags(flags) == True{} : Bool}
  {partition_cutoff_go(flags, idx, False{}) == Some{CutoffIdx{
    index_range(count_leading_true(flags), idx),
    index_range(list_len_bool(drop_leading_true(flags)), Nat.add(idx, count_leading_true(flags)))
  }} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_monotone_characterize(flags, idx, hmono):
  match flags:
    case Nil{}:
      %Equal.sym(Nat, Nat.add(idx, 0n), idx, nat_add_zero_r(idx)) : {
        Some{CutoffIdx{Nil{}, Nil{}}} == Some{CutoffIdx{Nil{}, index_range(0n, _)}} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}
    case False{} <> +t:
      %Equal.sym(Nat, Nat.add(idx, 0n), idx, nat_add_zero_r(idx)) : {
        cons_pend(partition_cutoff_go(t, 1n+idx, True{}), idx) == Some{CutoffIdx{Nil{}, index_range(1n+list_len_bool(t), _)}} : Maybe<&2, CutoffPrefixIndices>
      }
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(t, 1n+idx, True{}),
        Some{CutoffIdx{Nil{}, index_range(list_len_bool(t), 1n+idx)}},
        partition_go_seen_pending_all_false(t, 1n+idx, hmono)
      ) : {
        cons_pend(_, idx) == Some{CutoffIdx{Nil{}, idx <> index_range(list_len_bool(t), 1n+idx)}} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}
    case True{} <> +t:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(t, 1n+idx, False{}),
        Some{CutoffIdx{
          index_range(count_leading_true(t), 1n+idx),
          index_range(list_len_bool(drop_leading_true(t)), Nat.add(1n+idx, count_leading_true(t)))
        }},
        partition_go_monotone_characterize(t, 1n+idx, hmono)
      ) : {
        cons_hist(_, idx) == Some{CutoffIdx{
          idx <> index_range(count_leading_true(t), 1n+idx),
          index_range(list_len_bool(drop_leading_true(t)), Nat.add(idx, 1n+count_leading_true(t)))
        }} : Maybe<&2, CutoffPrefixIndices>
      }
      %Equal.sym(Nat, Nat.add(1n+idx, count_leading_true(t)), Nat.add(idx, 1n+count_leading_true(t)), nat_add_succ_r(idx, count_leading_true(t))) : {
        Some{CutoffIdx{
          idx <> index_range(count_leading_true(t), 1n+idx),
          index_range(list_len_bool(drop_leading_true(t)), _)
        }} == Some{CutoffIdx{
          idx <> index_range(count_leading_true(t), 1n+idx),
          index_range(list_len_bool(drop_leading_true(t)), Nat.add(idx, 1n+count_leading_true(t)))
        }} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

law partition_go_non_monotone_characterize:
  for +flags: List<&2, Bool>
  for +idx: Nat
  for hnot: {is_monotone_flags(flags) == False{} : Bool}
  {partition_cutoff_go(flags, idx, False{}) == None{} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_non_monotone_characterize(flags, idx, hnot):
  match flags:
    case Nil{}:
      Empty.absurd(
        {Some{CutoffIdx{Nil{}, Nil{}}} == None{} : Maybe<&2, CutoffPrefixIndices>},
        true_ne_false(hnot)
      )
    case False{} <> +t:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(t, 1n+idx, True{}),
        None{},
        partition_go_seen_pending_not_all_false(t, 1n+idx, hnot)
      ) : {
        cons_pend(_, idx) == None{} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}
    case True{} <> +t:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(t, 1n+idx, False{}),
        None{},
        partition_go_non_monotone_characterize(t, 1n+idx, hnot)
      ) : {
        cons_hist(_, idx) == None{} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

law partition_go_concat_dispatch:
  for mono: Bool
  for +flags: List<&2, Bool>
  for +idx: Nat
  for +hist: List<&2, Nat>
  for +pend: List<&2, Nat>
  for hmono: {is_monotone_flags(flags) == mono : Bool}
  for heq: {partition_cutoff_go(flags, idx, False{}) == Some{CutoffIdx{hist, pend}} : Maybe<&2, CutoffPrefixIndices>}
  {list_append_nat(hist, pend) == index_range(list_len_bool(flags), idx) : List<&2, Nat>}

def partition_go_concat_dispatch(mono, flags, idx, hist, pend, hmono, heq):
  match mono:
    case False{}:
      none_eq = Equal.trans(
        Maybe<&2, CutoffPrefixIndices>,
        None{},
        partition_cutoff_go(flags, idx, False{}),
        Some{CutoffIdx{hist, pend}},
        Equal.sym(
          Maybe<&2, CutoffPrefixIndices>,
          partition_cutoff_go(flags, idx, False{}),
          None{},
          partition_go_non_monotone_characterize(flags, idx, hmono)
        ),
        heq
      )
      Empty.absurd(
        {list_append_nat(hist, pend) == index_range(list_len_bool(flags), idx) : List<&2, Nat>},
        none_ne_some_cutoff(CutoffIdx{hist, pend}, none_eq)
      )
    case True{}:
      char_eq = partition_go_monotone_characterize(flags, idx, hmono)
      pair_eq = Equal.trans(
        Maybe<&2, CutoffPrefixIndices>,
        Some{CutoffIdx{hist, pend}},
        partition_cutoff_go(flags, idx, False{}),
        Some{CutoffIdx{
          index_range(count_leading_true(flags), idx),
          index_range(list_len_bool(drop_leading_true(flags)), Nat.add(idx, count_leading_true(flags)))
        }},
        Equal.sym(
          Maybe<&2, CutoffPrefixIndices>,
          partition_cutoff_go(flags, idx, False{}),
          Some{CutoffIdx{hist, pend}},
          heq
        ),
        char_eq
      )
      concat_eq = Equal.cong(
        Maybe<&2, CutoffPrefixIndices>,
        List<&2, Nat>,
        m => extract_cutoff_concat(m),
        Some{CutoffIdx{hist, pend}},
        Some{CutoffIdx{
          index_range(count_leading_true(flags), idx),
          index_range(list_len_bool(drop_leading_true(flags)), Nat.add(idx, count_leading_true(flags)))
        }},
        pair_eq
      )
      app_eq = index_range_append(
        count_leading_true(flags),
        list_len_bool(drop_leading_true(flags)),
        idx
      )
      len_eq = Equal.cong(
        Nat,
        List<&2, Nat>,
        n => index_range(n, idx),
        Nat.add(count_leading_true(flags), list_len_bool(drop_leading_true(flags))),
        list_len_bool(flags),
        len_split_leading_true(flags)
      )
      Equal.trans(
        List<&2, Nat>,
        list_append_nat(hist, pend),
        list_append_nat(
          index_range(count_leading_true(flags), idx),
          index_range(list_len_bool(drop_leading_true(flags)), Nat.add(idx, count_leading_true(flags)))
        ),
        index_range(list_len_bool(flags), idx),
        concat_eq,
        Equal.trans(
          List<&2, Nat>,
          list_append_nat(
            index_range(count_leading_true(flags), idx),
            index_range(list_len_bool(drop_leading_true(flags)), Nat.add(idx, count_leading_true(flags)))
          ),
          index_range(Nat.add(count_leading_true(flags), list_len_bool(drop_leading_true(flags))), idx),
          index_range(list_len_bool(flags), idx),
          app_eq,
          len_eq
        )
      )

law partition_go_concat_preserves_order:
  for +flags: List<&2, Bool>
  for +idx: Nat
  for +hist: List<&2, Nat>
  for +pend: List<&2, Nat>
  for heq: {partition_cutoff_go(flags, idx, False{}) == Some{CutoffIdx{hist, pend}} : Maybe<&2, CutoffPrefixIndices>}
  {list_append_nat(hist, pend) == index_range(list_len_bool(flags), idx) : List<&2, Nat>}

def partition_go_concat_preserves_order(flags, idx, hist, pend, heq):
  partition_go_concat_dispatch(is_monotone_flags(flags), flags, idx, hist, pend, {==}, heq)

law partition_go_true_after_pending_is_none:
  for +mid: List<&2, Bool>
  for +suf: List<&2, Bool>
  for +idx: Nat
  {partition_cutoff_go(list_append_bool(mid, True{} <> suf), idx, True{}) == None{} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_true_after_pending_is_none(mid, suf, idx):
  match mid:
    case Nil{}:
      {==}
    case True{} <> _:
      {==}
    case False{} <> +t:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(list_append_bool(t, True{} <> suf), 1n+idx, True{}),
        None{},
        partition_go_true_after_pending_is_none(t, suf, 1n+idx)
      ) : {
        cons_pend(_, idx) == None{} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

law partition_go_non_monotone_returns_none:
  for +pre: List<&2, Bool>
  for +mid: List<&2, Bool>
  for +suf: List<&2, Bool>
  for +idx: Nat
  for seen: Bool
  {partition_cutoff_go(list_append_bool(pre, False{} <> list_append_bool(mid, True{} <> suf)), idx, seen) == None{} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_non_monotone_returns_none(pre, mid, suf, idx, seen):
  match pre:
    case Nil{}:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(list_append_bool(mid, True{} <> suf), 1n+idx, True{}),
        None{},
        partition_go_true_after_pending_is_none(mid, suf, 1n+idx)
      ) : {
        cons_pend(_, idx) == None{} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}
    case True{} <> +t:
      match seen:
        case True{}:
          {==}
        case False{}:
          %Equal.sym(
            Maybe<&2, CutoffPrefixIndices>,
            partition_cutoff_go(list_append_bool(t, False{} <> list_append_bool(mid, True{} <> suf)), 1n+idx, False{}),
            None{},
            partition_go_non_monotone_returns_none(t, mid, suf, 1n+idx, False{})
          ) : {
            cons_hist(_, idx) == None{} : Maybe<&2, CutoffPrefixIndices>
          }
          {==}
    case False{} <> +t:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(list_append_bool(t, False{} <> list_append_bool(mid, True{} <> suf)), 1n+idx, True{}),
        None{},
        partition_go_non_monotone_returns_none(t, mid, suf, 1n+idx, True{})
      ) : {
        cons_pend(_, idx) == None{} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

law partition_go_all_false_exact:
  for +p: Nat
  for +idx: Nat
  for seen: Bool
  {partition_cutoff_go(replicate_bool(p, False{}), idx, seen) == Some{CutoffIdx{Nil{}, index_range(p, idx)}} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_all_false_exact(p, idx, seen):
  match p:
    case 0n:
      {==}
    case 1n+q:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(replicate_bool(q, False{}), 1n+idx, True{}),
        Some{CutoffIdx{Nil{}, index_range(q, 1n+idx)}},
        partition_go_all_false_exact(q, 1n+idx, True{})
      ) : {
        cons_pend(_, idx) == Some{CutoffIdx{Nil{}, idx <> index_range(q, 1n+idx)}} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

law partition_go_monotone_exact:
  for +h: Nat
  for +p: Nat
  for +idx: Nat
  {partition_cutoff_go(
    list_append_bool(replicate_bool(h, True{}), replicate_bool(p, False{})),
    idx,
    False{}
  ) == Some{CutoffIdx{index_range(h, idx), index_range(p, Nat.add(idx, h))}} : Maybe<&2, CutoffPrefixIndices>}

def partition_go_monotone_exact(h, p, idx):
  match h:
    case 0n:
      %Equal.sym(Nat, Nat.add(idx, 0n), idx, nat_add_zero_r(idx)) : {
        partition_cutoff_go(replicate_bool(p, False{}), idx, False{}) == Some{CutoffIdx{Nil{}, index_range(p, _)}} : Maybe<&2, CutoffPrefixIndices>
      }
      partition_go_all_false_exact(p, idx, False{})
    case 1n+hk:
      %Equal.sym(
        Maybe<&2, CutoffPrefixIndices>,
        partition_cutoff_go(list_append_bool(replicate_bool(hk, True{}), replicate_bool(p, False{})), 1n+idx, False{}),
        Some{CutoffIdx{index_range(hk, 1n+idx), index_range(p, Nat.add(1n+idx, hk))}},
        partition_go_monotone_exact(hk, p, 1n+idx)
      ) : {
        cons_hist(_, idx) == Some{CutoffIdx{idx <> index_range(hk, 1n+idx), index_range(p, Nat.add(idx, 1n+hk))}} : Maybe<&2, CutoffPrefixIndices>
      }
      %Equal.sym(Nat, Nat.add(1n+idx, hk), Nat.add(idx, 1n+hk), nat_add_succ_r(idx, hk)) : {
        Some{CutoffIdx{idx <> index_range(hk, 1n+idx), index_range(p, _)}} == Some{CutoffIdx{idx <> index_range(hk, 1n+idx), index_range(p, Nat.add(idx, 1n+hk))}} : Maybe<&2, CutoffPrefixIndices>
      }
      {==}

# Claim 5 top-level theorem (INV-0GV8PA): arbitrary k-generation monotone cutoff B prefix partition
law inv_0gv8pa_monotone_cutoff_prefix_partition:
  for +flags: List<&2, Bool>
  for +hist: List<&2, Nat>
  for +pend: List<&2, Nat>
  for heq: {partition_cutoff_prefix_indices(flags) == Some{CutoffIdx{hist, pend}} : Maybe<&2, CutoffPrefixIndices>}
  for +pre: List<&2, Bool>
  for +mid: List<&2, Bool>
  for +suf: List<&2, Bool>
  for +h: Nat
  for +p: Nat
  {list_append_nat(hist, pend) == index_range(list_len_bool(flags), 0n) : List<&2, Nat>}
  & {partition_cutoff_prefix_indices(list_append_bool(pre, False{} <> list_append_bool(mid, True{} <> suf))) == None{} : Maybe<&2, CutoffPrefixIndices>}
  & {partition_cutoff_prefix_indices(list_append_bool(replicate_bool(h, True{}), replicate_bool(p, False{}))) == Some{CutoffIdx{index_range(h, 0n), index_range(p, h)}} : Maybe<&2, CutoffPrefixIndices>}

def inv_0gv8pa_monotone_cutoff_prefix_partition(flags, hist, pend, heq, pre, mid, suf, h, p):
  (
    partition_go_concat_preserves_order(flags, 0n, hist, pend, heq),
    (
      partition_go_non_monotone_returns_none(pre, mid, suf, 0n, False{}),
      partition_go_monotone_exact(h, p, 0n)
    )
  )
