import Mathlib

open Matrix
open scoped ComplexOrder

/-- Columns are basis vectors and the first basis is computational. -/
def BaeBeraMUB.IsMUBFamily {d m : ℕ} (U : Fin m → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ α, U α ∈ Matrix.unitaryGroup (Fin d) ℂ) ∧
  (∀ hm : 0 < m, U ⟨0, hm⟩ = 1) ∧
  (∀ α β, α ≠ β → ∀ i j, ‖((U α)ᴴ * U β) i j‖ ^ 2 = 1 / (d : ℝ))

/-- Partial transposition in the second factor in the computational basis. -/
def BaeBeraMUB.partialTransposeB {d : ℕ}
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  fun (i, j) (k, l) => ρ (i, l) (k, j)

/-- The source witness of Eq. (4) after partial transposition. -/
noncomputable def BaeBeraMUB.witnessGamma {d m : ℕ}
    (U : Fin m → Matrix (Fin d) (Fin d) ℂ) (s : Fin d) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  (((d : ℂ) + (m : ℂ) - 1) / (d : ℂ)) • 1 -
    (∑ l : Fin d, Matrix.single (l, l + s) (l, l + s) (1 : ℂ)) -
    ∑ α ∈ (Finset.univ : Finset (Fin m)).filter (fun α => α.val ≠ 0),
      ∑ i : Fin d,
        Matrix.kronecker (Matrix.vecMulVec (fun x => U α x i) (star (fun x => U α x i)))
          ((Matrix.vecMulVec (fun x => U α x i) (star (fun x => U α x i))).map (star : ℂ → ℂ))

/-- A PPT density matrix gives a strictly negative witness expectation. -/
def BaeBeraMUB.DetectsBoundEntanglement {d m : ℕ}
    (U : Fin m → Matrix (Fin d) (Fin d) ℂ) (s : Fin d) : Prop :=
  ∃ ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ,
    (ρ.PosSemidef ∧ ρ.trace = 1) ∧ (BaeBeraMUB.partialTransposeB ρ).PosSemidef ∧
      (Matrix.trace (BaeBeraMUB.witnessGamma U s * ρ)).re < 0

/-- The size of a family eligible for the witness and detecting at some modular shift. -/
def BaeBeraMUB.DetectingSize (d m : ℕ) : Prop :=
  0 < m ∧ ∃ U : Fin m → Matrix (Fin d) (Fin d) ℂ,
    BaeBeraMUB.IsMUBFamily U ∧ ∃ s : Fin d, BaeBeraMUB.DetectsBoundEntanglement U s

/-- Section VIII, Conjecture 1, including attainment of the proposed minimum. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 2 ≤ r →
    IsLeast {m : ℕ | BaeBeraMUB.DetectingSize (2 ^ r) m} (2 ^ (r - 1) + 1)
