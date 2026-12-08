import Std

namespace ItalianProceduralDeadlines

/-- Each row classifies a consecutive day, starting at the nominal deadline.
Saturday and holiday are independent: a Saturday may also be a holiday. -/
structure Day where
  holiday : Bool
  saturday : Bool
  deriving Repr, DecidableEq

/-- Human determination, not inferred from the type of document or a date. -/
inductive Scope where
  | forwardOutOfHearing
  | unknownOrOutOfScope
  deriving Repr, DecidableEq

inductive Refusal where
  | scopeNotConfirmed
  | calendarExhausted
  deriving Repr, DecidableEq

/-- Declarative condition for this pilot's confirmed scope only. -/
def Admissible (d : Day) : Prop :=
  d.holiday = false ∧ d.saturday = false

/-- Offset from the nominal date (zero-based). Never skip an unknown row:
the caller supplies only the contiguous, classified prefix. -/
def firstEligible : List Day → Option Nat
  | [] => none
  | d :: ds =>
    if d.holiday || d.saturday then (firstEligible ds).map Nat.succ else some 0

def adjust (scope : Scope) (days : List Day) : Except Refusal Nat :=
  match scope with
  | .unknownOrOutOfScope => .error .scopeNotConfirmed
  | .forwardOutOfHearing =>
    match firstEligible days with
    | none => .error .calendarExhausted
    | some n => .ok n

def EligibleAt (days : List Day) (n : Nat) : Prop :=
  ∃ d, days[n]? = some d ∧ Admissible d

@[simp] theorem eligibleAt_zero (d : Day) (ds : List Day) :
    EligibleAt (d :: ds) 0 ↔ Admissible d := by
  simp [EligibleAt]

@[simp] theorem eligibleAt_succ (d : Day) (ds : List Day) (n : Nat) :
    EligibleAt (d :: ds) n.succ ↔ EligibleAt ds n := by
  simp [EligibleAt]

private theorem noEarlier_cons (d : Day) (ds : List Day) (n : Nat) :
    (∀ k, k < n.succ → ¬ EligibleAt (d :: ds) k) ↔
      ¬ Admissible d ∧ (∀ k, k < n → ¬ EligibleAt ds k) := by
  constructor
  · intro h
    exact ⟨by simpa using h 0 (Nat.zero_lt_succ n),
      fun k hk => by simpa using h k.succ (Nat.succ_lt_succ hk)⟩
  · rintro ⟨h0, hs⟩ k hk
    cases k with
    | zero => simpa using h0
    | succ k => simpa using hs k (Nat.lt_of_succ_lt_succ hk)

/-- Verified against an indexed specification: a result is admissible and
every earlier covered day, including the nominal date if earlier, is not. -/
theorem firstEligible_iff (days : List Day) (n : Nat) :
    firstEligible days = some n ↔
      EligibleAt days n ∧ ∀ k, k < n → ¬ EligibleAt days k := by
  induction days generalizing n with
  | nil => simp [firstEligible, EligibleAt]
  | cons d ds ih =>
    cases n with
    | zero =>
      cases d with
      | mk h s => cases h <;> cases s <;>
          cases he : firstEligible ds <;> simp [firstEligible, Admissible, he]
    | succ n =>
      rw [eligibleAt_succ, noEarlier_cons]
      cases d with
      | mk h s => cases h <;> cases s <;>
          simp [firstEligible, Admissible, ih]

theorem adjust_ok_iff (scope : Scope) (days : List Day) (n : Nat) :
    adjust scope days = .ok n ↔
      scope = .forwardOutOfHearing ∧
        EligibleAt days n ∧ ∀ k, k < n → ¬ EligibleAt days k := by
  rw [← firstEligible_iff]
  cases scope <;> cases h : firstEligible days <;> simp [adjust, h]

theorem unconfirmed_refuses (days : List Day) :
    adjust .unknownOrOutOfScope days = .error .scopeNotConfirmed := rfl

theorem exhausted_iff (days : List Day) :
    adjust .forwardOutOfHearing days = .error .calendarExhausted ↔
      ∀ n, ¬ EligibleAt days n := by
  have hn : firstEligible days = none ↔ ∀ n, ¬ EligibleAt days n := by
    induction days with
    | nil => simp [firstEligible, EligibleAt]
    | cons d ds ih =>
      have hall :
          (∀ n, ¬ EligibleAt (d :: ds) n) ↔
            ¬ Admissible d ∧ (∀ n, ¬ EligibleAt ds n) := by
        constructor
        · intro h
          exact ⟨by simpa using h 0, fun n => by simpa using h n.succ⟩
        · rintro ⟨h0, hs⟩ (n | n)
          · simpa using h0
          · simpa using hs n
      rw [hall, ← ih]
      cases d with
      | mk h s => cases h <;> cases s <;>
          cases he : firstEligible ds <;> simp [firstEligible, Admissible, he]
  rw [← hn]
  cases h : firstEligible days <;> simp [adjust, h]

end ItalianProceduralDeadlines
