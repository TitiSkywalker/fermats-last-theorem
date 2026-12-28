module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Bialgebra_counit_comp_algEquiv_of_comul_compat

open scoped TensorProduct

theorem solution
    (K : Type*) [CommRing K]
    (B₁ : Type*) [CommRing B₁] [Bialgebra K B₁]
    (B₂ : Type*) [CommRing B₂] [Bialgebra K B₂]
    (φ : B₁ ≃ₐ[K] B₂)
    (hφcomul : ∀ x, Coalgebra.comul (R := K) (φ x) =
        (_root_.TensorProduct.map φ.toLinearMap φ.toLinearMap) (Coalgebra.comul (R := K) x)) :
    ∀ x, Coalgebra.counit (R := K) (φ x) = Coalgebra.counit (R := K) x := by
  intro x

  let η : B₁ →ₗ[K] K := (Coalgebra.counit (R := K) (A := B₂)).comp φ.toLinearMap
  have hηx : η x = Coalgebra.counit (R := K) (φ x) := rfl
  rw [← hηx]

  have key : ∀ y : B₁,
      (TensorProduct.lid K B₁) ((η.rTensor B₁) (Coalgebra.comul (R := K) y)) = y := by
    intro y
    apply φ.injective
    have hnat : ∀ z : K ⊗[K] B₁,
        φ ((TensorProduct.lid K B₁) z) = (TensorProduct.lid K B₂) (φ.toLinearMap.lTensor K z) := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp
      | tmul r b => simp [map_smul]
      | add u v hu hv => simp [hu, hv]
    rw [hnat]
    have hcomp2 : φ.toLinearMap.lTensor K ∘ₗ η.rTensor B₁
        = (Coalgebra.counit (R := K) (A := B₂)).rTensor B₂
          ∘ₗ _root_.TensorProduct.map φ.toLinearMap φ.toLinearMap := by
      ext a b
      simp [η, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul]
    rw [show φ.toLinearMap.lTensor K (η.rTensor B₁ (Coalgebra.comul y))
          = (Coalgebra.counit (R := K) (A := B₂)).rTensor B₂
              ((_root_.TensorProduct.map φ.toLinearMap φ.toLinearMap) (Coalgebra.comul y)) from
        congrFun (congrArg DFunLike.coe hcomp2) _]
    rw [← hφcomul y]
    have hax := Coalgebra.rTensor_counit_comp_comul (R := K) (A := B₂)
    have hax' := congrFun (congrArg DFunLike.coe hax) (φ y)
    simp only [LinearMap.comp_apply] at hax'
    rw [hax']
    simp

  have A' : Coalgebra.counit (R := K)
      ((TensorProduct.lid K B₁) ((η.rTensor B₁) (Coalgebra.comul (R := K) x)))
      = Coalgebra.counit (R := K) x := by rw [key x]
  have hG_eq : Coalgebra.counit (R := K)
      ((TensorProduct.lid K B₁) ((η.rTensor B₁) (Coalgebra.comul (R := K) x)))
      = η x := by
    have hnat2 : ∀ z : K ⊗[K] B₁,
        Coalgebra.counit (R := K) ((TensorProduct.lid K B₁) z)
          = (TensorProduct.lid K K) ((Coalgebra.counit (R := K) (A := B₁)).lTensor K z) := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp
      | tmul r b => simp [TensorProduct.lid_tmul]
      | add u v hu hv => simp [map_add, hu, hv]
    rw [hnat2]
    have hswap : (Coalgebra.counit (R := K) (A := B₁)).lTensor K ∘ₗ η.rTensor B₁
        = η.rTensor K ∘ₗ (Coalgebra.counit (R := K) (A := B₁)).lTensor B₁ := by
      ext a b; simp [LinearMap.lTensor_tmul]
    rw [show (Coalgebra.counit (R := K) (A := B₁)).lTensor K (η.rTensor B₁ (Coalgebra.comul x))
          = η.rTensor K ((Coalgebra.counit (R := K) (A := B₁)).lTensor B₁ (Coalgebra.comul x)) from
        congrFun (congrArg DFunLike.coe hswap) _]
    have hax1 := Coalgebra.lTensor_counit_comp_comul (R := K) (A := B₁)
    have hax1' := congrFun (congrArg DFunLike.coe hax1) x
    simp only [LinearMap.comp_apply] at hax1'
    rw [hax1']
    simp [TensorProduct.lid_tmul]
  rw [← hG_eq]; exact A'

end S_Bialgebra_counit_comp_algEquiv_of_comul_compat
end P2MW
end

-- merged from Theorems/Thm_Bialgebra_counit_comp_algEquiv_of_comul_compat.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct in
theorem Bialgebra.counit_comp_algEquiv_of_comul_compat
    (K : Type*) [CommRing K]
    (B₁ : Type*) [CommRing B₁] [Bialgebra K B₁]
    (B₂ : Type*) [CommRing B₂] [Bialgebra K B₂]
    (φ : B₁ ≃ₐ[K] B₂)
    (hφcomul : ∀ x, Coalgebra.comul (R := K) (φ x) =
        (_root_.TensorProduct.map φ.toLinearMap φ.toLinearMap) (Coalgebra.comul (R := K) x)) :
    ∀ x, Coalgebra.counit (R := K) (φ x) = Coalgebra.counit (R := K) x := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_counit_comp_algEquiv_of_comul_compat.solution

end
