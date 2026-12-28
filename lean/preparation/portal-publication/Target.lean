import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Trace

open scoped ComplexOrder

abbrev TripartiteStateIndex (a b c : ℕ) := Fin a × Fin b × Fin c

noncomputable def reduceAB {a b c : ℕ}
    (ρ : Matrix (TripartiteStateIndex a b c) (TripartiteStateIndex a b c) ℂ) :
    Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ :=
  Matrix.of fun x y => ∑ k : Fin c, ρ (x.1, x.2, k) (y.1, y.2, k)

noncomputable def reduceAC {a b c : ℕ}
    (ρ : Matrix (TripartiteStateIndex a b c) (TripartiteStateIndex a b c) ℂ) :
    Matrix (Fin a × Fin c) (Fin a × Fin c) ℂ :=
  Matrix.of fun x y => ∑ j : Fin b, ρ (x.1, j, x.2) (y.1, j, y.2)

def transposeFirst {a : ℕ} {J : Type}
    (M : Matrix (Fin a × J) (Fin a × J) ℂ) : Matrix (Fin a × J) (Fin a × J) ℂ :=
  Matrix.of fun x y => M (y.1, x.2) (x.1, y.2)

noncomputable def matrixTraceNorm {I : Type} [Fintype I] [DecidableEq I]
    (X : Matrix I I ℂ) : ℝ :=
  ∑ i : I, Real.sqrt ((Matrix.isHermitian_conjTranspose_mul_self X).eigenvalues i)

noncomputable def ordinaryNegativity {a : ℕ} {J : Type} [Fintype J] [DecidableEq J]
    (M : Matrix (Fin a × J) (Fin a × J) ℂ) : ℝ :=
  (matrixTraceNorm (transposeFirst M) - 1) / 2

def wishpool_target_prop : Prop :=
  ∀ a b c : ℕ, 0 < a → 0 < b → 0 < c →
    ∀ ρ : Matrix (TripartiteStateIndex a b c) (TripartiteStateIndex a b c) ℂ,
      ρ.PosSemidef → ρ.trace = 1 → ρ.rank = 2 →
      ordinaryNegativity ρ = ordinaryNegativity (reduceAB ρ) →
      ordinaryNegativity (reduceAC ρ) = 0
