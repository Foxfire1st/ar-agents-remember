import Base

# Formalization of INV-43Q4BS (rev 1):
# Durable FormalException bindings on FCL-* records require explicit Developer
# approval at leaf closeout, are read directly from paired Git memory by master
# landing and knowledge_read with status 'exception' (never 'verified'), and
# automatically revert to 'stale' on codeScope, assumption, or targetRevision drift.
#
# Realized by:
# - mcp/src/agents_remember/application/verification_impact/_exceptions.py
#     (eval_exception_binding, _check_exception_target,
#      _check_exception_assumptions, _check_exception_code_blobs)
# - mcp/src/agents_remember/application/verification_impact/reader_status.py
#     (formal_claim_read_status -> FormalEvidenceReader / _formal_evidence_builders.py)
# - mcp/src/agents_remember/application/knowledge_gate/formal_policy.py
#     (claim_findings, _task_doc_approves_exception, formal_summary)

# ---- 6-state formal evidence outcome ----

type EvidenceStatus is Data:
  Verified{}
  Stale{}
  Failed{}
  Unverified{}
  Exception{}
  Incomplete{}

# ---- FormalException binding state ----
# Models the six exact binding predicates from _exceptions.py and formal_policy.py:
# - developerApproved: explicit Developer approval on leaf TaskDocument with authorizer == "developer"
# - targetLive: covered target exists and is_live(status)
# - targetRevMatch: cand_target.revision == exc.boundTargetRevision
# - assumptionKeysAndRevsMatch: claim assumption set == boundAssumptionRevisions keys and all revisions match
# - codeScopeBlobsMatch: claim codeScope == boundCodeScopeBlobs keys and all candidate blobs exist and match
# - inputsComplete: all required snapshot inputs (target, assumptions, code blobs, manifest) are readable

type ExceptionBindingState is Data:
  BindingState{
    developerApproved: Bool,
    targetLive: Bool,
    targetRevMatch: Bool,
    assumptionKeysAndRevsMatch: Bool,
    codeScopeBlobsMatch: Bool,
    inputsComplete: Bool
  }

# ---- Result of _exceptions.py::eval_exception_binding ----

type BindingOutcome is Data:
  BindingValid{}
  BindingDrifted{}
  BindingIncomplete{}

# ---- Gate phase and gate verdict (formal_policy.py::claim_findings) ----

type GatePhase is Data:
  LeafCloseout{}
  MasterLanding{}

type GateVerdict is Data:
  GateAllowException{}
  GateBlockUnauthorized{}
  GateBlockStale{}
  GateBlockIncomplete{}

# ---- Core evaluators matching Python implementation ----

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

# Pure binding validity predicate over the 4 drift-sensitive dimensions
# (_check_exception_target, _check_exception_assumptions, _check_exception_code_blobs)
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

# Mirrors _exceptions.py::eval_exception_binding combined with engine.py incomplete precedence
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

# Mirrors engine.py::_finalize_claim + reader_status.py::formal_claim_read_status
# for a live formal claim carrying a FormalException
def eval_exception_read_status(st: ExceptionBindingState) -> EvidenceStatus:
  read_status_from_binding(eval_exception_binding(st))

# Mirrors engine.py::_finalize_claim for any live formal claim (with or without FormalException)
def eval_claim_status(
  hasException: Bool,
  st: ExceptionBindingState,
  claimFailed: Bool,
  claimHardStale: Bool
) -> EvidenceStatus:
  match hasException:
    case True{}:
      eval_exception_read_status(st)
    case False{}:
      match st:
        case BindingState{_, _, _, _, _, inputsComplete}:
          match inputsComplete:
            case False{}:
              Incomplete{}
            case True{}:
              match claimFailed:
                case True{}:
                  Failed{}
                case False{}:
                  match claimHardStale:
                    case True{}:
                      Stale{}
                    case False{}:
                      Verified{}

def gate_from_match(matched: Bool) -> GateVerdict:
  match matched:
    case True{}:
      GateAllowException{}
    case False{}:
      GateBlockStale{}

def eval_exception_gate_complete(
  phase: GatePhase,
  devApproved: Bool,
  targetLive: Bool,
  targetRevMatch: Bool,
  asmMatch: Bool,
  scopeMatch: Bool
) -> GateVerdict:
  match phase:
    case LeafCloseout{}:
      match devApproved:
        case False{}:
          GateBlockUnauthorized{}
        case True{}:
          gate_from_match(
            binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch)
          )
    case MasterLanding{}:
      gate_from_match(
        binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch)
      )

# Mirrors formal_policy.py::claim_findings for a live claim with FormalException:
# - LeafCloseout sets require_task_approval=True (checks _task_doc_approves_exception)
# - MasterLanding sets require_task_approval=False (reads FCL-*.exception from paired Git memory)
def eval_exception_gate(phase: GatePhase, st: ExceptionBindingState) -> GateVerdict:
  match st:
    case BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}:
      match inputsComplete:
        case False{}:
          GateBlockIncomplete{}
        case True{}:
          eval_exception_gate_complete(
            phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch
          )

# Maps a single-claim exception gate verdict to its 6-state evidence outcome
# (never Verified: admitted exception -> Exception, incomplete -> Incomplete, blocked -> Stale)
def gate_verdict_evidence(v: GateVerdict) -> EvidenceStatus:
  match v:
    case GateAllowException{}:
      Exception{}
    case GateBlockIncomplete{}:
      Incomplete{}
    case GateBlockUnauthorized{}:
      Stale{}
    case GateBlockStale{}:
      Stale{}

def eval_leaf_closeout_evidence(st: ExceptionBindingState) -> EvidenceStatus:
  gate_verdict_evidence(eval_exception_gate(LeafCloseout{}, st))

# Mirrors _formal_evidence_builders.py::aggregate_status:
# Exact severity precedence over a guarantee's live claims:
#   Incomplete > Failed > Stale > Exception > Verified > Unverified
def combine_claim_status(a: EvidenceStatus, b: EvidenceStatus) -> EvidenceStatus:
  match a:
    case Incomplete{}:
      Incomplete{}
    case Failed{}:
      match b:
        case Incomplete{}:
          Incomplete{}
        case _:
          Failed{}
    case Stale{}:
      match b:
        case Incomplete{}:
          Incomplete{}
        case Failed{}:
          Failed{}
        case _:
          Stale{}
    case Exception{}:
      match b:
        case Incomplete{}:
          Incomplete{}
        case Failed{}:
          Failed{}
        case Stale{}:
          Stale{}
        case _:
          Exception{}
    case Verified{}:
      match b:
        case Incomplete{}:
          Incomplete{}
        case Failed{}:
          Failed{}
        case Stale{}:
          Stale{}
        case Exception{}:
          Exception{}
        case Verified{}:
          Verified{}
        case Unverified{}:
          Verified{}
    case Unverified{}:
      b

def aggregate_claims_list(xs: List<&2, EvidenceStatus>) -> EvidenceStatus:
  match xs:
    case Nil{}:
      Unverified{}
    case h <> t:
      combine_claim_status(h, aggregate_claims_list(t))

def aggregate_guarantee_status(
  xs: List<&2, EvidenceStatus>,
  hasExtraIncomplete: Bool
) -> EvidenceStatus:
  match hasExtraIncomplete:
    case True{}:
      Incomplete{}
    case False{}:
      aggregate_claims_list(xs)

# ---- Constructor disjointness helpers (no opaque stubs) ----

def is_verified_type(s: EvidenceStatus) -> Type:
  match s:
    case Verified{}:
      Unit
    case _:
      Empty

def is_exception_type(s: EvidenceStatus) -> Type:
  match s:
    case Exception{}:
      Unit
    case _:
      Empty

def is_gate_allow_type(v: GateVerdict) -> Type:
  match v:
    case GateAllowException{}:
      Unit
    case _:
      Empty

law exception_ne_verified:
  for e: {Exception{} == Verified{} : EvidenceStatus}
  Empty

def exception_ne_verified(e):
  %e : is_exception_type(_)
  Unit{}

law stale_ne_verified:
  for e: {Stale{} == Verified{} : EvidenceStatus}
  Empty

def stale_ne_verified(e):
  %Equal.sym(EvidenceStatus, Stale{}, Verified{}, e) : is_verified_type(_)
  Unit{}

law failed_ne_verified:
  for e: {Failed{} == Verified{} : EvidenceStatus}
  Empty

def failed_ne_verified(e):
  %Equal.sym(EvidenceStatus, Failed{}, Verified{}, e) : is_verified_type(_)
  Unit{}

law incomplete_ne_verified:
  for e: {Incomplete{} == Verified{} : EvidenceStatus}
  Empty

def incomplete_ne_verified(e):
  %Equal.sym(EvidenceStatus, Incomplete{}, Verified{}, e) : is_verified_type(_)
  Unit{}

law stale_ne_exception:
  for e: {Stale{} == Exception{} : EvidenceStatus}
  Empty

def stale_ne_exception(e):
  %Equal.sym(EvidenceStatus, Stale{}, Exception{}, e) : is_exception_type(_)
  Unit{}

law incomplete_ne_exception:
  for e: {Incomplete{} == Exception{} : EvidenceStatus}
  Empty

def incomplete_ne_exception(e):
  %Equal.sym(EvidenceStatus, Incomplete{}, Exception{}, e) : is_exception_type(_)
  Unit{}

law block_unauth_ne_allow:
  for e: {GateBlockUnauthorized{} == GateAllowException{} : GateVerdict}
  Empty

def block_unauth_ne_allow(e):
  %Equal.sym(GateVerdict, GateBlockUnauthorized{}, GateAllowException{}, e) : is_gate_allow_type(_)
  Unit{}

law block_stale_ne_allow:
  for e: {GateBlockStale{} == GateAllowException{} : GateVerdict}
  Empty

def block_stale_ne_allow(e):
  %Equal.sym(GateVerdict, GateBlockStale{}, GateAllowException{}, e) : is_gate_allow_type(_)
  Unit{}

law block_incomplete_ne_allow:
  for e: {GateBlockIncomplete{} == GateAllowException{} : GateVerdict}
  Empty

def block_incomplete_ne_allow(e):
  %Equal.sym(GateVerdict, GateBlockIncomplete{}, GateAllowException{}, e) : is_gate_allow_type(_)
  Unit{}

# ---- Pillar 1: Non-self-authorization at leaf closeout ----

law leaf_closeout_blocks_without_developer_approval_complete:
  for targetLive: Bool
  for targetRevMatch: Bool
  for asmMatch: Bool
  for scopeMatch: Bool
  {eval_exception_gate(
    LeafCloseout{},
    BindingState{False{}, targetLive, targetRevMatch, asmMatch, scopeMatch, True{}}
  ) == GateBlockUnauthorized{} : GateVerdict}

def leaf_closeout_blocks_without_developer_approval_complete(
  targetLive, targetRevMatch, asmMatch, scopeMatch
):
  {==}

law leaf_closeout_never_allows_without_developer_approval:
  for targetLive: Bool
  for targetRevMatch: Bool
  for asmMatch: Bool
  for scopeMatch: Bool
  for inputsComplete: Bool
  for eq: {eval_exception_gate(
    LeafCloseout{},
    BindingState{False{}, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}
  ) == GateAllowException{} : GateVerdict}
  Empty

def leaf_closeout_never_allows_without_developer_approval(
  targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete, eq
):
  match inputsComplete:
    case False{}:
      block_incomplete_ne_allow(eq)
    case True{}:
      block_unauth_ne_allow(eq)

law leaf_closeout_evidence_never_exception_without_developer_approval:
  for targetLive: Bool
  for targetRevMatch: Bool
  for asmMatch: Bool
  for scopeMatch: Bool
  for inputsComplete: Bool
  for eq: {eval_leaf_closeout_evidence(
    BindingState{False{}, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}
  ) == Exception{} : EvidenceStatus}
  Empty

def leaf_closeout_evidence_never_exception_without_developer_approval(
  targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete, eq
):
  match inputsComplete:
    case False{}:
      incomplete_ne_exception(eq)
    case True{}:
      stale_ne_exception(eq)

law leaf_closeout_allows_when_developer_approved_and_valid:
  {eval_exception_gate(
    LeafCloseout{},
    BindingState{True{}, True{}, True{}, True{}, True{}, True{}}
  ) == GateAllowException{} : GateVerdict}
  & {eval_leaf_closeout_evidence(
    BindingState{True{}, True{}, True{}, True{}, True{}, True{}}
  ) == Exception{} : EvidenceStatus}

def leaf_closeout_allows_when_developer_approved_and_valid():
  ({==}, {==})

# Claim 1 top-level theorem: Non-self-authorization at leaf closeout
law inv_43q4bs_non_self_authorization:
  for +targetLive: Bool
  for +targetRevMatch: Bool
  for +asmMatch: Bool
  for +scopeMatch: Bool
  for +inputsComplete: Bool
  {eval_exception_gate(
    LeafCloseout{},
    BindingState{False{}, targetLive, targetRevMatch, asmMatch, scopeMatch, True{}}
  ) == GateBlockUnauthorized{} : GateVerdict}
  & (
    ({eval_exception_gate(
      LeafCloseout{},
      BindingState{False{}, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}
    ) == GateAllowException{} : GateVerdict} -> Empty)
    & (
      ({eval_leaf_closeout_evidence(
        BindingState{False{}, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}
      ) == Exception{} : EvidenceStatus} -> Empty)
      & ({eval_exception_gate(
          LeafCloseout{},
          BindingState{True{}, True{}, True{}, True{}, True{}, True{}}
        ) == GateAllowException{} : GateVerdict}
        & {eval_leaf_closeout_evidence(
          BindingState{True{}, True{}, True{}, True{}, True{}, True{}}
        ) == Exception{} : EvidenceStatus})
    )
  )

def inv_43q4bs_non_self_authorization(
  targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete
):
  (
    leaf_closeout_blocks_without_developer_approval_complete(
      targetLive, targetRevMatch, asmMatch, scopeMatch
    ),
    (
      eq => leaf_closeout_never_allows_without_developer_approval(
        targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete, eq
      ),
      (
        eq => leaf_closeout_evidence_never_exception_without_developer_approval(
          targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete, eq
        ),
        leaf_closeout_allows_when_developer_approved_and_valid()
      )
    )
  )

# ---- Pillar 2: Drift reversion (targetLive, targetRevMatch, assumption, codeScope) & Incomplete fail-closed ----

law drift_target_not_live_reverts:
  for devApproved: Bool
  for targetRevMatch: Bool
  for asmMatch: Bool
  for scopeMatch: Bool
  {eval_exception_binding(
    BindingState{devApproved, False{}, targetRevMatch, asmMatch, scopeMatch, True{}}
  ) == BindingDrifted{} : BindingOutcome}
  & {eval_exception_read_status(
    BindingState{devApproved, False{}, targetRevMatch, asmMatch, scopeMatch, True{}}
  ) == Stale{} : EvidenceStatus}
  & {eval_exception_gate(
    MasterLanding{},
    BindingState{devApproved, False{}, targetRevMatch, asmMatch, scopeMatch, True{}}
  ) == GateBlockStale{} : GateVerdict}

def drift_target_not_live_reverts(devApproved, targetRevMatch, asmMatch, scopeMatch):
  ({==}, ({==}, {==}))

law drift_target_rev_mismatch_reverts:
  for +devApproved: Bool
  for +targetLive: Bool
  for +asmMatch: Bool
  for +scopeMatch: Bool
  {eval_exception_binding(
    BindingState{devApproved, targetLive, False{}, asmMatch, scopeMatch, True{}}
  ) == BindingDrifted{} : BindingOutcome}
  & {eval_exception_read_status(
    BindingState{devApproved, targetLive, False{}, asmMatch, scopeMatch, True{}}
  ) == Stale{} : EvidenceStatus}
  & {eval_exception_gate(
    MasterLanding{},
    BindingState{devApproved, targetLive, False{}, asmMatch, scopeMatch, True{}}
  ) == GateBlockStale{} : GateVerdict}

def drift_target_rev_mismatch_reverts(devApproved, targetLive, asmMatch, scopeMatch):
  match targetLive:
    case True{}:
      ({==}, ({==}, {==}))
    case False{}:
      ({==}, ({==}, {==}))

law drift_assumption_mismatch_reverts:
  for +devApproved: Bool
  for +targetLive: Bool
  for +targetRevMatch: Bool
  for +scopeMatch: Bool
  {eval_exception_binding(
    BindingState{devApproved, targetLive, targetRevMatch, False{}, scopeMatch, True{}}
  ) == BindingDrifted{} : BindingOutcome}
  & {eval_exception_read_status(
    BindingState{devApproved, targetLive, targetRevMatch, False{}, scopeMatch, True{}}
  ) == Stale{} : EvidenceStatus}
  & {eval_exception_gate(
    MasterLanding{},
    BindingState{devApproved, targetLive, targetRevMatch, False{}, scopeMatch, True{}}
  ) == GateBlockStale{} : GateVerdict}

def drift_assumption_mismatch_reverts(devApproved, targetLive, targetRevMatch, scopeMatch):
  match targetLive targetRevMatch:
    case True{} True{}:
      ({==}, ({==}, {==}))
    case True{} False{}:
      ({==}, ({==}, {==}))
    case False{} _:
      ({==}, ({==}, {==}))

law drift_code_scope_mismatch_reverts:
  for +devApproved: Bool
  for +targetLive: Bool
  for +targetRevMatch: Bool
  for +asmMatch: Bool
  {eval_exception_binding(
    BindingState{devApproved, targetLive, targetRevMatch, asmMatch, False{}, True{}}
  ) == BindingDrifted{} : BindingOutcome}
  & {eval_exception_read_status(
    BindingState{devApproved, targetLive, targetRevMatch, asmMatch, False{}, True{}}
  ) == Stale{} : EvidenceStatus}
  & {eval_exception_gate(
    MasterLanding{},
    BindingState{devApproved, targetLive, targetRevMatch, asmMatch, False{}, True{}}
  ) == GateBlockStale{} : GateVerdict}

def drift_code_scope_mismatch_reverts(devApproved, targetLive, targetRevMatch, asmMatch):
  match targetLive targetRevMatch asmMatch:
    case True{} True{} True{}:
      ({==}, ({==}, {==}))
    case True{} True{} False{}:
      ({==}, ({==}, {==}))
    case True{} False{} _:
      ({==}, ({==}, {==}))
    case False{} _ _:
      ({==}, ({==}, {==}))

law drifted_gate_complete_never_allows:
  for phase: GatePhase
  for devApproved: Bool
  for targetLive: Bool
  for targetRevMatch: Bool
  for asmMatch: Bool
  for scopeMatch: Bool
  for drifted: {binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch) == False{} : Bool}
  for eq: {eval_exception_gate_complete(
    phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch
  ) == GateAllowException{} : GateVerdict}
  Empty

def drifted_gate_complete_never_allows(
  phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, drifted, eq
):
  match phase:
    case LeafCloseout{}:
      match devApproved:
        case False{}:
          block_unauth_ne_allow(eq)
        case True{}:
          eq2 = Equal.trans(
            GateVerdict,
            GateBlockStale{},
            gate_from_match(binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch)),
            GateAllowException{},
            Equal.cong(
              Bool,
              GateVerdict,
              m => gate_from_match(m),
              False{},
              binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch),
              Equal.sym(
                Bool,
                binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch),
                False{},
                drifted
              )
            ),
            eq
          )
          block_stale_ne_allow(eq2)
    case MasterLanding{}:
      eq2 = Equal.trans(
        GateVerdict,
        GateBlockStale{},
        gate_from_match(binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch)),
        GateAllowException{},
        Equal.cong(
          Bool,
          GateVerdict,
          m => gate_from_match(m),
          False{},
          binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch),
          Equal.sym(
            Bool,
            binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch),
            False{},
            drifted
          )
        ),
        eq
      )
      block_stale_ne_allow(eq2)

law drifted_gate_never_allows_any_phase:
  for phase: GatePhase
  for devApproved: Bool
  for targetLive: Bool
  for targetRevMatch: Bool
  for asmMatch: Bool
  for scopeMatch: Bool
  for inputsComplete: Bool
  for drifted: {binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch) == False{} : Bool}
  for eq: {eval_exception_gate(
    phase,
    BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}
  ) == GateAllowException{} : GateVerdict}
  Empty

def drifted_gate_never_allows_any_phase(
  phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete, drifted, eq
):
  match inputsComplete:
    case False{}:
      block_incomplete_ne_allow(eq)
    case True{}:
      drifted_gate_complete_never_allows(
        phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, drifted, eq
      )

law incomplete_inputs_never_exception_or_allow:
  for phase: GatePhase
  for devApproved: Bool
  for targetLive: Bool
  for targetRevMatch: Bool
  for asmMatch: Bool
  for scopeMatch: Bool
  {eval_exception_binding(
    BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, False{}}
  ) == BindingIncomplete{} : BindingOutcome}
  & {eval_exception_read_status(
    BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, False{}}
  ) == Incomplete{} : EvidenceStatus}
  & {eval_exception_gate(
    phase,
    BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, False{}}
  ) == GateBlockIncomplete{} : GateVerdict}

def incomplete_inputs_never_exception_or_allow(
  phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch
):
  ({==}, ({==}, {==}))

law valid_binding_surfaces_as_exception_on_read_and_master_landing:
  for devApproved: Bool
  {eval_exception_binding(
    BindingState{devApproved, True{}, True{}, True{}, True{}, True{}}
  ) == BindingValid{} : BindingOutcome}
  & {eval_exception_read_status(
    BindingState{devApproved, True{}, True{}, True{}, True{}, True{}}
  ) == Exception{} : EvidenceStatus}
  & {eval_exception_gate(
    MasterLanding{},
    BindingState{devApproved, True{}, True{}, True{}, True{}, True{}}
  ) == GateAllowException{} : GateVerdict}

def valid_binding_surfaces_as_exception_on_read_and_master_landing(devApproved):
  ({==}, ({==}, {==}))

# Claim 2 top-level theorem: Automatic drift reversion to Stale (or Incomplete when unreadable)
# across all 4 binding dimensions + phase-wide gate refusal + valid durable read/landing behavior
law inv_43q4bs_drift_reversion:
  for +phase: GatePhase
  for +devApproved: Bool
  for +targetLive: Bool
  for +targetRevMatch: Bool
  for +asmMatch: Bool
  for +scopeMatch: Bool
  for +inputsComplete: Bool
  ({eval_exception_binding(
      BindingState{devApproved, False{}, targetRevMatch, asmMatch, scopeMatch, True{}}
    ) == BindingDrifted{} : BindingOutcome}
    & {eval_exception_read_status(
      BindingState{devApproved, False{}, targetRevMatch, asmMatch, scopeMatch, True{}}
    ) == Stale{} : EvidenceStatus}
    & {eval_exception_gate(
      MasterLanding{},
      BindingState{devApproved, False{}, targetRevMatch, asmMatch, scopeMatch, True{}}
    ) == GateBlockStale{} : GateVerdict})
  & (
    ({eval_exception_binding(
        BindingState{devApproved, targetLive, False{}, asmMatch, scopeMatch, True{}}
      ) == BindingDrifted{} : BindingOutcome}
      & {eval_exception_read_status(
        BindingState{devApproved, targetLive, False{}, asmMatch, scopeMatch, True{}}
      ) == Stale{} : EvidenceStatus}
      & {eval_exception_gate(
        MasterLanding{},
        BindingState{devApproved, targetLive, False{}, asmMatch, scopeMatch, True{}}
      ) == GateBlockStale{} : GateVerdict})
    & (
      ({eval_exception_binding(
          BindingState{devApproved, targetLive, targetRevMatch, False{}, scopeMatch, True{}}
        ) == BindingDrifted{} : BindingOutcome}
        & {eval_exception_read_status(
          BindingState{devApproved, targetLive, targetRevMatch, False{}, scopeMatch, True{}}
        ) == Stale{} : EvidenceStatus}
        & {eval_exception_gate(
          MasterLanding{},
          BindingState{devApproved, targetLive, targetRevMatch, False{}, scopeMatch, True{}}
        ) == GateBlockStale{} : GateVerdict})
      & (
        ({eval_exception_binding(
            BindingState{devApproved, targetLive, targetRevMatch, asmMatch, False{}, True{}}
          ) == BindingDrifted{} : BindingOutcome}
          & {eval_exception_read_status(
            BindingState{devApproved, targetLive, targetRevMatch, asmMatch, False{}, True{}}
          ) == Stale{} : EvidenceStatus}
          & {eval_exception_gate(
            MasterLanding{},
            BindingState{devApproved, targetLive, targetRevMatch, asmMatch, False{}, True{}}
          ) == GateBlockStale{} : GateVerdict})
        & (
          ({eval_exception_binding(
              BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, False{}}
            ) == BindingIncomplete{} : BindingOutcome}
            & {eval_exception_read_status(
              BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, False{}}
            ) == Incomplete{} : EvidenceStatus}
            & {eval_exception_gate(
              phase,
              BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, False{}}
            ) == GateBlockIncomplete{} : GateVerdict})
          & (
            ({binding_all_match(targetLive, targetRevMatch, asmMatch, scopeMatch) == False{} : Bool}
              -> {eval_exception_gate(
                phase,
                BindingState{devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete}
              ) == GateAllowException{} : GateVerdict}
              -> Empty)
            & ({eval_exception_binding(
                BindingState{devApproved, True{}, True{}, True{}, True{}, True{}}
              ) == BindingValid{} : BindingOutcome}
              & {eval_exception_read_status(
                BindingState{devApproved, True{}, True{}, True{}, True{}, True{}}
              ) == Exception{} : EvidenceStatus}
              & {eval_exception_gate(
                MasterLanding{},
                BindingState{devApproved, True{}, True{}, True{}, True{}, True{}}
              ) == GateAllowException{} : GateVerdict})
          )
        )
      )
    )
  )

def inv_43q4bs_drift_reversion(
  phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete
):
  (
    drift_target_not_live_reverts(devApproved, targetRevMatch, asmMatch, scopeMatch),
    (
      drift_target_rev_mismatch_reverts(devApproved, targetLive, asmMatch, scopeMatch),
      (
        drift_assumption_mismatch_reverts(devApproved, targetLive, targetRevMatch, scopeMatch),
        (
          drift_code_scope_mismatch_reverts(devApproved, targetLive, targetRevMatch, asmMatch),
          (
            incomplete_inputs_never_exception_or_allow(
              phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch
            ),
            (
              drifted => eq => drifted_gate_never_allows_any_phase(
                phase, devApproved, targetLive, targetRevMatch, asmMatch, scopeMatch, inputsComplete, drifted, eq
              ),
              valid_binding_surfaces_as_exception_on_read_and_master_landing(devApproved)
            )
          )
        )
      )
    )
  )

# ---- Pillar 3: Strict Exception != Verified separation across all input states ----

law read_status_from_binding_never_verified:
  for b: BindingOutcome
  for eq: {read_status_from_binding(b) == Verified{} : EvidenceStatus}
  Empty

def read_status_from_binding_never_verified(b, eq):
  match b:
    case BindingIncomplete{}:
      incomplete_ne_verified(eq)
    case BindingValid{}:
      exception_ne_verified(eq)
    case BindingDrifted{}:
      stale_ne_verified(eq)

law exception_read_status_never_verified:
  for st: ExceptionBindingState
  for eq: {eval_exception_read_status(st) == Verified{} : EvidenceStatus}
  Empty

def exception_read_status_never_verified(st, eq):
  read_status_from_binding_never_verified(eval_exception_binding(st), eq)

law exception_claim_status_never_verified:
  for st: ExceptionBindingState
  for claimFailed: Bool
  for claimHardStale: Bool
  for eq: {eval_claim_status(True{}, st, claimFailed, claimHardStale) == Verified{} : EvidenceStatus}
  Empty

def exception_claim_status_never_verified(st, claimFailed, claimHardStale, eq):
  exception_read_status_never_verified(st, eq)

law gate_verdict_evidence_never_verified:
  for v: GateVerdict
  for eq: {gate_verdict_evidence(v) == Verified{} : EvidenceStatus}
  Empty

def gate_verdict_evidence_never_verified(v, eq):
  match v:
    case GateAllowException{}:
      exception_ne_verified(eq)
    case GateBlockIncomplete{}:
      incomplete_ne_verified(eq)
    case GateBlockUnauthorized{}:
      stale_ne_verified(eq)
    case GateBlockStale{}:
      stale_ne_verified(eq)

law combine_binding_status_never_verified:
  for b: BindingOutcome
  for rest: EvidenceStatus
  for eq: {combine_claim_status(read_status_from_binding(b), rest) == Verified{} : EvidenceStatus}
  Empty

def combine_binding_status_never_verified(b, rest, eq):
  match b:
    case BindingIncomplete{}:
      incomplete_ne_verified(eq)
    case BindingValid{}:
      match rest:
        case Incomplete{}:
          incomplete_ne_verified(eq)
        case Failed{}:
          failed_ne_verified(eq)
        case Stale{}:
          stale_ne_verified(eq)
        case Unverified{}:
          exception_ne_verified(eq)
        case Exception{}:
          exception_ne_verified(eq)
        case Verified{}:
          exception_ne_verified(eq)
    case BindingDrifted{}:
      match rest:
        case Incomplete{}:
          incomplete_ne_verified(eq)
        case Failed{}:
          failed_ne_verified(eq)
        case Stale{}:
          stale_ne_verified(eq)
        case Unverified{}:
          stale_ne_verified(eq)
        case Exception{}:
          stale_ne_verified(eq)
        case Verified{}:
          stale_ne_verified(eq)

law guarantee_with_exception_claim_never_verified:
  for st: ExceptionBindingState
  for otherClaims: List<&2, EvidenceStatus>
  for hasExtraIncomplete: Bool
  for eq: {aggregate_guarantee_status(
    eval_exception_read_status(st) <> otherClaims,
    hasExtraIncomplete
  ) == Verified{} : EvidenceStatus}
  Empty

def guarantee_with_exception_claim_never_verified(st, otherClaims, hasExtraIncomplete, eq):
  match hasExtraIncomplete:
    case True{}:
      incomplete_ne_verified(eq)
    case False{}:
      combine_binding_status_never_verified(
        eval_exception_binding(st),
        aggregate_claims_list(otherClaims),
        eq
      )

# Claim 3 top-level theorem: Strict Exception != Verified separation across claim,
# gate-verdict, and guarantee-aggregation views for every possible input state
law inv_43q4bs_strict_exception_never_verified:
  for +st: ExceptionBindingState
  for claimFailed: Bool
  for claimHardStale: Bool
  for phase: GatePhase
  for otherClaims: List<&2, EvidenceStatus>
  for hasExtraIncomplete: Bool
  ({Exception{} == Verified{} : EvidenceStatus} -> Empty)
  & (
    ({eval_claim_status(True{}, st, claimFailed, claimHardStale) == Verified{} : EvidenceStatus} -> Empty)
    & (
      ({gate_verdict_evidence(eval_exception_gate(phase, st)) == Verified{} : EvidenceStatus} -> Empty)
      & ({aggregate_guarantee_status(
          eval_exception_read_status(st) <> otherClaims,
          hasExtraIncomplete
        ) == Verified{} : EvidenceStatus} -> Empty)
    )
  )

def inv_43q4bs_strict_exception_never_verified(
  st, claimFailed, claimHardStale, phase, otherClaims, hasExtraIncomplete
):
  (
    exception_ne_verified,
    (
      eq => exception_claim_status_never_verified(st, claimFailed, claimHardStale, eq),
      (
        eq => gate_verdict_evidence_never_verified(eval_exception_gate(phase, st), eq),
        eq => guarantee_with_exception_claim_never_verified(st, otherClaims, hasExtraIncomplete, eq)
      )
    )
  )
