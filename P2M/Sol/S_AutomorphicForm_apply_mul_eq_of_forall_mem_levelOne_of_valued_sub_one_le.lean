module
public import Definitions.Def_AutomorphicForm_ArchDerivCasimir
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_apply_mul_eq_of_forall_mem_levelOne_of_valued_sub_one_le

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm

namespace RS37S

variable (K : Type) [Field K] [NumberField K]

theorem mem_levelOne_inf_of_cong (N : Ideal (𝓞 K)) (hN : N ≠ ⊥) (S : Finset (HeightOneSpectrum (𝓞 K))) (n : ℕ)
    (hS : ∀ v : HeightOneSpectrum (𝓞 K), v.asIdeal ∣ N → v ∈ S)
    (hn : ∀ v ∈ S, ((Multiplicative.ofAdd (-(n : ℤ)) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) ≤
      idealBound (𝓞 K) N v)
    (k : AdelicGL2 (𝓞 K) K) (hkf : k ∈ finiteAdelicGL2Subgroup K)
    (hki : glFin (𝓞 K) K k ∈ finiteIntegralGL2 (𝓞 K) K)
    (hcong : ∀ v ∈ S, ∀ i j : Fin 2,
      Valued.v ((((k : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j -
          (1 : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j)).2 v) ≤
        ((Multiplicative.ofAdd (-(n : ℤ)) : Multiplicative ℤ) : WithZero (Multiplicative ℤ))) :
    k ∈ levelOne (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K := by
  set e : WithZero (Multiplicative ℤ) := ((Multiplicative.ofAdd (-(n : ℤ)) : Multiplicative ℤ) : WithZero (Multiplicative ℤ))
    with he
  set A : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K) :=
    ((glFin (𝓞 K) K k : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    with hAdef
  set B : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K) :=
    (((glFin (𝓞 K) K k)⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    with hBdef
  obtain ⟨hint, hint'⟩ := (mem_finiteIntegralGL2_iff).mp hki

  have hA : ∀ v ∈ S, ∀ i j : Fin 2, Valued.v ((A - 1) i j v) ≤ e := by
    intro v hv i j
    have h := hcong v hv i j
    have hij : (A - 1) i j v = (((k : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j -
        (1 : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j)).2 v := by
      rw [Matrix.sub_apply, hAdef, glFin_apply, Matrix.one_apply, Matrix.one_apply]
      split_ifs <;> rfl
    rw [hij]; exact h
  have hBA : B * A = 1 := by
    rw [hBdef, hAdef, ← Units.val_mul, inv_mul_cancel, Units.val_one]
  have hB : ∀ v ∈ S, ∀ i j : Fin 2, Valued.v ((B - 1) i j v) ≤ e := by
    intro v hv i j
    have hB1 : B - 1 = -(B * (A - 1)) := by rw [mul_sub, mul_one, hBA, neg_sub]
    rw [hB1, Matrix.neg_apply, coe_neg_apply, Valuation.map_neg, Matrix.mul_apply, Fin.sum_univ_two,
      coe_add_apply, coe_mul_apply, coe_mul_apply]
    refine (Valuation.map_add _ _ _).trans (max_le ?_ ?_) <;> rw [map_mul]
    · calc Valued.v (B i 0 v) * Valued.v ((A - 1) 0 j v) ≤ 1 * e :=
            mul_le_mul' (valued_apply_le_one (hint' i 0) v) (hA v hv 0 j)
        _ = e := one_mul e
    · calc Valued.v (B i 1 v) * Valued.v ((A - 1) 1 j v) ≤ 1 * e :=
            mul_le_mul' (valued_apply_le_one (hint' i 1) v) (hA v hv 1 j)
        _ = e := one_mul e

  have hoff : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → idealBound (𝓞 K) N v = 1 :=
    fun v hv => idealBound_eq_one_of_not_dvd hN fun h => hv (hS v h)

  have key : ∀ M : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K),
      (∀ i j, M i j ∈ integralFiniteAdeles (𝓞 K) K) → (∀ v ∈ S, ∀ i j : Fin 2, Valued.v ((M - 1) i j v) ≤ e) →
      IsLevelOneMatrix (𝓞 K) K N M := by
    intro M hM hMc
    refine ⟨⟨hM, fun v => ?_⟩, fun v => ?_⟩
    · by_cases hv : v ∈ S
      · have h := hMc v hv 1 0
        rw [Matrix.sub_apply, Matrix.one_apply_ne (by decide), sub_zero] at h
        exact h.trans (hn v hv)
      · rw [hoff v hv]; exact valued_apply_le_one (hM 1 0) v
    · by_cases hv : v ∈ S
      · have h := hMc v hv 1 1
        rw [Matrix.sub_apply, Matrix.one_apply_eq] at h
        exact h.trans (hn v hv)
      · rw [hoff v hv]
        exact valued_apply_le_one (sub_mem_integralFiniteAdeles (hM 1 1) one_mem_integralFiniteAdeles) v
  exact Subgroup.mem_inf.mpr
    ⟨mem_levelOne_iff.mpr (mem_finiteLevelOne_iff.mpr ⟨key A hint hA, key B hint' hB⟩), hkf⟩

theorem ofAdd_neg_le_idealBound {N : Ideal (𝓞 K)} (hN : N ≠ ⊥) (v : HeightOneSpectrum (𝓞 K)) (n : ℕ)
    (h : (Associates.mk v.asIdeal).count (Associates.mk N).factors ≤ n) :
    ((Multiplicative.ofAdd (-(n : ℤ)) : Multiplicative ℤ) : WithZero (Multiplicative ℤ)) ≤ idealBound (𝓞 K) N v := by
  rw [idealBound_of_ne_bot hN]
  show WithZero.exp (-(n : ℤ)) ≤ WithZero.exp _
  rw [WithZero.exp_le_exp]
  omega

section Local

variable {L Γ₀ : Type*} [Field L] [LinearOrderedCommGroupWithZero Γ₀] (val : Valuation L Γ₀)

end Local

variable (K : Type) [Field K] [NumberField K]

end RS37S

theorem solution
    (K : Type) [Field K] [NumberField K] (N : Ideal (𝓞 K)) (hN : N ≠ ⊥) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ v : HeightOneSpectrum (𝓞 K), v.asIdeal ∣ N → v ∈ S)
    (x₀ : AdelicGL2 (𝓞 K) K → ℂ)
    (hx₀lev : ∀ g : AdelicGL2 (𝓞 K) K, ∀ k ∈ levelOne (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K, x₀ (g * k) = x₀ g)
    (nb : ℕ) (hnb : ∀ v ∈ S, (Associates.mk v.asIdeal).count (Associates.mk N).factors ≤ nb) :
    ∀ (g k : AdelicGL2 (𝓞 K) K), k ∈ finiteAdelicGL2Subgroup K →
      glFin (𝓞 K) K k ∈ finiteIntegralGL2 (𝓞 K) K →
      (∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → finComponent (𝓞 K) K v (glFin (𝓞 K) K k) = 1) →
      (∀ v ∈ S, ∀ i j : Fin 2,
        Valued.v ((((k : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j -
            (1 : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j)).2 v) ≤
          ((Multiplicative.ofAdd (-(nb : ℤ)) : Multiplicative ℤ) : WithZero (Multiplicative ℤ))) →
      x₀ (g * k) = x₀ g := by
  intro g k hka hki _hks hkc
  exact hx₀lev g k (RS37S.mem_levelOne_inf_of_cong K N hN S nb hS
    (fun v hv => RS37S.ofAdd_neg_le_idealBound K hN v nb (hnb v hv)) k hka hki hkc)
