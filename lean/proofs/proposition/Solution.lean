-- trureturing-ref: 6a8f937d37846efcc7c664305f7b5038f5239c57
import Target
import D5.S3.Combinatorics.Graph.SpectralBounds.SchmidtTuraThresholdInertia

private theorem schmidtTuraListed_iff (a b c d : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    SchmidtTura.Listed a b c d ↔
      ∃ r ∈ schmidtTuraSignatures, schmidtTuraSignatureLE r (a, b, c, d) := by
  have ha' : 1 ≤ a := ha
  have hb' : 1 ≤ b := hb
  have hc' : 1 ≤ c := hc
  have hd' : 1 ≤ d := hd
  simp only [SchmidtTura.Listed, schmidtTuraSignatures, List.mem_cons, List.not_mem_nil,
    or_false, or_and_right, exists_or, exists_eq_left, schmidtTuraSignatureLE,
    ha', hb', hc', hd', true_and, and_true]

theorem wishpool_solution : wishpool_target_prop := by
  intro a b c d ha hb hc hd
  change SchmidtTura.TwoPositive a b c d ↔ _
  exact (SchmidtTura.two_positive_iff_listed a b c d ha hb hc hd).trans
    (schmidtTuraListed_iff a b c d ha hb hc hd)
