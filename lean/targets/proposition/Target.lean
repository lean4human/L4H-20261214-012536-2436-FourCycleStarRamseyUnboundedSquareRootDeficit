import Mathlib

noncomputable def fourCycleStarRamsey (n : ℕ) : ℕ :=
  sInf {N : ℕ | ∀ G : SimpleGraph (Fin N),
    SimpleGraph.IsContained (SimpleGraph.cycleGraph 4) G ∨
      SimpleGraph.IsContained (completeBipartiteGraph (Fin 1) (Fin n)) Gᶜ}

def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 0 < c →
    Set.Infinite {n : ℕ | 0 < n ∧
      (fourCycleStarRamsey n : ℝ) ≤ (n : ℝ) + Real.sqrt (n : ℝ) - c}
