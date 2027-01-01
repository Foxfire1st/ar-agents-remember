import Base

# False negative control for stage1_target_and_provenance_policy:
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that a zero-call run (loggedCallPresent=False) admits a
# non-onboarding KindRecord item with deterministic origin metadata.

type ProvenanceItemKind is Data:
  KindEntry{}
  KindRecord{}
  KindHistory{}

type ProvenanceAdmissionObs is Data:
  ProvObs{
    itemKind: ProvenanceItemKind,
    hasProvenanceItem: Bool,
    loggedCallPresent: Bool,
    hasSourceCallId: Bool,
    keyIsOnboarding: Bool,
    hasDeterministicOrigin: Bool,
    deterministicRuleOk: Bool,
    deterministicPhaseOk: Bool,
    deterministicSubjectMatches: Bool,
    deterministicEvidenceValid: Bool,
    historyDispositionNoImpact: Bool
  }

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

def is_history_kind(k: ProvenanceItemKind) -> Bool:
  match k:
    case KindHistory{}:
      True{}
    case _:
      False{}

def deterministic_provenance_exempt(obs: ProvenanceAdmissionObs) -> Bool:
  match obs:
    case ProvObs{itemKind, hasProvenanceItem, _, hasSourceCallId, keyIsOnboarding, hasDeterministicOrigin, deterministicRuleOk, deterministicPhaseOk, deterministicSubjectMatches, deterministicEvidenceValid, historyDispositionNoImpact}:
      bool_and(
        hasProvenanceItem,
        bool_and(
          is_history_kind(itemKind),
          bool_and(
            keyIsOnboarding,
            bool_and(
              hasDeterministicOrigin,
              bool_and(
                bool_not(hasSourceCallId),
                bool_and(
                  deterministicRuleOk,
                  bool_and(
                    deterministicPhaseOk,
                    bool_and(
                      deterministicSubjectMatches,
                      bool_and(deterministicEvidenceValid, historyDispositionNoImpact)
                    )
                  )
                )
              )
            )
          )
        )
      )

def provenance_item_admitted(obs: ProvenanceAdmissionObs) -> Bool:
  match obs:
    case ProvObs{itemKind, hasProvenanceItem, loggedCallPresent, hasSourceCallId, keyIsOnboarding, hasDeterministicOrigin, deterministicRuleOk, deterministicPhaseOk, deterministicSubjectMatches, deterministicEvidenceValid, historyDispositionNoImpact}:
      match hasProvenanceItem:
        case False{}:
          False{}
        case True{}:
          match hasDeterministicOrigin:
            case True{}:
              deterministic_provenance_exempt(
                ProvObs{itemKind, True{}, loggedCallPresent, hasSourceCallId, keyIsOnboarding, True{}, deterministicRuleOk, deterministicPhaseOk, deterministicSubjectMatches, deterministicEvidenceValid, historyDispositionNoImpact}
              )
            case False{}:
              bool_and(hasSourceCallId, loggedCallPresent)

# Deliberately FALSE theorem: a KindRecord item at zero logged calls MUST be rejected.
law false_control_zero_call_record_admits:
  {provenance_item_admitted(
    ProvObs{KindRecord{}, True{}, False{}, False{}, True{}, True{}, True{}, True{}, True{}, True{}, True{}}
  ) == True{} : Bool}

def false_control_zero_call_record_admits():
  {==}
