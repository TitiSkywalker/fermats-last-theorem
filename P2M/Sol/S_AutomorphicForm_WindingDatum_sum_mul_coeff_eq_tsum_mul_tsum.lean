module
public import Mathlib
public import Definitions.Def_AutomorphicForm_WindingDatum
public import Theorems.Thm_AutomorphicForm_WindingDatum_exists_forall_summable_norm_fibreTerm_and_norm_fibreCoeff_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_WindingDatum_sum_mul_coeff_eq_tsum_mul_tsum

set_option autoImplicit false

open MeasureTheory

namespace AutomorphicForm
p2m_export "AutomorphicForm" "WindingDatum WindingDatum.fibreTerm WindingDatum.coeff WindingDatum.exists_forall_summable_norm_fibreTerm_and_norm_fibreCoeff_le"
namespace WindingDatum
p2m_export "AutomorphicForm.WindingDatum" "fibreTerm fibreCoeff coeff lam χ θ₀ m Ψ x₀ hsub n₀ sub exists_forall_summable_norm_fibreTerm_and_norm_fibreCoeff_le"
namespace PairingUnfold
p2m_open "AutomorphicForm.WindingDatum AutomorphicForm"

variable {r d c : ℕ} (𝒟 : AutomorphicForm.WindingDatum r d c)

end AutomorphicForm.WindingDatum.PairingUnfold

