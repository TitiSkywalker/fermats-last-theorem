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
namespace P2MW.S_CuspForm_petersson_smul_left

set_option autoImplicit false

noncomputable section

open MeasureTheory UpperHalfPlane Filter Topology
open scoped MatrixGroups ModularForm ComplexConjugate Modular

namespace AlliAux1Pet

variable {N : ℕ} {k : ℤ}

def tr (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) (σ : SL(2, ℤ)) : ℍ → ℂ :=
  ⇑f ∣[k] (σ⁻¹ : SL(2, ℤ))

def summand (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k)
    (q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) (τ : ℍ) : ℂ :=
  UpperHalfPlane.petersson k (tr f q.out) (tr g q.out) τ

theorem integrand_eq_finsum (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (τ : ℍ) :
    CuspForm.peterssonIntegrand f g τ = ∑ᶠ q, summand f g q τ := rfl

theorem integrand_eq_sum [Fintype (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)]
    (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (τ : ℍ) :
    CuspForm.peterssonIntegrand f g τ = ∑ q, summand f g q τ := by
  rw [integrand_eq_finsum, finsum_eq_sum_of_fintype]

theorem summand_smul (c : ℂ) (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k)
    (q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) (τ : UpperHalfPlane) :
    summand (c • f) g q τ = starRingEnd ℂ c * summand f g q τ := by
  simp only [summand, tr, CuspForm.IsGLPos.coe_smul, ModularForm.SL_smul_slash,
    UpperHalfPlane.petersson, Pi.smul_apply, smul_eq_mul, map_mul]
  ring

theorem integrand_smul [Fintype (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)]
    (c : ℂ) (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (τ : UpperHalfPlane) :
    CuspForm.peterssonIntegrand (c • f) g τ = starRingEnd ℂ c * CuspForm.peterssonIntegrand f g τ := by
  rw [integrand_eq_sum, integrand_eq_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun q _ => summand_smul c f g q τ

section fin
variable [NeZero N]

scoped instance : Finite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) :=
  Subgroup.finite_quotient_of_finiteIndex

end fin

end AlliAux1Pet
p2m_reactivate "P2MW.S_CuspForm_petersson_smul_left.AlliAux1Pet"
theorem solution {N : ℕ} {k : ℤ} [NeZero N]
    (c : ℂ) (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) :
    CuspForm.petersson (c • f) g = starRingEnd ℂ c * CuspForm.petersson f g := by
  haveI := Fintype.ofFinite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)
  rw [CuspForm.petersson_def, CuspForm.petersson_def, ← MeasureTheory.integral_const_mul]
  exact MeasureTheory.integral_congr_ae
    (Filter.Eventually.of_forall fun τ => AlliAux1Pet.integrand_smul c f g τ)

end
p2m_reactivate "P2MW.S_CuspForm_petersson_smul_left.AlliAux1Pet"
