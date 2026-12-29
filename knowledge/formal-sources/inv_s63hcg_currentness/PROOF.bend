import Base

# Formalization of INV-S63HCG (rev 1):
# Memory currentness 5-state total order, read-4 / read-5 least-current
# aggregation, no-entry unrealized preservation, not-measured exclusivity,
# and direct Priority tie-breaking.
#
# Realized by:
# - dashboard/src/panels/review/changeSetRanks.ts (CURRENTNESS_RANK)
# - dashboard/src/panels/review/changeSetOrder.ts (entryCurrentness, leastCurrent, subjectCurrentness, sortKey)

# ---- 5-state currentness domain & exact rank mapping ----

type Currentness is Data:
  Stale{}
  Unverifiable{}
  Unrealized{}
  Current{}
  NotMeasured{}

# Exact rank mapping (changeSetRanks.ts::CURRENTNESS_RANK):
# stale: 0, unverifiable: 1, unrealized: 2, current: 3, 'not measured': 4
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

# Inverse lookup by rank index (changeSetOrder.ts::subjectCurrentness:
# (Object.keys(CURRENTNESS_RANK) as SubjectCurrentness[])[fromEntries])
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

# ---- Least-current aggregation (read 4 + read 5) ----

def least_two_pick(a: Currentness, b: Currentness, lt: Bool) -> Currentness:
  match lt:
    case True{}:
      b
    case False{}:
      a

# Binary least-current update mirroring:
#   if (CURRENTNESS_RANK[b] < CURRENTNESS_RANK[a]) least = b;
def least_two(+a: Currentness, +b: Currentness) -> Currentness:
  least_two_pick(a, b, Nat.is_lt(currentness_rank(b), currentness_rank(a)))

# Fold one optional recorded entry side (changeSetOrder.ts::entryCurrentness):
#   if (!side.recorded || !side.currentness) continue;
def entry_side_fold(acc: Currentness, side: Maybe<&2, Currentness>) -> Currentness:
  match side:
    case None{}:
      acc
    case Some{s}:
      least_two(acc, s)

# Entry currentness over before/after sides (changeSetOrder.ts::entryCurrentness)
def entry_currentness(
  before: Maybe<&2, Currentness>,
  after: Maybe<&2, Currentness>
) -> Currentness:
  entry_side_fold(entry_side_fold(NotMeasured{}, before), after)

# Entry-list minimum rank mirroring changeSetOrder.ts::leastCurrent:
#   Math.min(CURRENTNESS_RANK['not measured'], ...facts.entries.map(node => CURRENTNESS_RANK[node.currentness]))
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

# Subject shown currentness mirroring changeSetOrder.ts::subjectCurrentness:
#   const fromEntries = leastCurrent(facts);
#   const fromRead = CURRENTNESS_RANK[facts.invariantState];
#   if (fromRead <= fromEntries) return facts.invariantState;
#   return (Object.keys(CURRENTNESS_RANK) as SubjectCurrentness[])[fromEntries];
def subject_currentness(+read4: Currentness, entries: List<&2, Currentness>) -> Currentness:
  +from_entries = least_entries_rank(entries)
  subject_currentness_pick(read4, from_entries, Nat.is_le(currentness_rank(read4), from_entries))

def compare_rank_then_priority(c: Cmp, priority_cmp: Cmp) -> Cmp:
  match c:
    case LT{}:
      LT{}
    case GT{}:
      GT{}
    case EQ{}:
      priority_cmp

# Complete-read Memory currentness sort comparison mirroring
# changeSetOrder.ts::sortKey('currentness', facts, scoped=false) + compareKeys:
# compares shown currentness rank first, then falls directly through to Priority on ties.
def compare_currentness_sort(
  read4_l: Currentness,
  entries_l: List<&2, Currentness>,
  read4_r: Currentness,
  entries_r: List<&2, Currentness>,
  priority_cmp: Cmp
) -> Cmp:
  compare_rank_then_priority(
    Nat.cmp(
      currentness_rank(subject_currentness(read4_l, entries_l)),
      currentness_rank(subject_currentness(read4_r, entries_r))
    ),
    priority_cmp
  )

# ---- Contradiction / disjointness helpers ----

def bool_is_false_type(b: Bool) -> Type:
  match b:
    case False{}:
      Unit
    case True{}:
      Empty

law false_eq_true_empty:
  for e: {False{} == True{} : Bool}
  Empty

def false_eq_true_empty(e):
  %e : bool_is_false_type(_)
  Unit{}

law true_eq_false_empty:
  for e: {True{} == False{} : Bool}
  Empty

def true_eq_false_empty(e):
  false_eq_true_empty(Equal.sym(Bool, True{}, False{}, e))

def nat_is_zero_type(n: Nat) -> Type:
  match n:
    case 0n:
      Unit
    case 1n+_:
      Empty

law zero_eq_succ_empty:
  for p: Nat
  for e: {0n == 1n+p : Nat}
  Empty

def zero_eq_succ_empty(p, e):
  %e : nat_is_zero_type(_)
  Unit{}

law succ_eq_zero_empty:
  for p: Nat
  for e: {1n+p == 0n : Nat}
  Empty

def succ_eq_zero_empty(p, e):
  zero_eq_succ_empty(p, Equal.sym(Nat, 1n+p, 0n, e))

# ---- Helper Nat order lemmas ----

law nat_cmp_refl:
  for a: Nat
  {Nat.cmp(a, a) == EQ{} : Cmp}

def nat_cmp_refl(a):
  match a:
    case 0n:
      {==}
    case 1n+p:
      nat_cmp_refl(p)

law nat_le_refl:
  for a: Nat
  {Nat.is_le(a, a) == True{} : Bool}

def nat_le_refl(a):
  match a:
    case 0n:
      {==}
    case 1n+p:
      nat_le_refl(p)

law nat_min_le_l:
  for +a: Nat
  for +b: Nat
  {Nat.is_le(Nat.min(a, b), a) == True{} : Bool}

def nat_min_le_l(a, b):
  match a b:
    case 0n _:
      {==}
    case 1n+ap 0n:
      {==}
    case 1n+ap 1n+bp:
      nat_min_le_l(ap, bp)

law nat_min_le_r:
  for +a: Nat
  for +b: Nat
  {Nat.is_le(Nat.min(a, b), b) == True{} : Bool}

def nat_min_le_r(a, b):
  match a b:
    case 0n 0n:
      {==}
    case 0n 1n+_:
      {==}
    case 1n+ap 0n:
      {==}
    case 1n+ap 1n+bp:
      nat_min_le_r(ap, bp)

law nat_min_comm:
  for +a: Nat
  for +b: Nat
  {Nat.min(a, b) == Nat.min(b, a) : Nat}

def nat_min_comm(a, b):
  match a b:
    case 0n 0n:
      {==}
    case 0n 1n+bp:
      {==}
    case 1n+ap 0n:
      {==}
    case 1n+ap 1n+bp:
      %nat_min_comm(ap, bp) : {1n+Nat.min(ap, bp) == 1n+_ : Nat}
      {==}

law nat_min_assoc:
  for +a: Nat
  for +b: Nat
  for +c: Nat
  {Nat.min(Nat.min(a, b), c) == Nat.min(a, Nat.min(b, c)) : Nat}

def nat_min_assoc(a, b, c):
  match a b c:
    case 0n _ _:
      {==}
    case 1n+_ 0n _:
      {==}
    case 1n+_ 1n+_ 0n:
      {==}
    case 1n+ap 1n+bp 1n+cp:
      %nat_min_assoc(ap, bp, cp) : {1n+Nat.min(Nat.min(ap, bp), cp) == 1n+_ : Nat}
      {==}

law nat_le_trans:
  for a: Nat
  for b: Nat
  for c: Nat
  for ab: {Nat.is_le(a, b) == True{} : Bool}
  for bc: {Nat.is_le(b, c) == True{} : Bool}
  {Nat.is_le(a, c) == True{} : Bool}

def nat_le_trans(a, b, c, ab, bc):
  match a b c:
    case 0n _ 0n:
      {==}
    case 0n _ 1n+_:
      {==}
    case 1n+ap 0n _:
      Empty.absurd({Nat.is_le(1n+ap, c) == True{} : Bool}, false_eq_true_empty(ab))
    case 1n+ap 1n+bp 0n:
      Empty.absurd({Nat.is_le(1n+ap, 0n) == True{} : Bool}, false_eq_true_empty(bc))
    case 1n+ap 1n+bp 1n+cp:
      nat_le_trans(ap, bp, cp, ab, bc)

law nat_min_from_le:
  for +a: Nat
  for +b: Nat
  for le: {Nat.is_le(a, b) == True{} : Bool}
  {Nat.min(a, b) == a : Nat}

def nat_min_from_le(a, b, le):
  match a b:
    case 0n _:
      {==}
    case 1n+ap 0n:
      Empty.absurd({0n == 1n+ap : Nat}, false_eq_true_empty(le))
    case 1n+ap 1n+bp:
      %nat_min_from_le(ap, bp, le) : {1n+Nat.min(ap, bp) == 1n+_ : Nat}
      {==}

law nat_min_from_gt:
  for +a: Nat
  for +b: Nat
  for gt: {Nat.is_le(a, b) == False{} : Bool}
  {Nat.min(a, b) == b : Nat}

def nat_min_from_gt(a, b, gt):
  match a b:
    case 0n 0n:
      Empty.absurd({0n == 0n : Nat}, true_eq_false_empty(gt))
    case 0n 1n+bp:
      Empty.absurd({0n == 1n+bp : Nat}, true_eq_false_empty(gt))
    case 1n+ap 0n:
      {==}
    case 1n+ap 1n+bp:
      %nat_min_from_gt(ap, bp, gt) : {1n+Nat.min(ap, bp) == 1n+_ : Nat}
      {==}

# ---- Pillar 1: Exact 5-state strict rank order & bijection ----

law rank_strict_chain:
  {Nat.is_lt(currentness_rank(Stale{}), currentness_rank(Unverifiable{})) == True{} : Bool}
  & {Nat.is_lt(currentness_rank(Unverifiable{}), currentness_rank(Unrealized{})) == True{} : Bool}
  & {Nat.is_lt(currentness_rank(Unrealized{}), currentness_rank(Current{})) == True{} : Bool}
  & {Nat.is_lt(currentness_rank(Current{}), currentness_rank(NotMeasured{})) == True{} : Bool}

def rank_strict_chain():
  ({==}, ({==}, ({==}, {==})))

law rank_roundtrip:
  for s: Currentness
  {currentness_from_rank(currentness_rank(s)) == s : Currentness}

def rank_roundtrip(s):
  match s:
    case Stale{}:
      {==}
    case Unverifiable{}:
      {==}
    case Unrealized{}:
      {==}
    case Current{}:
      {==}
    case NotMeasured{}:
      {==}

law rank_injective:
  for +a: Currentness
  for +b: Currentness
  for eq: {currentness_rank(a) == currentness_rank(b) : Nat}
  {a == b : Currentness}

def rank_injective(a, b, eq):
  %rank_roundtrip(a) : {_ == b : Currentness}
  %rank_roundtrip(b) : {currentness_from_rank(currentness_rank(a)) == _ : Currentness}
  Equal.cong(Nat, Currentness, n => currentness_from_rank(n), currentness_rank(a), currentness_rank(b), eq)

law currentness_rank_le_4:
  for s: Currentness
  {Nat.is_le(currentness_rank(s), 4n) == True{} : Bool}

def currentness_rank_le_4(s):
  match s:
    case Stale{}:
      {==}
    case Unverifiable{}:
      {==}
    case Unrealized{}:
      {==}
    case Current{}:
      {==}
    case NotMeasured{}:
      {==}

law from_rank_bounded_roundtrip:
  for n: Nat
  for le4: {Nat.is_le(n, 4n) == True{} : Bool}
  {currentness_rank(currentness_from_rank(n)) == n : Nat}

def from_rank_bounded_roundtrip(n, le4):
  match n:
    case 0n:
      {==}
    case 1n+p1:
      match p1:
        case 0n:
          {==}
        case 1n+p2:
          match p2:
            case 0n:
              {==}
            case 1n+p3:
              match p3:
                case 0n:
                  {==}
                case 1n+p4:
                  match p4:
                    case 0n:
                      {==}
                    case 1n+p5:
                      Empty.absurd({4n == 5n+p5 : Nat}, false_eq_true_empty(le4))

# Claim 1 top-level theorem: strict 5-state total order, boundedness, and exact rank/from_rank roundtrip
law inv_s63hcg_rank_total_order:
  for +s: Currentness
  ({Nat.is_lt(currentness_rank(Stale{}), currentness_rank(Unverifiable{})) == True{} : Bool}
    & {Nat.is_lt(currentness_rank(Unverifiable{}), currentness_rank(Unrealized{})) == True{} : Bool}
    & {Nat.is_lt(currentness_rank(Unrealized{}), currentness_rank(Current{})) == True{} : Bool}
    & {Nat.is_lt(currentness_rank(Current{}), currentness_rank(NotMeasured{})) == True{} : Bool})
  & {currentness_from_rank(currentness_rank(s)) == s : Currentness}
  & {Nat.is_le(currentness_rank(s), 4n) == True{} : Bool}

def inv_s63hcg_rank_total_order(s):
  (rank_strict_chain(), (rank_roundtrip(s), currentness_rank_le_4(s)))

# ---- Pillar 2: Least-current aggregation soundness & monotonicity ----

law least_two_rank_eq_min:
  for +a: Currentness
  for +b: Currentness
  {currentness_rank(least_two(a, b)) == Nat.min(currentness_rank(a), currentness_rank(b)) : Nat}

def least_two_rank_eq_min(a, b):
  match a b:
    case Stale{} Stale{}:
      {==}
    case Stale{} Unverifiable{}:
      {==}
    case Stale{} Unrealized{}:
      {==}
    case Stale{} Current{}:
      {==}
    case Stale{} NotMeasured{}:
      {==}
    case Unverifiable{} Stale{}:
      {==}
    case Unverifiable{} Unverifiable{}:
      {==}
    case Unverifiable{} Unrealized{}:
      {==}
    case Unverifiable{} Current{}:
      {==}
    case Unverifiable{} NotMeasured{}:
      {==}
    case Unrealized{} Stale{}:
      {==}
    case Unrealized{} Unverifiable{}:
      {==}
    case Unrealized{} Unrealized{}:
      {==}
    case Unrealized{} Current{}:
      {==}
    case Unrealized{} NotMeasured{}:
      {==}
    case Current{} Stale{}:
      {==}
    case Current{} Unverifiable{}:
      {==}
    case Current{} Unrealized{}:
      {==}
    case Current{} Current{}:
      {==}
    case Current{} NotMeasured{}:
      {==}
    case NotMeasured{} Stale{}:
      {==}
    case NotMeasured{} Unverifiable{}:
      {==}
    case NotMeasured{} Unrealized{}:
      {==}
    case NotMeasured{} Current{}:
      {==}
    case NotMeasured{} NotMeasured{}:
      {==}

law entry_currentness_unrecorded_sides:
  for s: Currentness
  {entry_currentness(None{}, None{}) == NotMeasured{} : Currentness}
  & {entry_currentness(None{}, Some{s}) == s : Currentness}
  & {entry_currentness(Some{s}, None{}) == s : Currentness}

def entry_currentness_unrecorded_sides(s):
  match s:
    case Stale{}:
      ({==}, ({==}, {==}))
    case Unverifiable{}:
      ({==}, ({==}, {==}))
    case Unrealized{}:
      ({==}, ({==}, {==}))
    case Current{}:
      ({==}, ({==}, {==}))
    case NotMeasured{}:
      ({==}, ({==}, {==}))

law entry_currentness_le_recorded_before:
  for after: Maybe<&2, Currentness>
  for +b: Currentness
  {Nat.is_le(currentness_rank(entry_currentness(Some{b}, after)), currentness_rank(b)) == True{} : Bool}

def entry_currentness_le_recorded_before(after, b):
  match after:
    case None{}:
      match b:
        case Stale{}:
          {==}
        case Unverifiable{}:
          {==}
        case Unrealized{}:
          {==}
        case Current{}:
          {==}
        case NotMeasured{}:
          {==}
    case Some{a}:
      match a b:
        case Stale{} Stale{}:
          {==}
        case Stale{} Unverifiable{}:
          {==}
        case Stale{} Unrealized{}:
          {==}
        case Stale{} Current{}:
          {==}
        case Stale{} NotMeasured{}:
          {==}
        case Unverifiable{} Stale{}:
          {==}
        case Unverifiable{} Unverifiable{}:
          {==}
        case Unverifiable{} Unrealized{}:
          {==}
        case Unverifiable{} Current{}:
          {==}
        case Unverifiable{} NotMeasured{}:
          {==}
        case Unrealized{} Stale{}:
          {==}
        case Unrealized{} Unverifiable{}:
          {==}
        case Unrealized{} Unrealized{}:
          {==}
        case Unrealized{} Current{}:
          {==}
        case Unrealized{} NotMeasured{}:
          {==}
        case Current{} Stale{}:
          {==}
        case Current{} Unverifiable{}:
          {==}
        case Current{} Unrealized{}:
          {==}
        case Current{} Current{}:
          {==}
        case Current{} NotMeasured{}:
          {==}
        case NotMeasured{} Stale{}:
          {==}
        case NotMeasured{} Unverifiable{}:
          {==}
        case NotMeasured{} Unrealized{}:
          {==}
        case NotMeasured{} Current{}:
          {==}
        case NotMeasured{} NotMeasured{}:
          {==}

law entry_currentness_le_recorded_after:
  for before: Maybe<&2, Currentness>
  for +a: Currentness
  {Nat.is_le(currentness_rank(entry_currentness(before, Some{a})), currentness_rank(a)) == True{} : Bool}

def entry_currentness_le_recorded_after(before, a):
  match before:
    case None{}:
      match a:
        case Stale{}:
          {==}
        case Unverifiable{}:
          {==}
        case Unrealized{}:
          {==}
        case Current{}:
          {==}
        case NotMeasured{}:
          {==}
    case Some{b}:
      match b a:
        case Stale{} Stale{}:
          {==}
        case Stale{} Unverifiable{}:
          {==}
        case Stale{} Unrealized{}:
          {==}
        case Stale{} Current{}:
          {==}
        case Stale{} NotMeasured{}:
          {==}
        case Unverifiable{} Stale{}:
          {==}
        case Unverifiable{} Unverifiable{}:
          {==}
        case Unverifiable{} Unrealized{}:
          {==}
        case Unverifiable{} Current{}:
          {==}
        case Unverifiable{} NotMeasured{}:
          {==}
        case Unrealized{} Stale{}:
          {==}
        case Unrealized{} Unverifiable{}:
          {==}
        case Unrealized{} Unrealized{}:
          {==}
        case Unrealized{} Current{}:
          {==}
        case Unrealized{} NotMeasured{}:
          {==}
        case Current{} Stale{}:
          {==}
        case Current{} Unverifiable{}:
          {==}
        case Current{} Unrealized{}:
          {==}
        case Current{} Current{}:
          {==}
        case Current{} NotMeasured{}:
          {==}
        case NotMeasured{} Stale{}:
          {==}
        case NotMeasured{} Unverifiable{}:
          {==}
        case NotMeasured{} Unrealized{}:
          {==}
        case NotMeasured{} Current{}:
          {==}
        case NotMeasured{} NotMeasured{}:
          {==}

law least_two_not_measured_left:
  for s: Currentness
  {least_two(NotMeasured{}, s) == s : Currentness}

def least_two_not_measured_left(s):
  match s:
    case Stale{}:
      {==}
    case Unverifiable{}:
      {==}
    case Unrealized{}:
      {==}
    case Current{}:
      {==}
    case NotMeasured{}:
      {==}

law entry_currentness_both_recorded_eq_min:
  for +b: Currentness
  for +a: Currentness
  {currentness_rank(entry_currentness(Some{b}, Some{a})) == Nat.min(currentness_rank(b), currentness_rank(a)) : Nat}

def entry_currentness_both_recorded_eq_min(b, a):
  %Equal.sym(Currentness, least_two(NotMeasured{}, b), b, least_two_not_measured_left(b)) : {currentness_rank(least_two(_, a)) == Nat.min(currentness_rank(b), currentness_rank(a)) : Nat}
  least_two_rank_eq_min(b, a)

# Claim 5 top-level theorem: entry_currentness ignores unrecorded sides and takes least current recorded side
law inv_s63hcg_entry_currentness:
  for +b: Currentness
  for +a: Currentness
  for before: Maybe<&2, Currentness>
  for after: Maybe<&2, Currentness>
  ({entry_currentness(None{}, None{}) == NotMeasured{} : Currentness}
    & {entry_currentness(None{}, Some{a}) == a : Currentness}
    & {entry_currentness(Some{b}, None{}) == b : Currentness})
  & {Nat.is_le(currentness_rank(entry_currentness(Some{b}, after)), currentness_rank(b)) == True{} : Bool}
  & {Nat.is_le(currentness_rank(entry_currentness(before, Some{a})), currentness_rank(a)) == True{} : Bool}
  & {currentness_rank(entry_currentness(Some{b}, Some{a})) == Nat.min(currentness_rank(b), currentness_rank(a)) : Nat}

def inv_s63hcg_entry_currentness(b, a, before, after):
  (
    ({==}, (Pair.fst({entry_currentness(None{}, Some{a}) == a : Currentness}, {entry_currentness(Some{a}, None{}) == a : Currentness}, Pair.snd({entry_currentness(None{}, None{}) == NotMeasured{} : Currentness}, {entry_currentness(None{}, Some{a}) == a : Currentness} & {entry_currentness(Some{a}, None{}) == a : Currentness}, entry_currentness_unrecorded_sides(a))), Pair.snd({entry_currentness(None{}, Some{b}) == b : Currentness}, {entry_currentness(Some{b}, None{}) == b : Currentness}, Pair.snd({entry_currentness(None{}, None{}) == NotMeasured{} : Currentness}, {entry_currentness(None{}, Some{b}) == b : Currentness} & {entry_currentness(Some{b}, None{}) == b : Currentness}, entry_currentness_unrecorded_sides(b))))),
    (
      entry_currentness_le_recorded_before(after, b),
      (
        entry_currentness_le_recorded_after(before, a),
        entry_currentness_both_recorded_eq_min(b, a)
      )
    )
  )

law least_entries_rank_le_4:
  for +xs: List<&2, Currentness>
  {Nat.is_le(least_entries_rank(xs), 4n) == True{} : Bool}

def least_entries_rank_le_4(xs):
  match xs:
    case Nil{}:
      {==}
    case +h <> +t:
      nat_le_trans(
        Nat.min(currentness_rank(h), least_entries_rank(t)),
        least_entries_rank(t),
        4n,
        nat_min_le_r(currentness_rank(h), least_entries_rank(t)),
        least_entries_rank_le_4(t)
      )

law subject_currentness_rank_aux:
  for +r4: Currentness
  for +m: Nat
  for le4: {Nat.is_le(m, 4n) == True{} : Bool}
  for b: Bool
  for hb: {Nat.is_le(currentness_rank(r4), m) == b : Bool}
  {currentness_rank(subject_currentness_pick(r4, m, b)) == Nat.min(currentness_rank(r4), m) : Nat}

def subject_currentness_rank_aux(r4, m, le4, b, hb):
  match b:
    case True{}:
      Equal.sym(
        Nat,
        Nat.min(currentness_rank(r4), m),
        currentness_rank(r4),
        nat_min_from_le(currentness_rank(r4), m, hb)
      )
    case False{}:
      Equal.trans(
        Nat,
        currentness_rank(currentness_from_rank(m)),
        m,
        Nat.min(currentness_rank(r4), m),
        from_rank_bounded_roundtrip(m, le4),
        Equal.sym(
          Nat,
          Nat.min(currentness_rank(r4), m),
          m,
          nat_min_from_gt(currentness_rank(r4), m, hb)
        )
      )

law subject_currentness_rank_eq_min:
  for +r4: Currentness
  for +xs: List<&2, Currentness>
  {currentness_rank(subject_currentness(r4, xs)) == Nat.min(currentness_rank(r4), least_entries_rank(xs)) : Nat}

def subject_currentness_rank_eq_min(r4, xs):
  subject_currentness_rank_aux(
    r4,
    least_entries_rank(xs),
    least_entries_rank_le_4(xs),
    Nat.is_le(currentness_rank(r4), least_entries_rank(xs)),
    {==}
  )

law subject_currentness_le_read4:
  for +r4: Currentness
  for +xs: List<&2, Currentness>
  {Nat.is_le(currentness_rank(subject_currentness(r4, xs)), currentness_rank(r4)) == True{} : Bool}

def subject_currentness_le_read4(r4, xs):
  %Equal.sym(Nat, currentness_rank(subject_currentness(r4, xs)), Nat.min(currentness_rank(r4), least_entries_rank(xs)), subject_currentness_rank_eq_min(r4, xs)) : {Nat.is_le(_, currentness_rank(r4)) == True{} : Bool}
  nat_min_le_l(currentness_rank(r4), least_entries_rank(xs))

law subject_currentness_le_entries:
  for +r4: Currentness
  for +xs: List<&2, Currentness>
  {Nat.is_le(currentness_rank(subject_currentness(r4, xs)), least_entries_rank(xs)) == True{} : Bool}

def subject_currentness_le_entries(r4, xs):
  %Equal.sym(Nat, currentness_rank(subject_currentness(r4, xs)), Nat.min(currentness_rank(r4), least_entries_rank(xs)), subject_currentness_rank_eq_min(r4, xs)) : {Nat.is_le(_, least_entries_rank(xs)) == True{} : Bool}
  nat_min_le_r(currentness_rank(r4), least_entries_rank(xs))

law subject_currentness_monotone_cons:
  for +r4: Currentness
  for +e: Currentness
  for +xs: List<&2, Currentness>
  {Nat.is_le(currentness_rank(subject_currentness(r4, e <> xs)), currentness_rank(subject_currentness(r4, xs))) == True{} : Bool}

def subject_currentness_monotone_cons(r4, e, xs):
  %Equal.sym(Nat, currentness_rank(subject_currentness(r4, e <> xs)), Nat.min(currentness_rank(r4), Nat.min(currentness_rank(e), least_entries_rank(xs))), subject_currentness_rank_eq_min(r4, e <> xs)) : {Nat.is_le(_, currentness_rank(subject_currentness(r4, xs))) == True{} : Bool}
  %Equal.sym(Nat, currentness_rank(subject_currentness(r4, xs)), Nat.min(currentness_rank(r4), least_entries_rank(xs)), subject_currentness_rank_eq_min(r4, xs)) : {Nat.is_le(Nat.min(currentness_rank(r4), Nat.min(currentness_rank(e), least_entries_rank(xs))), _) == True{} : Bool}
  %Equal.sym(Nat, Nat.min(currentness_rank(e), least_entries_rank(xs)), Nat.min(least_entries_rank(xs), currentness_rank(e)), nat_min_comm(currentness_rank(e), least_entries_rank(xs))) : {Nat.is_le(Nat.min(currentness_rank(r4), _), Nat.min(currentness_rank(r4), least_entries_rank(xs))) == True{} : Bool}
  %nat_min_assoc(currentness_rank(r4), least_entries_rank(xs), currentness_rank(e)) : {Nat.is_le(_, Nat.min(currentness_rank(r4), least_entries_rank(xs))) == True{} : Bool}
  nat_min_le_l(Nat.min(currentness_rank(r4), least_entries_rank(xs)), currentness_rank(e))

law subject_currentness_le_added_entry:
  for +r4: Currentness
  for +e: Currentness
  for +xs: List<&2, Currentness>
  {Nat.is_le(currentness_rank(subject_currentness(r4, e <> xs)), currentness_rank(e)) == True{} : Bool}

def subject_currentness_le_added_entry(r4, e, xs):
  %Equal.sym(Nat, currentness_rank(subject_currentness(r4, e <> xs)), Nat.min(currentness_rank(r4), Nat.min(currentness_rank(e), least_entries_rank(xs))), subject_currentness_rank_eq_min(r4, e <> xs)) : {Nat.is_le(_, currentness_rank(e)) == True{} : Bool}
  nat_le_trans(
    Nat.min(currentness_rank(r4), Nat.min(currentness_rank(e), least_entries_rank(xs))),
    Nat.min(currentness_rank(e), least_entries_rank(xs)),
    currentness_rank(e),
    nat_min_le_r(currentness_rank(r4), Nat.min(currentness_rank(e), least_entries_rank(xs))),
    nat_min_le_l(currentness_rank(e), least_entries_rank(xs))
  )

law subject_currentness_empty_preserves_read4:
  for r4: Currentness
  {subject_currentness(r4, Nil{}) == r4 : Currentness}

def subject_currentness_empty_preserves_read4(r4):
  match r4:
    case Stale{}:
      {==}
    case Unverifiable{}:
      {==}
    case Unrealized{}:
      {==}
    case Current{}:
      {==}
    case NotMeasured{}:
      {==}

law unrealized_no_entries_beats_current_and_not_measured:
  for prio_cmp: Cmp
  {subject_currentness(Unrealized{}, Nil{}) == Unrealized{} : Currentness}
  & {compare_currentness_sort(Unrealized{}, Nil{}, Current{}, [Current{}], prio_cmp) == LT{} : Cmp}
  & {compare_currentness_sort(Unrealized{}, Nil{}, NotMeasured{}, Nil{}, prio_cmp) == LT{} : Cmp}

def unrealized_no_entries_beats_current_and_not_measured(prio_cmp):
  ({==}, ({==}, {==}))

# Claim 2 top-level theorem: least-current aggregation soundness, monotonicity, and no-entry unrealized preservation
law inv_s63hcg_least_current_aggregation:
  for +r4: Currentness
  for +e: Currentness
  for +xs: List<&2, Currentness>
  for prio_cmp: Cmp
  {currentness_rank(subject_currentness(r4, xs)) == Nat.min(currentness_rank(r4), least_entries_rank(xs)) : Nat}
  & {Nat.is_le(currentness_rank(subject_currentness(r4, xs)), currentness_rank(r4)) == True{} : Bool}
  & {Nat.is_le(currentness_rank(subject_currentness(r4, xs)), least_entries_rank(xs)) == True{} : Bool}
  & {Nat.is_le(currentness_rank(subject_currentness(r4, e <> xs)), currentness_rank(subject_currentness(r4, xs))) == True{} : Bool}
  & {Nat.is_le(currentness_rank(subject_currentness(r4, e <> xs)), currentness_rank(e)) == True{} : Bool}
  & {subject_currentness(r4, Nil{}) == r4 : Currentness}
  & ({subject_currentness(Unrealized{}, Nil{}) == Unrealized{} : Currentness}
    & {compare_currentness_sort(Unrealized{}, Nil{}, Current{}, [Current{}], prio_cmp) == LT{} : Cmp}
    & {compare_currentness_sort(Unrealized{}, Nil{}, NotMeasured{}, Nil{}, prio_cmp) == LT{} : Cmp})

def inv_s63hcg_least_current_aggregation(r4, e, xs, prio_cmp):
  (
    subject_currentness_rank_eq_min(r4, xs),
    (
      subject_currentness_le_read4(r4, xs),
      (
        subject_currentness_le_entries(r4, xs),
        (
          subject_currentness_monotone_cons(r4, e, xs),
          (
            subject_currentness_le_added_entry(r4, e, xs),
            (
              subject_currentness_empty_preserves_read4(r4),
              unrealized_no_entries_beats_current_and_not_measured(prio_cmp)
            )
          )
        )
      )
    )
  )

def nat_pred(n: Nat) -> Nat:
  match n:
    case 0n:
      0n
    case 1n+p:
      p

law nat_min_eq_k_implies_left:
  for +k: Nat
  for +a: Nat
  for +b: Nat
  for le_a: {Nat.is_le(a, k) == True{} : Bool}
  for eqk: {Nat.min(a, b) == k : Nat}
  {a == k : Nat}

def nat_min_eq_k_implies_left(k, a, b, le_a, eqk):
  match k a b:
    case 0n 0n _:
      {==}
    case 0n 1n+ap _:
      Empty.absurd({1n+ap == 0n : Nat}, false_eq_true_empty(le_a))
    case 1n+kp 0n _:
      Empty.absurd({0n == 1n+kp : Nat}, zero_eq_succ_empty(kp, eqk))
    case 1n+kp 1n+ap 0n:
      Empty.absurd({1n+ap == 1n+kp : Nat}, zero_eq_succ_empty(kp, eqk))
    case 1n+kp 1n+ap 1n+bp:
      eqp = Equal.cong(Nat, Nat, n => nat_pred(n), 1n+Nat.min(ap, bp), 1n+kp, eqk)
      Equal.cong(Nat, Nat, n => 1n+n, ap, kp, nat_min_eq_k_implies_left(kp, ap, bp, le_a, eqp))

law nat_min_eq_k_implies_right:
  for +k: Nat
  for +a: Nat
  for +b: Nat
  for le_b: {Nat.is_le(b, k) == True{} : Bool}
  for eqk: {Nat.min(a, b) == k : Nat}
  {b == k : Nat}

def nat_min_eq_k_implies_right(k, a, b, le_b, eqk):
  match k a b:
    case 0n _ 0n:
      {==}
    case 0n _ 1n+bp:
      Empty.absurd({1n+bp == 0n : Nat}, false_eq_true_empty(le_b))
    case 1n+kp 0n _:
      Empty.absurd({b == 1n+kp : Nat}, zero_eq_succ_empty(kp, eqk))
    case 1n+kp 1n+_ 0n:
      Empty.absurd({0n == 1n+kp : Nat}, zero_eq_succ_empty(kp, eqk))
    case 1n+kp 1n+ap 1n+bp:
      eqp = Equal.cong(Nat, Nat, n => nat_pred(n), 1n+Nat.min(ap, bp), 1n+kp, eqk)
      Equal.cong(Nat, Nat, n => 1n+n, bp, kp, nat_min_eq_k_implies_right(kp, ap, bp, le_b, eqp))

law rank_eq_4_implies_not_measured:
  for s: Currentness
  for eq4: {currentness_rank(s) == 4n : Nat}
  {s == NotMeasured{} : Currentness}

def rank_eq_4_implies_not_measured(s, eq4):
  rank_injective(s, NotMeasured{}, eq4)

# Claim 3 top-level theorem: not_measured applies ONLY when neither read-4 nor any entry supplies a state
law inv_s63hcg_not_measured_exclusivity:
  for +r4: Currentness
  for +xs: List<&2, Currentness>
  for eq_nm: {subject_currentness(r4, xs) == NotMeasured{} : Currentness}
  {r4 == NotMeasured{} : Currentness} & {least_entries_rank(xs) == 4n : Nat}

def inv_s63hcg_not_measured_exclusivity(r4, xs, eq_nm):
  r_eq_4 = Equal.cong(
    Currentness,
    Nat,
    s => currentness_rank(s),
    subject_currentness(r4, xs),
    NotMeasured{},
    eq_nm
  )
  +min_eq_4 = Equal.trans(
    Nat,
    Nat.min(currentness_rank(r4), least_entries_rank(xs)),
    currentness_rank(subject_currentness(r4, xs)),
    4n,
    Equal.sym(
      Nat,
      currentness_rank(subject_currentness(r4, xs)),
      Nat.min(currentness_rank(r4), least_entries_rank(xs)),
      subject_currentness_rank_eq_min(r4, xs)
    ),
    r_eq_4
  )
  r4_eq_4 = nat_min_eq_k_implies_left(
    4n,
    currentness_rank(r4),
    least_entries_rank(xs),
    currentness_rank_le_4(r4),
    min_eq_4
  )
  xs_eq_4 = nat_min_eq_k_implies_right(
    4n,
    currentness_rank(r4),
    least_entries_rank(xs),
    least_entries_rank_le_4(xs),
    min_eq_4
  )
  (rank_eq_4_implies_not_measured(r4, r4_eq_4), xs_eq_4)

# ---- Pillar 3: Equal shown-state ties fall directly through to Priority ----

# Claim 4 top-level theorem: equal shown currentness falls directly through to Priority
# with no extra read-4 tie-breaking stage (even when r4_l != r4_r)
law inv_s63hcg_priority_tie_break:
  for +r4_l: Currentness
  for +xs_l: List<&2, Currentness>
  for +r4_r: Currentness
  for +xs_r: List<&2, Currentness>
  for +prio_cmp: Cmp
  for eq_shown: {subject_currentness(r4_l, xs_l) == subject_currentness(r4_r, xs_r) : Currentness}
  {compare_currentness_sort(r4_l, xs_l, r4_r, xs_r, prio_cmp) == prio_cmp : Cmp}

def inv_s63hcg_priority_tie_break(r4_l, xs_l, r4_r, xs_r, prio_cmp, eq_shown):
  %eq_shown : {
    compare_rank_then_priority(
      Nat.cmp(
        currentness_rank(subject_currentness(r4_l, xs_l)),
        currentness_rank(_)
      ),
      prio_cmp
    ) == prio_cmp : Cmp
  }
  %Equal.sym(Cmp, Nat.cmp(currentness_rank(subject_currentness(r4_l, xs_l)), currentness_rank(subject_currentness(r4_l, xs_l))), EQ{}, nat_cmp_refl(currentness_rank(subject_currentness(r4_l, xs_l)))) : {
    compare_rank_then_priority(_, prio_cmp) == prio_cmp : Cmp
  }
  {==}

law tie_break_no_read4_stage_counterexample:
  for prio_cmp: Cmp
  {compare_currentness_sort(Current{}, [Stale{}], Stale{}, [Stale{}], prio_cmp) == prio_cmp : Cmp}

def tie_break_no_read4_stage_counterexample(prio_cmp):
  {==}

law cmp_lt_from_is_lt:
  for a: Nat
  for b: Nat
  for lt: {Nat.is_lt(a, b) == True{} : Bool}
  {Nat.cmp(a, b) == LT{} : Cmp}

def cmp_lt_from_is_lt(a, b, lt):
  match a b:
    case 0n 0n:
      Empty.absurd({EQ{} == LT{} : Cmp}, false_eq_true_empty(lt))
    case 0n 1n+_:
      {==}
    case 1n+_ 0n:
      Empty.absurd({GT{} == LT{} : Cmp}, false_eq_true_empty(lt))
    case 1n+ap 1n+bp:
      cmp_lt_from_is_lt(ap, bp, lt)

law strict_currentness_dominates_priority:
  for +r4_l: Currentness
  for +xs_l: List<&2, Currentness>
  for +r4_r: Currentness
  for +xs_r: List<&2, Currentness>
  for +prio_cmp: Cmp
  for lt: {Nat.is_lt(currentness_rank(subject_currentness(r4_l, xs_l)), currentness_rank(subject_currentness(r4_r, xs_r))) == True{} : Bool}
  {compare_currentness_sort(r4_l, xs_l, r4_r, xs_r, prio_cmp) == LT{} : Cmp}

def strict_currentness_dominates_priority(r4_l, xs_l, r4_r, xs_r, prio_cmp, lt):
  %Equal.sym(
    Cmp,
    Nat.cmp(currentness_rank(subject_currentness(r4_l, xs_l)), currentness_rank(subject_currentness(r4_r, xs_r))),
    LT{},
    cmp_lt_from_is_lt(
      currentness_rank(subject_currentness(r4_l, xs_l)),
      currentness_rank(subject_currentness(r4_r, xs_r)),
      lt
    )
  ) : {
    compare_rank_then_priority(_, prio_cmp) == LT{} : Cmp
  }
  {==}
