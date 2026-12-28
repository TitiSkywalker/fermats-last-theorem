module

public import Mathlib
public import Definitions.Def_AlgebraicCurve_PlaceTaylorCoeff
public import Theorems.Thm_AlgebraicCurve_Place_mk_taylorCoeff_evalEval
public import Theorems.Thm_AlgebraicCurve_Place_mk_taylorCoeff_eq_C_add_X
public import Theorems.Thm_AlgebraicCurve_Place_evalEval_C_add_X_mk_taylorCoeff_eq_zero
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MvPolynomial_coeff_aeval_optionElim_C_add_X_sum_monomial_eq

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.Place Polynomial

namespace JetBridge

section TaylorHom

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end TaylorHom

end JetBridge

namespace JetBridgeMv

theorem coeff_aeval_congr {K : Type*} [CommRing K] {σ : Type*} (H : MvPolynomial σ K) (m : ℕ)
    (g g' : σ → PowerSeries K) (h : ∀ s, ∀ r, r < m → PowerSeries.coeff r (g s) = PowerSeries.coeff r (g' s)) :
    ∀ r, r < m → PowerSeries.coeff r (MvPolynomial.aeval g H) = PowerSeries.coeff r (MvPolynomial.aeval g' H) := by
  let I : Ideal (PowerSeries K) := Ideal.span {PowerSeries.X ^ m}
  have hq : ∀ s, Ideal.Quotient.mk I (g s) = Ideal.Quotient.mk I (g' s) := by
    intro s
    rw [Ideal.Quotient.eq, Ideal.mem_span_singleton, PowerSeries.X_pow_dvd_iff]
    intro r hr
    rw [map_sub, h s r hr, sub_self]
  have hcomp : (Ideal.Quotient.mkₐ K I).comp (MvPolynomial.aeval g)
      = (Ideal.Quotient.mkₐ K I).comp (MvPolynomial.aeval g') := by
    rw [MvPolynomial.comp_aeval, MvPolynomial.comp_aeval]
    congr 1
    funext s
    exact hq s
  have hdiff : MvPolynomial.aeval g H - MvPolynomial.aeval g' H ∈ I := by
    rw [← Ideal.Quotient.eq]
    exact congrArg (fun φ : MvPolynomial σ K →ₐ[K] (PowerSeries K ⧸ I) => φ H) hcomp
  rw [Ideal.mem_span_singleton, PowerSeries.X_pow_dvd_iff] at hdiff
  intro r hr
  have e := hdiff r hr
  rwa [map_sub, sub_eq_zero] at e

theorem coeff_aeval_optionElim_eq {K : Type*} [CommRing K] {e m : ℕ} (H : MvPolynomial (Option (Fin e)) K)
    (a : K) (w : Fin e → Fin m → K) (Y : Fin e → PowerSeries K)
    (hY : ∀ j (i : Fin m), PowerSeries.coeff (i : ℕ) (Y j) = w j i) (i : Fin m) :
    (MvPolynomial.aeval (fun o : Option (Fin e) =>
        Option.elim o (Polynomial.C a + Polynomial.X)
          (fun j => ∑ r : Fin m, Polynomial.monomial (r : ℕ) (w j r))) H).coeff i
      = PowerSeries.coeff (i : ℕ) (MvPolynomial.aeval (fun o : Option (Fin e) =>
        Option.elim o (PowerSeries.C a + PowerSeries.X) Y) H) := by
  set gP : Option (Fin e) → Polynomial K := fun o =>
    Option.elim o (Polynomial.C a + Polynomial.X) (fun j => ∑ r : Fin m, Polynomial.monomial (r : ℕ) (w j r))
    with hgP

  have hpush : ∀ H' : MvPolynomial (Option (Fin e)) K,
      ((MvPolynomial.aeval gP H' : Polynomial K) : PowerSeries K)
        = MvPolynomial.aeval (fun o => ((gP o : Polynomial K) : PowerSeries K)) H' := by
    intro H'
    induction H' using MvPolynomial.induction_on with
    | C c =>
      rw [MvPolynomial.aeval_C, MvPolynomial.aeval_C, Polynomial.algebraMap_eq, Polynomial.coe_C,
        PowerSeries.C_eq_algebraMap]
    | add p q hp hq => rw [map_add, map_add, Polynomial.coe_add, hp, hq]
    | mul_X p s hp => rw [map_mul, map_mul, Polynomial.coe_mul, hp, MvPolynomial.aeval_X, MvPolynomial.aeval_X]
  rw [← Polynomial.coeff_coe, hpush H]
  refine coeff_aeval_congr H m _ _ (fun o r hr => ?_) i i.2
  cases o with
  | none =>
    simp only [hgP, Option.elim]
    rw [Polynomial.coe_add, Polynomial.coe_C, Polynomial.coe_X]
  | some j =>
    simp only [hgP, Option.elim]
    rw [Polynomial.coeff_coe, finset_sum_coeff]
    simp only [coeff_monomial]
    rw [Finset.sum_eq_single (⟨r, hr⟩ : Fin m)]
    · simp [hY j ⟨r, hr⟩]
    · intro j' _ hj
      rw [if_neg]
      intro e2
      exact hj (Fin.ext e2)
    · intro hh; exact absurd (Finset.mem_univ _) hh

end JetBridgeMv

theorem solution {K : Type*} [CommRing K] {e m : ℕ}
    (H : MvPolynomial (Option (Fin e)) K) (a : K) (w : Fin e → Fin m → K) (Y : Fin e → PowerSeries K)
    (hY : ∀ j (i : Fin m), PowerSeries.coeff (i : ℕ) (Y j) = w j i) (i : Fin m) :
    (MvPolynomial.aeval (fun o : Option (Fin e) =>
        Option.elim o (Polynomial.C a + Polynomial.X)
          (fun j => ∑ r : Fin m, Polynomial.monomial (r : ℕ) (w j r))) H).coeff i
      = PowerSeries.coeff (i : ℕ) (MvPolynomial.aeval (fun o : Option (Fin e) =>
        Option.elim o (PowerSeries.C a + PowerSeries.X) Y) H) :=
  JetBridgeMv.coeff_aeval_optionElim_eq H a w Y hY i

end S_MvPolynomial_coeff_aeval_optionElim_C_add_X_sum_monomial_eq
end P2MW
end

-- merged from Theorems/Thm_MvPolynomial_coeff_aeval_optionElim_C_add_X_sum_monomial_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AlgebraicCurve.Place.instIsScalarTowerSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Divisor.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instSMulAlgEquiv AlgebraicCurve.Place.instIsPrincipalIdealRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instIsDiscreteValuationRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Pic0.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instAlgebraSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instMulActionAlgEquiv AlgebraicCurve.Pic0.instSMulAlgEquiv
attribute [-simp] AlgebraicCurve.Place.taylorRem_zero AlgebraicCurve.jetMatrix_order_zero AlgebraicCurve.Place.taylorCoeff_zero AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one AlgebraicCurve.Place.mk.injEq AlgebraicCurve.Divisor.degree_single AlgebraicCurve.Divisor.smul_single AlgebraicCurve.Place.smul_toValuationSubring AlgebraicCurve.Place.heightOneSpectrum_asIdeal AlgebraicCurve.Place.coe_algebraMap AlgebraicCurve.Place.ord_one AlgebraicCurve.Place.coe_smulRingEquiv_apply AlgebraicCurve.Pic0.coe_degZeroSMulHom AlgebraicCurve.Place.deg_smul AlgebraicCurve.Pic0.mk_zero AlgebraicCurve.Place.mk.sizeOf_spec AlgebraicCurve.Divisor.degree_smul AlgebraicCurve.Pic0.mk_add AlgebraicCurve.Place.ord_zero AlgebraicCurve.Place.ofHeightOneSpectrum_toValuationSubring

set_option autoImplicit false

theorem MvPolynomial.coeff_aeval_optionElim_C_add_X_sum_monomial_eq {K : Type*} [CommRing K] {e m : ℕ}
    (H : MvPolynomial (Option (Fin e)) K) (a : K) (w : Fin e → Fin m → K) (Y : Fin e → PowerSeries K)
    (hY : ∀ j (i : Fin m), PowerSeries.coeff (i : ℕ) (Y j) = w j i) (i : Fin m) :
    (MvPolynomial.aeval (fun o : Option (Fin e) =>
        Option.elim o (Polynomial.C a + Polynomial.X)
          (fun j => ∑ r : Fin m, Polynomial.monomial (r : ℕ) (w j r))) H).coeff i
      = PowerSeries.coeff (i : ℕ) (MvPolynomial.aeval (fun o : Option (Fin e) =>
        Option.elim o (PowerSeries.C a + PowerSeries.X) Y) H) := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_coeff_aeval_optionElim_C_add_X_sum_monomial_eq.solution

end
