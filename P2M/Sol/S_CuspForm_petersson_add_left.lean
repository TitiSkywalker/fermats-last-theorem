module
public import Definitions.Def_CuspForm_Petersson
public import Definitions.Def_AutomorphicForm_HyperbolicMeasure
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_petersson_add_left

set_option autoImplicit false

noncomputable section

open MeasureTheory UpperHalfPlane Filter Topology
open scoped MatrixGroups ModularForm ComplexConjugate Modular

namespace AlliAux1Pet

variable {N : ℕ} {k : ℤ}

def tr (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) (σ : SL(2, ℤ)) : ℍ → ℂ :=
  ⇑f ∣[k] (σ⁻¹ : SL(2, ℤ))

theorem tr_eq_coe_translate (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) (σ : SL(2, ℤ)) :
    tr f σ = ⇑(CuspForm.translate f (σ⁻¹ : SL(2, ℤ))) := by
  rw [CuspForm.coe_translate]; rfl

theorem continuous_tr (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) (σ : SL(2, ℤ)) :
    Continuous (tr f σ) := by
  rw [tr_eq_coe_translate]
  exact (CuspForm.translate f (σ⁻¹ : SL(2, ℤ))).holo'.continuous

theorem petersson_tr (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (σ : SL(2, ℤ)) (τ : ℍ) :
    UpperHalfPlane.petersson k (tr f σ) (tr g σ) τ =
      UpperHalfPlane.petersson k ⇑f ⇑g ((σ⁻¹ : SL(2, ℤ)) • τ) :=
  UpperHalfPlane.petersson_slash_SL k ⇑f ⇑g σ⁻¹ τ

def summand (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k)
    (q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) (τ : ℍ) : ℂ :=
  UpperHalfPlane.petersson k (tr f q.out) (tr g q.out) τ

theorem integrand_eq_finsum (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (τ : ℍ) :
    CuspForm.peterssonIntegrand f g τ = ∑ᶠ q, summand f g q τ := rfl

theorem integrand_eq_sum [Fintype (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)]
    (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (τ : ℍ) :
    CuspForm.peterssonIntegrand f g τ = ∑ q, summand f g q τ := by
  rw [integrand_eq_finsum, finsum_eq_sum_of_fintype]

theorem summand_add (f₁ f₂ g : CuspForm (CongruenceSubgroup.Gamma0 N) k)
    (q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) (τ : UpperHalfPlane) :
    summand (f₁ + f₂) g q τ = summand f₁ g q τ + summand f₂ g q τ := by
  simp only [summand, tr, CuspForm.coe_add, SlashAction.add_slash, UpperHalfPlane.petersson,
    Pi.add_apply, map_add]
  ring

theorem integrand_add [Fintype (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)]
    (f₁ f₂ g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (τ : UpperHalfPlane) :
    CuspForm.peterssonIntegrand (f₁ + f₂) g τ =
      CuspForm.peterssonIntegrand f₁ g τ + CuspForm.peterssonIntegrand f₂ g τ := by
  rw [integrand_eq_sum, integrand_eq_sum, integrand_eq_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun q _ => summand_add f₁ f₂ g q τ

section fin
variable [NeZero N]

scoped instance : Finite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) :=
  Subgroup.finite_quotient_of_finiteIndex

theorem continuous_integrand (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) :
    Continuous (CuspForm.peterssonIntegrand f g) := by
  haveI := Fintype.ofFinite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)
  have : CuspForm.peterssonIntegrand f g = fun τ => ∑ q, summand f g q τ :=
    funext (integrand_eq_sum f g)
  rw [this]
  refine continuous_finsetSum _ fun q _ => ?_
  exact UpperHalfPlane.petersson_continuous k (continuous_tr f _) (continuous_tr g _)

theorem integrand_bounded (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) :
    ∃ C, ∀ τ, ‖CuspForm.peterssonIntegrand f g τ‖ ≤ C := by
  haveI := Fintype.ofFinite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)
  obtain ⟨C, hC⟩ := CuspFormClass.petersson_bounded_left k
    (CongruenceSubgroup.Gamma0 N : Subgroup (GL (Fin 2) ℝ)) f g
  refine ⟨∑ _q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N, C, fun τ => ?_⟩
  rw [integrand_eq_sum]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun q _ => ?_)
  unfold summand
  rw [petersson_tr]
  exact hC _

theorem integrableOn_integrand (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) :
    IntegrableOn (CuspForm.peterssonIntegrand f g) 𝒟 volume := by
  obtain ⟨C, hC⟩ := integrand_bounded f g
  refine Measure.integrableOn_of_bounded (M := C)
    FLT.FundamentalDomainVolume.volume_fd_lt_top.ne
    (continuous_integrand f g).aestronglyMeasurable ?_
  exact Eventually.of_forall hC

end fin

end AlliAux1Pet
p2m_reactivate "P2MW.S_CuspForm_petersson_add_left.AlliAux1Pet"
theorem solution {N : ℕ} {k : ℤ} [NeZero N]
    (f₁ f₂ g : CuspForm (CongruenceSubgroup.Gamma0 N) k) :
    CuspForm.petersson (f₁ + f₂) g = CuspForm.petersson f₁ g + CuspForm.petersson f₂ g := by
  haveI := Fintype.ofFinite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)
  rw [CuspForm.petersson_def, CuspForm.petersson_def, CuspForm.petersson_def,
    ← MeasureTheory.integral_add (AlliAux1Pet.integrableOn_integrand f₁ g)
      (AlliAux1Pet.integrableOn_integrand f₂ g)]
  exact MeasureTheory.integral_congr_ae
    (Filter.Eventually.of_forall fun τ => AlliAux1Pet.integrand_add f₁ f₂ g τ)

end
p2m_reactivate "P2MW.S_CuspForm_petersson_add_left.AlliAux1Pet"
