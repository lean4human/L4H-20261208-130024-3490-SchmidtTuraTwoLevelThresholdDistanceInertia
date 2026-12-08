import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Metric

/-- The four vertex blocks in creation order, of sizes `a, b, c, d`. -/
abbrev schmidtTuraVertex (a b c d : ℕ) := Σ i : Fin 4, Fin (![a, b, c, d] i)

/-- In the creation sequence `0^a 1^b 0^c 1^d`, a pair of distinct vertices is
adjacent when the later vertex belongs to either dominating block. -/
def schmidtTuraGraph (a b c d : ℕ) : SimpleGraph (schmidtTuraVertex a b c d) where
  Adj u v := u ≠ v ∧ ((max u.1 v.1 : Fin 4) = 1 ∨ max u.1 v.1 = 3)
  symm := ⟨fun {u v} h => ⟨Ne.symm h.1, by simpa only [max_comm] using h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- The real matrix of shortest-path distances. A positive `d` makes the graph connected. -/
noncomputable def schmidtTuraDistanceMatrix (a b c d : ℕ) :
    Matrix (schmidtTuraVertex a b c d) (schmidtTuraVertex a b c d) ℝ :=
  fun u v => ((schmidtTuraGraph a b c d).dist u v : ℝ)

theorem schmidtTuraDistanceHermitian (a b c d : ℕ) :
    (schmidtTuraDistanceMatrix a b c d).IsHermitian := by
  ext i j
  simp [schmidtTuraDistanceMatrix, Matrix.conjTranspose_apply, SimpleGraph.dist_comm]

/-- Two indices carry strictly positive eigenvalues. Indices count multiplicity. -/
def schmidtTuraTwoPositive (a b c d : ℕ) : Prop :=
  ∃ i j, i ≠ j ∧ 0 < (schmidtTuraDistanceHermitian a b c d).eigenvalues i ∧
    0 < (schmidtTuraDistanceHermitian a b c d).eigenvalues j

/-- The signatures listed in Conjecture 8.3, in the order `(t₁, s₁, t₂, s₂)`. -/
def schmidtTuraSignatures : List (ℕ × ℕ × ℕ × ℕ) :=
  [(1, 1, 1, 9), (1, 1, 2, 4), (1, 1, 3, 3), (1, 2, 1, 7), (1, 3, 1, 6),
   (1, 5, 1, 5), (2, 1, 1, 5), (3, 1, 1, 3), (3, 3, 1, 1), (4, 2, 1, 1),
   (5, 1, 1, 2), (5, 1, 5, 1), (6, 1, 3, 1), (7, 1, 2, 1), (9, 1, 1, 1)]

/-- Coordinatewise comparison with the smaller signature on the left. -/
def schmidtTuraSignatureLE (r s : ℕ × ℕ × ℕ × ℕ) : Prop :=
  r.1 ≤ s.1 ∧ r.2.1 ≤ s.2.1 ∧ r.2.2.1 ≤ s.2.2.1 ∧ r.2.2.2 ≤ s.2.2.2

def wishpool_target_prop : Prop :=
  ∀ a b c d : ℕ, 0 < a → 0 < b → 0 < c → 0 < d →
    (schmidtTuraTwoPositive a b c d ↔
      ∃ r ∈ schmidtTuraSignatures, schmidtTuraSignatureLE r (a, b, c, d))
