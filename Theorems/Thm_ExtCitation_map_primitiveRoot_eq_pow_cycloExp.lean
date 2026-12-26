module
public import Definitions.Def_ExtCitation_KummerBridge
public import P2M.Util
public import P2M.Sol.S_ExtCitation_map_primitiveRoot_eq_pow_cycloExp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace ExtCitation
open ValuationSubring
variable {p : ℕ} [Fact p.Prime]
variable {V : Type} [AddCommGroup V] [Module (ZMod p) V]
  [DistribMulAction (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) V]
  [SMulCommClass (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (ZMod p) V]
theorem map_primitiveRoot_eq_pow_cycloExp (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    {ξ : AlgebraicClosure ℚ} (hξ : IsPrimitiveRoot ξ p) : σ ξ = ξ ^ cycloExp p σ := by p2m_exact_reverting @_root_.P2MW.S_ExtCitation_map_primitiveRoot_eq_pow_cycloExp.solution
end ExtCitation
