-- trureturing-ref: d0c8915c554a5623badd67533bcf3850785be683
import Target
import D5.S3.ConceptDynamics.GraphColoring.RainbowTotalDominationQ1Refutation

private theorem rainbowProblemDominationNumber_eq {V : Type*} (G : SimpleGraph V) :
    rainbowProblemDominationNumber G = G.dominationNumber := by
  unfold rainbowProblemDominationNumber SimpleGraph.dominationNumber
  apply congrArg (sInf : Set Nat → Nat)
  apply Set.ext
  intro n
  change (∃ D : Finset V, isRainbowProblemDominatingSet G D ∧ D.card = n) ↔
    (∃ D : Finset V, G.IsNDominatingSet n D)
  constructor
  · rintro ⟨D, hD, hcard⟩
    exact ⟨D, ⟨hD, hcard⟩⟩
  · rintro ⟨D, hD⟩
    exact ⟨D, hD.isDominating, hD.card_eq⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.ConceptDynamics.GraphColoring.RainbowTotalDominationQ1Refutation.result ?_
  unfold D5.S3.ConceptDynamics.GraphColoring.RainbowTotalDominationQ1Refutation.claim
  intro V finiteVertices G k hk
  have hbound := @h V finiteVertices G k hk
  rw [rainbowProblemDominationNumber_eq] at hbound
  exact hbound
