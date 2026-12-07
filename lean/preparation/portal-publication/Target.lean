import Mathlib

open scoped BigOperators NNReal

/-- Finite simple subcubic graphs with an edge and no odd cycle shorter than `g`. -/
structure HausmannQuestion51.GirthClass (g : ℕ) where
  n : ℕ
  graph : SimpleGraph (Fin n)
  hasEdge : graph.edgeSet.Nonempty
  subcubic : ∀ v, (graph.neighborSet v).ncard ≤ 3
  oddGirthAtLeast : ∀ {v} (p : graph.Walk v v), p.IsCycle → Odd p.length → g ≤ p.length

/-- The edge weight summed over unordered edges. -/
noncomputable def HausmannQuestion51.totalWeight {n : ℕ} (G : SimpleGraph (Fin n)) (w : G.edgeSet → ℝ≥0) : ℝ≥0 := by
  classical
  exact ∑ e, w e

/-- Nonnegative edge weights of strictly positive total weight. -/
noncomputable def HausmannQuestion51.PositiveWeighting {n : ℕ} (G : SimpleGraph (Fin n)) :=
  {w : G.edgeSet → ℝ≥0 // 0 < HausmannQuestion51.totalWeight G w}

/-- The weight of the cut with sides `S` and its complement. -/
noncomputable def HausmannQuestion51.cutWeight {n : ℕ} (G : SimpleGraph (Fin n)) (w : G.edgeSet → ℝ≥0)
    (S : Finset (Fin n)) : ℝ≥0 := by
  classical
  exact ∑ e : G.edgeSet, if ∃ u ∈ S, ∃ v ∉ S, e.val = s(u, v) then w e else 0

/-- The maximum cut weight over all vertex subsets. -/
noncomputable def HausmannQuestion51.maxCut {n : ℕ} (G : SimpleGraph (Fin n)) (w : G.edgeSet → ℝ≥0) : ℝ≥0 :=
  Finset.univ.sup (HausmannQuestion51.cutWeight G w)

/-- The maximum cut weight divided by total edge weight. -/
noncomputable def HausmannQuestion51.weightedRatio {n : ℕ} (G : SimpleGraph (Fin n)) (w : HausmannQuestion51.PositiveWeighting G) : ℝ :=
  (HausmannQuestion51.maxCut G w.val : ℝ) / (HausmannQuestion51.totalWeight G w.val : ℝ)

/-- The maximum number of crossing edges divided by the number of edges. -/
noncomputable def HausmannQuestion51.unweightedRatio {n : ℕ} (G : SimpleGraph (Fin n)) : ℝ :=
  (HausmannQuestion51.maxCut G (fun _ => 1) : ℝ) / (Nat.card G.edgeSet : ℝ)

noncomputable def HausmannQuestion51.worstWeighted (g : ℕ) : ℝ :=
  sInf (Set.range fun G : HausmannQuestion51.GirthClass g =>
    sInf (Set.range (HausmannQuestion51.weightedRatio G.graph)))

noncomputable def HausmannQuestion51.worstUnweighted (g : ℕ) : ℝ :=
  sInf (Set.range fun G : HausmannQuestion51.GirthClass g => HausmannQuestion51.unweightedRatio G.graph)

/-- The affirmative assertion in Will Hausmann's Question 5.1. -/
def wishpool_target_prop : Prop :=
  ∀ g : ℕ, Odd g → 5 ≤ g →
    HausmannQuestion51.worstWeighted g = HausmannQuestion51.worstUnweighted g
