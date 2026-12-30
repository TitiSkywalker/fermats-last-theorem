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
namespace P2MW.S_CuspForm_petersson_conj_symm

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

theorem summand_conj (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k)
    (q : SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) (τ : UpperHalfPlane) :
    starRingEnd ℂ (summand g f q τ) = summand f g q τ := by
  simp only [summand, UpperHalfPlane.petersson, map_mul, starRingEnd_self_apply, map_zpow₀,
    Complex.conj_ofReal]
  ring

theorem integrand_conj [Fintype (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)]
    (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) (τ : UpperHalfPlane) :
    starRingEnd ℂ (CuspForm.peterssonIntegrand g f τ) = CuspForm.peterssonIntegrand f g τ := by
  rw [integrand_eq_sum, integrand_eq_sum, map_sum]
  exact Finset.sum_congr rfl fun q _ => summand_conj f g q τ

section fin
variable [NeZero N]

scoped instance : Finite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N) :=
  Subgroup.finite_quotient_of_finiteIndex

end fin

end AlliAux1Pet
p2m_reactivate "P2MW.S_CuspForm_petersson_conj_symm.AlliAux1Pet"
theorem solution {N : ℕ} {k : ℤ} [NeZero N]
    (f g : CuspForm (CongruenceSubgroup.Gamma0 N) k) :
    starRingEnd ℂ (CuspForm.petersson g f) = CuspForm.petersson f g := by
  haveI := Fintype.ofFinite (SL(2, ℤ) ⧸ CongruenceSubgroup.Gamma0 N)
  rw [CuspForm.petersson_def, CuspForm.petersson_def, ← integral_conj]
  exact MeasureTheory.integral_congr_ae
    (Filter.Eventually.of_forall fun τ => AlliAux1Pet.integrand_conj f g τ)

end
p2m_reactivate "P2MW.S_CuspForm_petersson_conj_symm.AlliAux1Pet"
