import Mathlib

/-- Indexed square arrays with side length n + 1 and entries from zero through three. -/
abbrev hardinA235290Grid (n : ℕ) := Fin (n + 1) × Fin (n + 1) → Fin (3 + 1)

/-- The two diagonal sums differ by three in every contiguous two-by-two block. -/
def hardinA235290Legal {n : ℕ} (a : hardinA235290Grid n) : Prop :=
  ∀ (r c : Fin n),
    Int.natAbs
      (((a (r.castSucc, c.castSucc)).val : ℤ) + ((a (r.succ, c.succ)).val : ℤ) -
        (((a (r.castSucc, c.succ)).val : ℤ) + ((a (r.succ, c.castSucc)).val : ℤ))) = 3

noncomputable def hardinA235290Count (n : ℕ) : ℕ :=
  Nat.card {a : hardinA235290Grid n // hardinA235290Legal a}

/-- The signed eleven-lag recurrence in OEIS A235290, with indices starting at one. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 12 ≤ n →
    (hardinA235290Count n : ℤ) =
      4 * (hardinA235290Count (n - 1) : ℤ) + 23 * (hardinA235290Count (n - 2) : ℤ) -
      92 * (hardinA235290Count (n - 3) : ℤ) - 200 * (hardinA235290Count (n - 4) : ℤ) +
      800 * (hardinA235290Count (n - 5) : ℤ) + 820 * (hardinA235290Count (n - 6) : ℤ) -
      3280 * (hardinA235290Count (n - 7) : ℤ) - 1584 * (hardinA235290Count (n - 8) : ℤ) +
      6336 * (hardinA235290Count (n - 9) : ℤ) + 1152 * (hardinA235290Count (n - 10) : ℤ) -
      4608 * (hardinA235290Count (n - 11) : ℤ)
