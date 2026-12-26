module
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_sum_absLogHeight_roots_le_coeff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicCurve.sum_absLogHeight_roots_le_coeff {ι : Type*} (t : Finset ι)
    (α : ι → AlgebraicClosure ℚ) (m : ι → ℕ) {n : ℕ} (hdeg : ∑ i ∈ t, m i ≤ n) :
    ∑ i ∈ t, (m i : ℝ) * absLogHeight ![α i, 1]
      ≤ absLogHeight (fun k : Fin (n + 1) =>
          (∏ i ∈ t, (Polynomial.X - Polynomial.C (α i)) ^ m i).coeff k)
        + Real.log (Real.sqrt (n + 1)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_sum_absLogHeight_roots_le_coeff.solution
