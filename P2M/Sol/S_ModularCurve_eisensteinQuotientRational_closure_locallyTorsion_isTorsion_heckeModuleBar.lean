module
public import Mathlib
public import Definitions.Def_ModularCurve_MazurStepThreeInputs
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_ModularCurve_JZeroTorsionFinite
public import Definitions.Def_ModularCurve_EisensteinIdeal
public import Theorems.Thm_Submodule_Quotient_isOfFinAddOrder_of_forall_isMaximal_of_subalgebra_fg
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_eisensteinQuotientRational_closure_locallyTorsion_isTorsion_heckeModuleBar

open ModularCurve AlgebraicCurve

set_option autoImplicit false

noncomputable section

namespace S15
namespace RowB

open ModularCurve

theorem eisensteinEval_surjective (N : ℕ) : Function.Surjective (eisensteinEval N) :=
  fun n => ⟨MvPolynomial.C n, by rw [eisensteinEval, MvPolynomial.aeval_C]; rfl⟩

theorem exists_prime_eq_eisensteinMaximalIdeal_of_isMaximal_of_le (N : ℕ) (𝔫 : Ideal HeckeAlg)
    (h𝔫 : 𝔫.IsMaximal) (hle : eisensteinIdeal N ≤ 𝔫) :
    ∃ q : ℕ, q.Prime ∧ 𝔫 = eisensteinMaximalIdeal N q := by
  classical
  set φ : HeckeAlg →+* ℤ := (eisensteinEval N).toRingHom with hφ
  have hsurj : Function.Surjective φ := eisensteinEval_surjective N
  have hker : RingHom.ker φ ≤ 𝔫 := fun t ht => hle ((mem_eigenIdeal_iff _ t).mpr ht)

  have hcm : Ideal.comap φ (Ideal.map φ 𝔫) = 𝔫 := by
    rw [Ideal.comap_map_of_surjective φ hsurj, sup_eq_left]
    exact fun t ht => hker ht

  have hM : (Ideal.map φ 𝔫).IsMaximal := by
    rcases Ideal.map_eq_top_or_isMaximal_of_surjective φ hsurj h𝔫 with htop | hm
    · exact absurd (by rw [← hcm, htop, Ideal.comap_top]) h𝔫.ne_top
    · exact hm

  obtain ⟨m, hm⟩ : ∃ m : ℤ, Ideal.map φ 𝔫 = Ideal.span {m} :=
    ⟨_, (IsPrincipalIdealRing.principal (Ideal.map φ 𝔫)).span_singleton_generator.symm⟩
  have hm0 : m ≠ 0 := by
    rintro rfl
    rw [Ideal.span_singleton_zero] at hm

    have h2 : (⊥ : Ideal ℤ) < Ideal.span {(2 : ℤ)} :=
      bot_lt_iff_ne_bot.mpr (by rw [Ne, Ideal.span_singleton_eq_bot]; decide)
    have htop : Ideal.span {(2 : ℤ)} ≠ ⊤ := by
      rw [Ne, Ideal.span_singleton_eq_top]; decide
    exact htop ((hm ▸ hM).1.2 _ h2)
  have hprime : Prime m := (Ideal.span_singleton_prime hm0).mp (hm ▸ hM.isPrime)
  refine ⟨m.natAbs, Int.prime_iff_natAbs_prime.mp hprime, ?_⟩
  rw [eisensteinMaximalIdeal, Int.span_natAbs, ← hm]
  exact hcm.symm

end S15.RowB

theorem solution
    (p : ℕ) [Fact p.Prime] (hcomm : HeckeOperatorsCommuteBar p)
    (hseam : (Subalgebra.toSubmodule (Algebra.adjoin ℤ (Set.range (heckeOperatorBar p)))).FG)
    (hdiv : ∀ m : ℕ, m ≠ 0 → ∀ x : JZero p, ∃ y : JZero p, m • y = x)
    (htorsfin : ∀ n : ℕ, 0 < n → JZeroTorsionFinite p n) :
    letI := heckeModuleBar p
    ∀ z ∈ AddSubgroup.closure (eisensteinQuotientRational p (heckeModuleBar p)),
      (∀ q : ℕ, q.Prime →
          ∃ s : HeckeAlg, s ∉ eisensteinMaximalIdeal p q ∧ IsOfFinAddOrder (s • z)) →
        IsOfFinAddOrder z := by
  letI := heckeModuleBar p
  intro z _ hloc
  refine Submodule.Quotient.isOfFinAddOrder_of_forall_isMaximal_of_subalgebra_fg
    (heckeEvalBar hcomm) (heckeModuleBar_smul_def hcomm)
    (Algebra.adjoin ℤ (Set.range (heckeOperatorBar p))) hseam
    (fun t => by rw [heckeEvalBar_apply]; exact (heckeEvalBarAux hcomm t).2)
    (eisensteinIdeal p) (eisensteinKernel (JZero p) (eisensteinIdeal p)) (fun _ h => h) z ?_
  intro 𝔫 h𝔫 hle
  obtain ⟨q, hq, rfl⟩ :=
    S15.RowB.exists_prime_eq_eisensteinMaximalIdeal_of_isMaximal_of_le p 𝔫 h𝔫 hle
  obtain ⟨s, hs, hfin⟩ := hloc q hq
  exact ⟨s, hs, hfin⟩
