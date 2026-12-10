-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.FourMUBBoundEntanglementRefutation

open D5.S3.Quantum.Entanglement.FourMUBBoundEntanglementRefutation

open private fourBases fourBases_mub rho rho_density rho_ppt witness_trace from
  D5.S3.Quantum.Entanglement.FourMUBBoundEntanglementRefutation

/-- The four-basis certificate used by the upstream result refutes the proposed minimum. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hFour : (4 : ℕ) ∈ {m : ℕ | BaeBeraMUB.DetectingSize 8 m} := by
    refine ⟨by decide, fourBases, ?_, 1, ?_⟩
    · exact fourBases_mub
    · change DetectsBoundEntanglement fourBases 1
      refine ⟨rho, rho_density, rho_ppt, ?_⟩
      rw [witness_trace]
      norm_num
  have hLeast : IsLeast {m : ℕ | BaeBeraMUB.DetectingSize 8 m} (5 : ℕ) :=
    h 3 (by decide)
  exact (by decide : ¬ ((5 : ℕ) ≤ 4)) (hLeast.2 hFour)
