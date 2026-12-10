import Mathlib

-- Test the signed differences around each adjacent square.
def IsA209721Array {n : ℕ} (X : Matrix (Fin (n + 1)) (Fin 3) (Fin 3)) : Prop :=
  ∀ (i : Fin n) (j : Fin 2),
    [((X i.castSucc j.succ).val : ℤ) - ((X i.castSucc j.castSucc).val : ℤ),
     ((X i.succ j.succ).val : ℤ) - ((X i.castSucc j.succ).val : ℤ),
     ((X i.succ j.castSucc).val : ℤ) - ((X i.succ j.succ).val : ℤ),
     ((X i.castSucc j.castSucc).val : ℤ) - ((X i.succ j.castSucc).val : ℤ)].Pairwise (· ≠ ·)

-- Count all admissible arrays and divide by four in the rationals.
noncomputable def a209721 (n : ℕ) : ℚ :=
  (Nat.card {X : (Matrix (Fin (n + 1)) (Fin 3) (Fin 3)) // IsA209721Array X} : ℚ) / 4

-- The series starts at degree one.
def IsA209721Series (A : PowerSeries ℚ) : Prop :=
  PowerSeries.coeff 0 A = 0 ∧
    ∀ n : ℕ, 1 ≤ n → PowerSeries.coeff n A = a209721 n

def wishpool_target_prop : Prop :=
  (∀ m : ℕ, a209721 (m + 4) = a209721 (m + 3) + 2 * a209721 (m + 2) - 2 * a209721 (m + 1)) ∧
  (∃ A : PowerSeries ℚ, IsA209721Series A) ∧
  (∀ A : PowerSeries ℚ, IsA209721Series A →
    A * ((1 - PowerSeries.X) * (1 - 2 * PowerSeries.X ^ 2)) =
      PowerSeries.X * (3 + PowerSeries.X - 5 * PowerSeries.X ^ 2))
