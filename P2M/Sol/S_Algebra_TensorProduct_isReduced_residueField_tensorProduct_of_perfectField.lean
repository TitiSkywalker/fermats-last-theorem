module

public import Mathlib
public import P2M.Sol.S_Algebra_isReduced_tensorProduct_of_perfectField
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_TensorProduct_isReduced_residueField_tensorProduct_of_perfectField

set_option autoImplicit false

open IsLocalRing TensorProduct

theorem solution
    (A' : Type*) [CommRing A'] [IsLocalRing A'] [PerfectField (ResidueField A')]
    (A : Type*) [CommRing A] [IsLocalRing A] [Algebra A' A] [IsLocalHom (algebraMap A' A)]
    (C : Type*) [CommRing C] [Algebra A' C]
    (h : IsReduced (ResidueField A' ⊗[A'] C)) :
    IsReduced (ResidueField A ⊗[A'] C) ∧ IsReduced (ResidueField A ⊗[A] (A ⊗[A'] C)) := by
  haveI : IsReduced (ResidueField A' ⊗[A'] C) := h

  haveI hgeo : IsReduced (ResidueField A ⊗[ResidueField A'] (ResidueField A' ⊗[A'] C)) :=
    Algebra.isReduced_tensorProduct_of_perfectField (ResidueField A') (ResidueField A' ⊗[A'] C)
      (ResidueField A)
  have h1 : IsReduced (ResidueField A ⊗[A'] C) := by
    let e := Algebra.TensorProduct.cancelBaseChange A' (ResidueField A') (ResidueField A)
      (ResidueField A) C
    exact isReduced_of_injective e.symm e.symm.injective
  refine ⟨h1, ?_⟩

  haveI := h1
  let e' := Algebra.TensorProduct.cancelBaseChange A' A (ResidueField A) (ResidueField A) C
  exact isReduced_of_injective e' e'.injective

end S_Algebra_TensorProduct_isReduced_residueField_tensorProduct_of_perfectField
end P2MW
end

-- merged from Theorems/Thm_Algebra_TensorProduct_isReduced_residueField_tensorProduct_of_perfectField.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing TensorProduct

theorem Algebra.TensorProduct.isReduced_residueField_tensorProduct_of_perfectField
    (A' : Type*) [CommRing A'] [IsLocalRing A'] [PerfectField (ResidueField A')]
    (A : Type*) [CommRing A] [IsLocalRing A] [Algebra A' A] [IsLocalHom (algebraMap A' A)]
    (C : Type*) [CommRing C] [Algebra A' C]
    (h : IsReduced (ResidueField A' ⊗[A'] C)) :
    IsReduced (ResidueField A ⊗[A'] C) ∧ IsReduced (ResidueField A ⊗[A] (A ⊗[A'] C)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_isReduced_residueField_tensorProduct_of_perfectField.solution

end
