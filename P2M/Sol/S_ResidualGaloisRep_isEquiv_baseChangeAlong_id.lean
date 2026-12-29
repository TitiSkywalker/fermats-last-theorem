module
public import Mathlib.RingTheory.TensorProduct.Basic
public import Mathlib.RingTheory.LocalRing.ResidueField.Basic
public import Definitions.Def_GaloisRep_ResidualEquiv
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ResidualGaloisRep_isEquiv_baseChangeAlong_id

open scoped TensorProduct

namespace ResidualGaloisRep
p2m_export "ResidualGaloisRep" "IsEquiv baseChangeAlong V ρ"
namespace D5Sol
p2m_open "ResidualGaloisRep"

variable {k : Type} [Field k]

theorem isEquiv_baseChangeAlong_of_apply_eq (ρ : ResidualGaloisRep k) (φ : k →+* k)
    (hφ : ∀ x, φ x = x) : ρ.IsEquiv (ρ.baseChangeAlong φ) := by
  obtain rfl : φ = RingHom.id k := RingHom.ext hφ
  exact ⟨⟨((TensorProduct.lid k ρ.V).symm : ρ.V ≃ₗ[k] (ρ.baseChangeAlong (RingHom.id k)).V),
    fun σ x => rfl⟩⟩

end ResidualGaloisRep.D5Sol

theorem solution {k : Type} [Field k] (ρ : ResidualGaloisRep k) :
    ρ.IsEquiv (ρ.baseChangeAlong (RingHom.id k)) :=
  ResidualGaloisRep.D5Sol.isEquiv_baseChangeAlong_of_apply_eq ρ _ fun _ => rfl
