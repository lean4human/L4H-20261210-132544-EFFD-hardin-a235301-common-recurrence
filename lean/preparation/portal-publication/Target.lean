import Mathlib

abbrev hardinA235301Grid (h w : ℕ) := Fin (h + 1) × Fin (w + 1) → Fin (3 + 1)

def hardinA235301Legal {h w : ℕ} (a : hardinA235301Grid h w) : Prop :=
  ∀ (r : Fin h) (c : Fin w),
    Int.natAbs (((a (r.castSucc, c.castSucc)).val : ℤ) + ((a (r.succ, c.succ)).val : ℤ) -
      (((a (r.castSucc, c.succ)).val : ℤ) + ((a (r.succ, c.castSucc)).val : ℤ))) = 3

noncomputable def hardinA235301Count (h w : ℕ) : ℕ :=
  Nat.card {a : hardinA235301Grid h w // hardinA235301Legal a}

def wishpool_target_prop : Prop :=
  ∀ (k n : ℕ), 1 ≤ k → 11 ≤ n →
    (hardinA235301Count n k : ℤ) =
      3 * (hardinA235301Count (n - 1) k : ℤ) + 17 * (hardinA235301Count (n - 2) k : ℤ) -
      57 * (hardinA235301Count (n - 3) k : ℤ) - 86 * (hardinA235301Count (n - 4) k : ℤ) +
      372 * (hardinA235301Count (n - 5) k : ℤ) + 76 * (hardinA235301Count (n - 6) k : ℤ) -
      972 * (hardinA235301Count (n - 7) k : ℤ) + 360 * (hardinA235301Count (n - 8) k : ℤ) +
      864 * (hardinA235301Count (n - 9) k : ℤ) - 576 * (hardinA235301Count (n - 10) k : ℤ) ∧
    (hardinA235301Count k n : ℤ) =
      3 * (hardinA235301Count k (n - 1) : ℤ) + 17 * (hardinA235301Count k (n - 2) : ℤ) -
      57 * (hardinA235301Count k (n - 3) : ℤ) - 86 * (hardinA235301Count k (n - 4) : ℤ) +
      372 * (hardinA235301Count k (n - 5) : ℤ) + 76 * (hardinA235301Count k (n - 6) : ℤ) -
      972 * (hardinA235301Count k (n - 7) : ℤ) + 360 * (hardinA235301Count k (n - 8) : ℤ) +
      864 * (hardinA235301Count k (n - 9) : ℤ) - 576 * (hardinA235301Count k (n - 10) : ℤ)
