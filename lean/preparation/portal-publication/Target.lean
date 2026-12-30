import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

-- Definitions adapted from @pyaf, Open Math Agents, statements/opg-jones-conjecture.lean
def IsPlanar {V : Type} (G : SimpleGraph V) : Prop :=
  ∃ (pos : V → ℝ × ℝ) (arc : G.edgeSet → C(unitInterval, ℝ × ℝ)),
    Function.Injective pos ∧
    (∀ e, Function.Injective (arc e)) ∧
    (∀ e, Sym2.map pos e.1 = s(arc e 0, arc e 1)) ∧
    (∀ e (t : unitInterval), (t : ℝ) ∈ Set.Ioo 0 1 → ∀ v, arc e t ≠ pos v) ∧
    (∀ e f, e ≠ f → ∀ s t : unitInterval, (s : ℝ) ∈ Set.Ioo 0 1 → (t : ℝ) ∈ Set.Ioo 0 1 →
      arc e s ≠ arc f t)

def HasCyclePacking {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ c : Fin k → Σ v : V, G.Walk v v,
    (∀ i, (c i).2.IsCycle) ∧
    ∀ i j, i ≠ j → ∀ v, v ∈ (c i).2.support → v ∉ (c j).2.support

noncomputable def cyclePackingNumber {V : Type} (G : SimpleGraph V) : ℕ :=
  sSup {k | HasCyclePacking G k}

noncomputable def feedbackVertexNumber {V : Type} (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ X : Finset V, X.card = k ∧ (G.induce ((X : Set V)ᶜ)).IsAcyclic}

def wishpool_target_prop : Prop :=
  ∃ a b : ℝ, 0 < a ∧ a ≤ b ∧ ∀ N : ℕ,
    ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      ¬ IsPlanar G ∧ 2 ≤ cyclePackingNumber G ∧ N ≤ cyclePackingNumber G ∧
      a * (cyclePackingNumber G : ℝ) * Real.log (cyclePackingNumber G) ≤
        (feedbackVertexNumber G : ℝ) ∧
      (feedbackVertexNumber G : ℝ) ≤
        b * (cyclePackingNumber G : ℝ) * Real.log (cyclePackingNumber G)
