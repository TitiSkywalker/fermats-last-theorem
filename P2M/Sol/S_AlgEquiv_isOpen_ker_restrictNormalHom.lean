module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgEquiv_isOpen_ker_restrictNormalHom

set_option autoImplicit false

theorem solution (K L : Type*) [Field K] [Field L] [Algebra K L]
    (E : Type*) [Field E] [Algebra K E] [Algebra E L] [IsScalarTower K E L] [Normal K E]
    [FiniteDimensional K E] :
    IsOpen ((AlgEquiv.restrictNormalHom (F := K) (K₁ := L) E).ker : Set (L ≃ₐ[K] L)) := by
  let ι : E →ₐ[K] L := IsScalarTower.toAlgHom K E L
  let L' : IntermediateField K L := ι.fieldRange
  haveI : FiniteDimensional K L' := Module.Finite.equiv
    (((IntermediateField.topEquiv (F := K) (E := E)).symm.trans (IntermediateField.equivMap ⊤ ι)).trans
      (IntermediateField.equivOfEq (AlgHom.fieldRange_eq_map ι).symm)).toLinearEquiv
  apply Subgroup.isOpen_mono (H₁ := L'.fixingSubgroup) ?_ (IntermediateField.fixingSubgroup_isOpen L')
  intro σ hσ
  rw [IntermediateField.mem_fixingSubgroup_iff] at hσ
  rw [MonoidHom.mem_ker]
  apply AlgEquiv.ext
  intro y
  apply (algebraMap E L).injective
  have hc := AlgEquiv.restrictNormal_commutes σ E y
  change algebraMap E L ((σ.restrictNormal E) y) = algebraMap E L ((1 : E ≃ₐ[K] E) y)
  rw [AlgEquiv.one_apply, hc]
  exact hσ _ (AlgHom.mem_fieldRange.mpr ⟨y, rfl⟩)

end S_AlgEquiv_isOpen_ker_restrictNormalHom
end P2MW
end

-- merged from Theorems/Thm_AlgEquiv_isOpen_ker_restrictNormalHom.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgEquiv.isOpen_ker_restrictNormalHom (K L : Type*) [Field K] [Field L] [Algebra K L]
    (E : Type*) [Field E] [Algebra K E] [Algebra E L] [IsScalarTower K E L] [Normal K E]
    [FiniteDimensional K E] :
    IsOpen ((AlgEquiv.restrictNormalHom (F := K) (K₁ := L) E).ker : Set (L ≃ₐ[K] L)) := by p2m_exact_reverting @_root_.P2MW.S_AlgEquiv_isOpen_ker_restrictNormalHom.solution

end
