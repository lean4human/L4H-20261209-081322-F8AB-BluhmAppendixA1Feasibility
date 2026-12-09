import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef

open Matrix
open scoped BigOperators ComplexOrder

noncomputable def BluhmAppendixA1.X1 : Matrix (Fin 2) (Fin 2) ℝ :=
  !![1, 0; 0, -2]

noncomputable def BluhmAppendixA1.X2 : Matrix (Fin 2) (Fin 2) ℝ :=
  !![-2, 0; 0, 1]

noncomputable def BluhmAppendixA1.X3 (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![Real.cos θ, Real.sin θ; Real.sin θ, -Real.cos θ]

noncomputable def BluhmAppendixA1.gamma : ℝ :=
  4 / (1 + Real.sqrt 3)

noncomputable def BluhmAppendixA1.beta (θ : ℝ) : ℝ :=
  Real.sqrt 3 * Real.sqrt ((6 - 4 * Real.sqrt 3) * Real.sin θ +
    6 * Real.cos θ - 4 * Real.sqrt 3 + 13)

noncomputable def BluhmAppendixA1.C1 : Matrix (Fin 2) (Fin 2) ℝ :=
  (1 / Real.sqrt 3 - 1 / 2 : ℝ) • !![1, 1; 1, 1]

open BluhmAppendixA1

noncomputable def BluhmAppendixA1.C2 (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (1 / 12 : ℝ) •
    !![3 * Real.cos θ + 8 * Real.sqrt 3 - 9 - beta θ, 3 * Real.sin θ - 2 * Real.sqrt 3 + 3;
       3 * Real.sin θ - 2 * Real.sqrt 3 + 3, -3 * Real.cos θ + 8 * Real.sqrt 3 - 3 - beta θ]

noncomputable def BluhmAppendixA1.C3 (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  -C1 - C2 θ + (1 / 2 : ℝ) • X3 θ + (gamma / 2) • 1

noncomputable def BluhmAppendixA1.C4 (_θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  -C1 + (1 / 3 : ℝ) • X1 + (1 / 3 : ℝ) • X2 + (gamma / 3) • 1

noncomputable def BluhmAppendixA1.C5 (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  -C2 θ - (1 / 3 : ℝ) • X1 + (gamma / 3) • 1

noncomputable def BluhmAppendixA1.C6 (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  C1 + C2 θ - (1 / 3 : ℝ) • X2 - (1 / 2 : ℝ) • X3 θ - (gamma / 6) • 1

/-- Index the paper's six matrices in order, starting at zero. -/
noncomputable def BluhmAppendixA1.C (i : Fin 6) (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  ![C1, C2 θ, C3 θ, C4 θ, C5 θ, C6 θ] i

/-- The tuple of Appendix A.1 satisfies SDP (37) for every angle in the closed interval. -/
def wishpool_target_prop : Prop :=
  ∀ θ : ℝ, θ ∈ Set.Icc 0 (Real.pi / 2) →
    (∀ i : Fin 6, ((C i θ).map (↑) : Matrix (Fin 2) (Fin 2) ℂ).PosSemidef) ∧
    C 0 θ - 2 • C 1 θ + C 2 θ + C 3 θ - 2 • C 4 θ + C 5 θ = X1 ∧
    C 0 θ + C 1 θ - 2 • C 2 θ + C 3 θ + C 4 θ - 2 • C 5 θ = X2 ∧
    C 0 θ + C 1 θ + C 2 θ - C 3 θ - C 4 θ - C 5 θ = X3 θ ∧
    ∑ i, C i θ = gamma • 1
