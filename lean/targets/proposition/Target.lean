import Mathlib

open Filter PowerSeries
open scoped BigOperators Topology

def a005926Triangular (j : ℕ) : ℕ := j * (j + 1) / 2

noncomputable def a005926Psi : PowerSeries ℤ := by
  classical
  exact PowerSeries.mk fun n => if ∃ j, a005926Triangular j = n then 1 else 0

noncomputable def a005926Substitute (a : ℤ) (f : PowerSeries ℤ) : PowerSeries ℤ :=
  PowerSeries.expand 8 (by decide) (PowerSeries.rescale a f)

noncomputable def a005926ThetaSeries : PowerSeries ℤ :=
  X ^ 3 * (a005926Substitute 1 a005926Psi ^ 3 + a005926Substitute (-1) a005926Psi ^ 3)

noncomputable def a005926Coefficient (n : ℕ) : ℤ :=
  PowerSeries.coeff n a005926ThetaSeries

def wishpool_target_prop : Prop :=
  Tendsto (fun N : ℕ =>
    (∑ n ∈ Finset.Icc 1 N, (a005926Coefficient n : ℝ)) / (N : ℝ) ^ (3 / 2 : ℝ))
    atTop (𝓝 (Real.pi / 48))
