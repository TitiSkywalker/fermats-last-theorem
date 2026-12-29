module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_HeckeEis_EichlerIntegral
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_IsEichlerIntegral_exists_sub_eq_const

set_option autoImplicit false

noncomputable section

namespace HeckeEis
p2m_export "HeckeEis" "BinaryForm binarySubst binaryFormRepSL binaryFormRepSL_apply_coe IsEichlerIntegral"
p2m_open "HeckeEis"

open UpperHalfPlane MvPolynomial ModularForm CongruenceSubgroup
open scoped MatrixGroups ModularForm

namespace EichlerIntegralAux

section Expansion

variable {K : Type*} [CommRing K] {n : ℕ}

end Expansion

section Calculus

theorem apply_eq_apply_of_hasDerivAt_zero {D : ℂ → ℂ}
    (hD : ∀ τ : ℍ, HasDerivAt D 0 ↑τ) (z w : ℍ) : D ↑z = D ↑w := by
  have hmem : ∀ σ : ℍ, (↑σ : ℂ) ∈ {c : ℂ | 0 < c.im} := fun σ => σ.2
  refine isOpen_upperHalfPlaneSet.is_const_of_fderiv_eq_zero
    ((convex_halfSpace_im_gt 0).isPreconnected)
    (fun x hx => ((hD ⟨x, hx⟩).differentiableAt).differentiableWithinAt)
    (fun x hx => ?_) (hmem z) (hmem w)
  have h0 := ((hD ⟨x, hx⟩).hasFDerivAt).fderiv
  rw [Pi.zero_apply, h0]
  ext1
  simp

end Calculus

section RepDeriv

variable {n : ℕ}

end RepDeriv

end EichlerIntegralAux

open EichlerIntegralAux in

theorem SolMain.const {n : ℕ} {f : ℍ → ℂ} {F G : ℍ → ↥(BinaryForm ℂ n)}
    (hF : IsEichlerIntegral n f F) (hG : IsEichlerIntegral n f G) :
    ∃ v : ↥(BinaryForm ℂ n), ∀ τ : ℍ, F τ - G τ = v := by
  refine ⟨F I - G I, fun τ => ?_⟩
  apply Subtype.ext
  rw [AddSubgroupClass.coe_sub, AddSubgroupClass.coe_sub]
  refine MvPolynomial.ext _ _ fun d => ?_
  rw [coeff_sub, coeff_sub]
  have key : ∀ σ : ℍ, HasDerivAt
      (fun z : ℂ => coeff d ((F (ofComplex z) : ↥(BinaryForm ℂ n)) : MvPolynomial (Fin 2) ℂ)
        - coeff d ((G (ofComplex z) : ↥(BinaryForm ℂ n)) : MvPolynomial (Fin 2) ℂ)) 0 ↑σ :=
    fun σ => ((hF d σ).sub (hG d σ)).congr_deriv (sub_self _)
  have hc := apply_eq_apply_of_hasDerivAt_zero key τ I
  simpa only [ofComplex_apply] using hc

end HeckeEis

end

open scoped MatrixGroups ModularForm in
theorem solution {n : ℕ} {f : UpperHalfPlane → ℂ}
    {F G : UpperHalfPlane → ↥(HeckeEis.BinaryForm ℂ n)}
    (hF : HeckeEis.IsEichlerIntegral n f F) (hG : HeckeEis.IsEichlerIntegral n f G) :
    ∃ v : ↥(HeckeEis.BinaryForm ℂ n), ∀ τ : UpperHalfPlane, F τ - G τ = v :=
  HeckeEis.SolMain.const hF hG

