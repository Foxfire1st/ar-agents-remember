import Base

# False negative control for INV-S63HCG (inv_s63hcg_currentness):
# Must be REJECTED by Bend2 / BendTT.
# Falsely claims that an unrealized read-4 subject with zero entries is masked as NotMeasured.

type Currentness is Data:
  Stale{}
  Unverifiable{}
  Unrealized{}
  Current{}
  NotMeasured{}

def currentness_rank(s: Currentness) -> Nat:
  match s:
    case Stale{}:
      0n
    case Unverifiable{}:
      1n
    case Unrealized{}:
      2n
    case Current{}:
      3n
    case NotMeasured{}:
      4n

def currentness_from_rank(n: Nat) -> Currentness:
  match n:
    case 0n:
      Stale{}
    case 1n+p1:
      match p1:
        case 0n:
          Unverifiable{}
        case 1n+p2:
          match p2:
            case 0n:
              Unrealized{}
            case 1n+p3:
              match p3:
                case 0n:
                  Current{}
                case 1n+_:
                  NotMeasured{}

def least_entries_rank(xs: List<&2, Currentness>) -> Nat:
  match xs:
    case Nil{}:
      currentness_rank(NotMeasured{})
    case h <> t:
      Nat.min(currentness_rank(h), least_entries_rank(t))

def subject_currentness_pick(read4: Currentness, from_entries: Nat, le: Bool) -> Currentness:
  match le:
    case True{}:
      read4
    case False{}:
      currentness_from_rank(from_entries)

def subject_currentness(+read4: Currentness, entries: List<&2, Currentness>) -> Currentness:
  +from_entries = least_entries_rank(entries)
  subject_currentness_pick(read4, from_entries, Nat.is_le(currentness_rank(read4), from_entries))

# Deliberately FALSE theorem: unrealized with no entries stays Unrealized{}, never NotMeasured{}.
law false_control_unrealized_masked_as_not_measured:
  {subject_currentness(Unrealized{}, Nil{}) == NotMeasured{} : Currentness}

def false_control_unrealized_masked_as_not_measured():
  {==}
