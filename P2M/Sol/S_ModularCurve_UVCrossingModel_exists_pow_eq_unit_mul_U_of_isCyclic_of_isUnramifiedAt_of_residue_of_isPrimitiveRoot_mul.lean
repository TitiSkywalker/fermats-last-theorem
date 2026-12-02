import Mathlib
import Theorems.Thm_ModularCurve_UVCrossingModel_exists_eq_unit_mul_U_pow_mul_pow_of_forall_height_eq_one_of_isPrimitiveRoot_mul
import Definitions.Def_ModularCurve_UVCrossingModel
import Theorems.Thm_ModularCurve_UVCrossingModel_isNoetherianRing
import Theorems.Thm_ModularCurve_UVCrossingModel_const_mem_nonZeroDivisors
import Theorems.Thm_ModularCurve_UVCrossingModel_U_mem_nonZeroDivisors
import Theorems.Thm_ModularCurve_UVCrossingModel_isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete
import Theorems.Thm_ModularCurve_UVCrossingModel_isAdicComplete_maximalIdeal
import Theorems.Thm_ModularCurve_UVCrossingModel_isRegularLocalRing
import Theorems.Thm_ModularCurve_UVCrossingModel_ringKrullDim_eq_two
import Theorems.Thm_ModularCurve_UVCrossingModel_ringKrullDim_le_two
import Theorems.Thm_Localization_AtPrime_isDiscreteValuationRing_of_height_eq_one
import Theorems.Thm_Ideal_finite_setOf_height_eq_one_and_mem
import Theorems.Thm_IsIntegrallyClosed_mem_range_algebraMap_of_forall_height_eq_one
import Theorems.Thm_IsRegularLocalRing_isPrincipal_of_isPrime_of_height_eq_one_of_ringKrullDim_le_two
import P2M.Util
namespace P2MW.S_ModularCurve_UVCrossingModel_exists_pow_eq_unit_mul_U_of_isCyclic_of_isUnramifiedAt_of_residue_of_isPrimitiveRoot_mul

set_option autoImplicit false

open ModularCurve ModularCurve.UVCrossingModel
namespace KummerNorm44

section Residue

variable {W : Type*} [CommRing W] [IsLocalRing W]

noncomputable def resHom (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W) :
    UVCrossingModel W c →+* IsLocalRing.ResidueField W :=
  Ideal.Quotient.lift (uvCrossingIdeal W c)
    ((IsLocalRing.residue W).comp (MvPowerSeries.constantCoeff (σ := Fin 2) (R := W)))
    (by
      intro f hf
      change f ∈ Ideal.span _ at hf
      rw [Ideal.mem_span_singleton] at hf
      obtain ⟨g, rfl⟩ := hf
      show (IsLocalRing.residue W) (MvPowerSeries.constantCoeff _) = 0
      rw [IsLocalRing.residue_eq_zero_iff, map_mul, map_sub, map_mul,
        MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_C, zero_mul, zero_sub]
      exact Ideal.mul_mem_right _ _ (neg_mem hc))

theorem resHom_mk (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W) (f : MvPowerSeries (Fin 2) W) :
    resHom c hc (UVCrossingModel.mk c f) = IsLocalRing.residue W (MvPowerSeries.constantCoeff f) :=
  rfl

theorem resHom_const (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W) (w : W) :
    resHom c hc (const c w) = IsLocalRing.residue W w := by
  change resHom c hc (UVCrossingModel.mk c (MvPowerSeries.C w)) = _
  rw [resHom_mk, MvPowerSeries.constantCoeff_C]

theorem resHom_surjective (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W) :
    Function.Surjective (resHom c hc) := by
  intro x
  obtain ⟨w, rfl⟩ := IsLocalRing.residue_surjective x
  exact ⟨const c w, resHom_const c hc w⟩

theorem ker_resHom (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W) [IsLocalRing (UVCrossingModel W c)] :
    RingHom.ker (resHom c hc) = IsLocalRing.maximalIdeal (UVCrossingModel W c) :=
  IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective _ (resHom_surjective c hc))

theorem mem_maximalIdeal_iff_resHom (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W)
    [IsLocalRing (UVCrossingModel W c)] (a : UVCrossingModel W c) :
    a ∈ IsLocalRing.maximalIdeal (UVCrossingModel W c) ↔ resHom c hc a = 0 := by
  rw [← ker_resHom c hc, RingHom.mem_ker]

theorem isUnit_iff_resHom (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W)
    [IsLocalRing (UVCrossingModel W c)] (a : UVCrossingModel W c) :
    IsUnit a ↔ resHom c hc a ≠ 0 := by
  rw [Ne, ← mem_maximalIdeal_iff_resHom c hc, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff,
    not_not]

theorem isUnit_mk_iff (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W)
    [IsLocalRing (UVCrossingModel W c)] (f : MvPowerSeries (Fin 2) W) :
    IsUnit (UVCrossingModel.mk c f) ↔ IsUnit (MvPowerSeries.constantCoeff f) := by
  rw [isUnit_iff_resHom c hc, resHom_mk, Ne, IsLocalRing.residue_eq_zero_iff,
    IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not]

theorem isUnit_const_iff (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W)
    [IsLocalRing (UVCrossingModel W c)] (w : W) :
    IsUnit (const c w) ↔ IsUnit w := by
  change IsUnit (UVCrossingModel.mk c (MvPowerSeries.C w)) ↔ _
  rw [isUnit_mk_iff c hc, MvPowerSeries.constantCoeff_C]

theorem exists_const_mul_sub_one_mem (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W)
    [IsLocalRing (UVCrossingModel W c)] (u : (UVCrossingModel W c)ˣ) :
    ∃ u₀ : Wˣ, (u : UVCrossingModel W c) * const c (↑u₀⁻¹ : W) - 1 ∈
      IsLocalRing.maximalIdeal (UVCrossingModel W c) := by
  obtain ⟨f, hf⟩ := UVCrossingModel.mk_surjective c (u : UVCrossingModel W c)
  have hu : IsUnit (MvPowerSeries.constantCoeff f) := by
    rw [← isUnit_mk_iff c hc, hf]; exact u.isUnit
  refine ⟨hu.unit, ?_⟩
  rw [mem_maximalIdeal_iff_resHom c hc, map_sub, map_one, map_mul, ← hf, resHom_mk, resHom_const,
    ← map_mul, IsUnit.mul_val_inv, map_one, sub_self]

end Residue

section Hensel

theorem exists_isUnit_pow_eq {S : Type*} [CommRing S] [IsLocalRing S]
    [HenselianRing S (IsLocalRing.maximalIdeal S)]
    (n : ℕ) (hn : IsUnit (n : S)) (a : S) (ha : a - 1 ∈ IsLocalRing.maximalIdeal S) :
    ∃ w : S, IsUnit w ∧ w ^ n = a := by
  have hn0 : n ≠ 0 := by rintro rfl; simp at hn
  obtain ⟨w, hw, hw1⟩ := HenselianRing.is_henselian (I := IsLocalRing.maximalIdeal S)
    (Polynomial.X ^ n - Polynomial.C a) (Polynomial.monic_X_pow_sub_C a hn0) 1
    (by
      simp only [Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, one_pow,
        Polynomial.eval_C]
      rw [← Ideal.neg_mem_iff, neg_sub]; exact ha)
    (by
      simp only [Polynomial.derivative_sub, Polynomial.derivative_X_pow, Polynomial.derivative_C,
        sub_zero, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
        one_pow, mul_one]
      exact hn.map _)
  refine ⟨w, ?_, ?_⟩
  · by_contra h
    have hw' : w ∈ IsLocalRing.maximalIdeal S := (IsLocalRing.mem_maximalIdeal _).mpr h
    have h1 : (1 : S) ∈ IsLocalRing.maximalIdeal S := by
      have := Ideal.sub_mem _ hw' hw1; simp at this
    exact (IsLocalRing.maximalIdeal.isMaximal S).ne_top
      (Ideal.eq_top_of_isUnit_mem _ h1 isUnit_one)
  · have := hw
    simp only [Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X,
      Polynomial.eval_C, sub_eq_zero] at this
    exact this

end Hensel

section ModelMap

variable {W : Type*} [CommRing W]

theorem rescale_C' (c : Fin 2 → W) (w : W) :
    MvPowerSeries.rescale c (MvPowerSeries.C w : MvPowerSeries (Fin 2) W) = MvPowerSeries.C w := by
  classical
  ext e
  rw [MvPowerSeries.coeff_rescale, MvPowerSeries.coeff_C]
  split_ifs with h
  · subst h; simp
  · simp

theorem rescale_X' (c : Fin 2 → W) (i : Fin 2) :
    MvPowerSeries.rescale c (MvPowerSeries.X i : MvPowerSeries (Fin 2) W) =
      MvPowerSeries.C (c i) * MvPowerSeries.X i := by
  classical
  ext e
  rw [MvPowerSeries.coeff_rescale, MvPowerSeries.coeff_C_mul, MvPowerSeries.coeff_X]
  split_ifs with h
  · subst h; simp
  · simp

variable (n : ℕ) (hn : n ≠ 0) (c : Fin 2 → W) (hc : c 0 * c 1 = 1) (π : W) (m : ℕ)

end ModelMap

end KummerNorm44

namespace KummerNorm44

section Generation

variable {W : Type*} [CommRing W]

variable (n : ℕ) (hn : n ≠ 0) (c : Fin 2 → W) (hc : c 0 * c 1 = 1) (π : W) (m : ℕ)

end Generation

end KummerNorm44

namespace KummerNorm44

section Injective

variable {W : Type*} [CommRing W]

theorem const_mul (c a b : W) : const c a * const c b = const c (a * b) := by
  exact (map_mul (constHom c) a b).symm

end Injective

end KummerNorm44

namespace KummerNorm44

section Irreducible

variable {W : Type*} [CommRing W]

variable [IsLocalRing W]

end Irreducible

end KummerNorm44

namespace KummerClass44

open KummerNorm44

section Twist

variable {W : Type*} [CommRing W]

theorem rescale_crossing (z : Fin 2 → W) (hz : z 0 * z 1 = 1) (c : W) :
    MvPowerSeries.rescale z ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 -
      MvPowerSeries.C c) = MvPowerSeries.X 0 * MvPowerSeries.X 1 - MvPowerSeries.C c := by
  rw [map_sub, map_mul, rescale_X', rescale_X', rescale_C']
  have h1 : MvPowerSeries.C (z 0) * MvPowerSeries.C (z 1) = (1 : MvPowerSeries (Fin 2) W) := by
    rw [← map_mul, hz, map_one]
  linear_combination (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 * h1

private noncomputable def _root_.KummerClass44.twist (z : Fin 2 → W) (hz : z 0 * z 1 = 1) (c : W) :
    UVCrossingModel W c →+* UVCrossingModel W c :=
  Ideal.quotientMap (uvCrossingIdeal W c) (MvPowerSeries.rescale z) (by
    change Ideal.span _ ≤ _
    rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, rescale_crossing z hz c]
    exact Ideal.subset_span rfl)

p2m_export "KummerClass44" "twist"
variable (z : Fin 2 → W) (hz : z 0 * z 1 = 1) (c : W)

theorem twist_mk (f : MvPowerSeries (Fin 2) W) :
    twist z hz c (UVCrossingModel.mk c f) = UVCrossingModel.mk c (MvPowerSeries.rescale z f) := rfl

theorem twist_one (h : (1 : Fin 2 → W) 0 * (1 : Fin 2 → W) 1 = 1) (r : UVCrossingModel W c) :
    twist 1 h c r = r := by
  obtain ⟨f, rfl⟩ := UVCrossingModel.mk_surjective c r
  rw [twist_mk, MvPowerSeries.rescale_one]; rfl

end Twist

end KummerClass44

namespace KummerClass44

open KummerNorm44

section Invariants

variable {W : Type*} [CommRing W] [IsDomain W]

end Invariants

end KummerClass44

namespace KummerClass44

open KummerNorm44

section PrincipalUnits

variable {W : Type*} [CommRing W] [IsLocalRing W]

variable (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W) [IsLocalRing (UVCrossingModel W c)]

def PU (x : UVCrossingModel W c) : Prop := resHom c hc x = 1

omit [IsLocalRing (UVCrossingModel W c)] in
theorem PU.mul {x y : UVCrossingModel W c} (hx : PU c hc x) (hy : PU c hc y) : PU c hc (x * y) := by
  unfold PU at *; rw [map_mul, hx, hy, one_mul]

variable [HenselianRing (UVCrossingModel W c) (IsLocalRing.maximalIdeal (UVCrossingModel W c))]
variable (n : ℕ) (hnW : IsUnit (n : W))

end PrincipalUnits

end KummerClass44

namespace KummerClass44

open KummerNorm44

section Cochain

variable {W : Type*} [CommRing W]
variable (c : W) (z : Fin 2 → W)

end Cochain

end KummerClass44

namespace KummerClass44

open KummerNorm44

section SigmaK

variable {W : Type*} [CommRing W] [IsDomain W] [IsLocalRing W]

variable (c : W) (z : Fin 2 → W) (hz : z 0 * z 1 = 1)
variable [IsDomain (UVCrossingModel W c)]

end SigmaK

end KummerClass44

namespace KummerClass44

open KummerNorm44

section Descent

variable {W : Type*} [CommRing W] [IsDomain W] [IsLocalRing W]

end Descent

end KummerClass44

namespace KummerClass44

section K1

variable {W : Type*} [CommRing W]

theorem dd_sub (d : ℕ) :
    (Finsupp.single (0 : Fin 2) (d + 1) + Finsupp.single 1 (d + 1) : Fin 2 →₀ ℕ) -
      (Finsupp.single 0 1 + Finsupp.single 1 1) = Finsupp.single 0 d + Finsupp.single 1 d := by
  ext k
  rw [Finsupp.tsub_apply]
  fin_cases k <;> simp

theorem dd_le (d : ℕ) :
    (Finsupp.single (0 : Fin 2) 1 + Finsupp.single 1 1 : Fin 2 →₀ ℕ) ≤
      Finsupp.single 0 (d + 1) + Finsupp.single 1 (d + 1) := by
  rw [Finsupp.le_def]; intro k; fin_cases k <;> simp

theorem not_dd_le_zero :
    ¬ ((Finsupp.single (0 : Fin 2) 1 + Finsupp.single 1 1 : Fin 2 →₀ ℕ) ≤ 0) := by
  rw [Finsupp.le_def]; intro h; have := h 0; simp at this

theorem eq_zero_of_const_eq_zero [IsNoetherianRing W] [IsLocalRing W] (c : W)
    (hc : c ∈ IsLocalRing.maximalIdeal W) (w : W) (h' : const c w = 0) : w = 0 := by
  classical
  change UVCrossingModel.mk c (MvPowerSeries.C w) = 0 at h'
  have h : MvPowerSeries.C w ∈ uvCrossingIdeal W c := Ideal.Quotient.eq_zero_iff_mem.mp h'
  change _ ∈ Ideal.span _ at h
  rw [Ideal.mem_span_singleton] at h
  obtain ⟨Q, hQ⟩ := h

  let e : ℕ → (Fin 2 →₀ ℕ) := fun d => Finsupp.single 0 d + Finsupp.single 1 d
  have hX : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 =
      MvPowerSeries.monomial (Finsupp.single 0 1 + Finsupp.single 1 1) 1 := by
    rw [MvPowerSeries.X_def, MvPowerSeries.X_def, MvPowerSeries.monomial_mul_monomial, mul_one]
  have h0 : w = -(c * MvPowerSeries.coeff (e 0) Q) := by
    have := congrArg (MvPowerSeries.coeff (e 0)) hQ
    rw [sub_mul, map_sub, MvPowerSeries.coeff_C_mul, hX, MvPowerSeries.coeff_monomial_mul] at this
    simp only [e, Finsupp.single_zero, add_zero] at this
    rw [if_neg not_dd_le_zero, MvPowerSeries.coeff_C, if_pos rfl, zero_sub] at this
    simpa [e] using this
  have hstep : ∀ d, MvPowerSeries.coeff (e d) Q = c * MvPowerSeries.coeff (e (d + 1)) Q := by
    intro d
    have := congrArg (MvPowerSeries.coeff (e (d + 1))) hQ
    rw [sub_mul, map_sub, MvPowerSeries.coeff_C_mul, hX, MvPowerSeries.coeff_monomial_mul,
      if_pos (dd_le d), one_mul, dd_sub, MvPowerSeries.coeff_C, if_neg] at this
    · exact (sub_eq_zero.mp this.symm)
    · intro h; have := congrArg (fun f => f 0) h; simp [e] at this
  have hpow : ∀ d, MvPowerSeries.coeff (e 0) Q ∈ (Ideal.span {c}) ^ d := by
    intro d
    suffices ∀ d k, MvPowerSeries.coeff (e k) Q ∈ (Ideal.span {c}) ^ d • (⊤ : Ideal W) →
        MvPowerSeries.coeff (e 0) Q ∈ (Ideal.span {c}) ^ (d + k) by
      have := this 0 d (by simp)
      simpa using this
    intro d k
    induction k generalizing d with
    | zero => intro h; simpa using h
    | succ k ih =>
      intro h
      have h' : MvPowerSeries.coeff (e k) Q ∈ (Ideal.span {c}) ^ (d + 1) • (⊤ : Ideal W) := by
        rw [hstep k, smul_eq_mul, Ideal.mul_top, pow_succ']
        rw [smul_eq_mul, Ideal.mul_top] at h
        exact Ideal.mul_mem_mul (Ideal.mem_span_singleton_self c) h
      have := ih (d + 1) h'
      rwa [show d + 1 + k = d + (k + 1) by omega] at this
  have hq0 : MvPowerSeries.coeff (e 0) Q = 0 := by
    have hmem : MvPowerSeries.coeff (e 0) Q ∈ ⨅ d : ℕ, (Ideal.span {c}) ^ d := Ideal.mem_iInf.mpr hpow
    rwa [Ideal.iInf_pow_eq_bot_of_isLocalRing _ ?_, Ideal.mem_bot] at hmem
    rw [Ne, Ideal.span_singleton_eq_top]
    exact (IsLocalRing.mem_maximalIdeal _).mp hc
  rw [h0, hq0, mul_zero, neg_zero]

theorem const_injective [IsNoetherianRing W] [IsLocalRing W] (c : W)
    (hc : c ∈ IsLocalRing.maximalIdeal W) : Function.Injective (const c : W → UVCrossingModel W c) := by
  intro w₁ w₂ h
  rw [← sub_eq_zero]
  apply eq_zero_of_const_eq_zero c hc
  rw [← constHom_apply, map_sub, constHom_apply, constHom_apply, sub_eq_zero]
  exact h

theorem exists_kummer_generator
    [IsDomain W] [IsDiscreteValuationRing W]
    (π : W) (hπ : Irreducible π) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (hnW : IsUnit (n : W))
    (hμ : ∃ ζ : W, IsPrimitiveRoot ζ n)
    (K₀ : Type*) [Field K₀] [Algebra (UVCrossingModel W (π ^ (m * n))) K₀]
    [IsFractionRing (UVCrossingModel W (π ^ (m * n))) K₀]
    (F : Type*) [Field F] [Algebra K₀ F]
    [FiniteDimensional K₀ F] [IsGalois K₀ F] (hcyc : IsCyclic (F ≃ₐ[K₀] F))
    (hdeg : Module.finrank K₀ F = n)
    [IsDomain (UVCrossingModel W (π ^ (m * n)))] :
    ∃ (α : F) (f : K₀), f ≠ 0 ∧ α ^ n = algebraMap K₀ F f ∧ IntermediateField.adjoin K₀ {α} = ⊤ := by
  haveI := hcyc
  obtain ⟨ζ, hζ⟩ := hμ
  have hπmn : π ^ (m * n) ∈ IsLocalRing.maximalIdeal W :=
    Ideal.pow_mem_of_mem _ ((IsLocalRing.mem_maximalIdeal _).mpr hπ.not_isUnit) _
      (Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero hm.ne' hn.ne'))
  have hinj : Function.Injective
      ((algebraMap (UVCrossingModel W (π ^ (m * n))) K₀).comp (constHom (π ^ (m * n)))) :=
    (IsFractionRing.injective (UVCrossingModel W (π ^ (m * n))) K₀).comp
      (const_injective (π ^ (m * n)) hπmn)
  have hζK : IsPrimitiveRoot
      ((algebraMap (UVCrossingModel W (π ^ (m * n))) K₀) (const (π ^ (m * n)) ζ)) n :=
    hζ.map_of_injective hinj
  have hK : (primitiveRoots (Module.finrank K₀ F) K₀).Nonempty := by
    rw [hdeg]; exact ⟨_, (mem_primitiveRoots hn).mpr hζK⟩
  obtain ⟨α, ⟨f, hf⟩, hα⟩ := exists_root_adjoin_eq_top_of_isCyclic K₀ F hK
  rw [hdeg] at hf
  by_cases hf0 : f = 0
  · refine ⟨1, 1, one_ne_zero, by rw [one_pow, map_one], ?_⟩
    have hα0 : α = 0 := by
      have : α ^ n = 0 := by rw [← hf, hf0, map_zero]
      exact pow_eq_zero_iff (hn.ne') |>.mp this
    rw [hα0] at hα
    rw [eq_top_iff, ← hα]
    exact IntermediateField.adjoin_le_iff.mpr (by simp)
  · exact ⟨α, f, hf0, hf.symm, hα⟩

end K1

end KummerClass44

namespace KummerClass44

section K2

variable {A : Type*} [CommRing A] [IsDomain A] [IsNoetherianRing A] [IsIntegrallyClosed A]

theorem exists_mul_eq_mul_pow_of_irreducible (q : Ideal A) [q.IsPrime]
    [IsDiscreteValuationRing (Localization.AtPrime q)]
    (π₀ : A) (hirr : Irreducible (algebraMap A (Localization.AtPrime q) π₀))
    (r : A) (hr : r ≠ 0) :
    ∃ (a : ℕ) (r' s' : A), r' ∉ q ∧ s' ∉ q ∧ r * s' = r' * π₀ ^ a := by
  have hinj : Function.Injective (algebraMap A (Localization.AtPrime q)) :=
    IsLocalization.injective _ q.primeCompl_le_nonZeroDivisors
  have hr' : algebraMap A (Localization.AtPrime q) r ≠ 0 := (map_ne_zero_iff _ hinj).mpr hr
  obtain ⟨a, u, hu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hr' hirr
  obtain ⟨⟨r', s'⟩, hrs⟩ := IsLocalization.mk'_surjective q.primeCompl (u : Localization.AtPrime q)
  dsimp only at hrs
  have hr'q : r' ∉ q := by
    have : IsUnit (IsLocalization.mk' (Localization.AtPrime q) r' s') := by rw [hrs]; exact u.isUnit
    exact (IsLocalization.AtPrime.isUnit_mk'_iff (Localization.AtPrime q) q r' s').mp this
  refine ⟨a, r', s', hr'q, s'.2, hinj ?_⟩
  rw [map_mul, map_mul, map_pow, hu, ← hrs]
  rw [← IsLocalization.mk'_spec (Localization.AtPrime q) r' s']
  ring

theorem exists_pow_mul_of_isUnramifiedAt_of_height_eq_one
    (K : Type*) [Field K] [Algebra A K] [IsFractionRing A K]
    (L : Type*) [Field L] [Algebra K L] [Algebra A L] [IsScalarTower A K L]
    [FiniteDimensional K L] [Algebra.IsSeparable K L]
    (hunr : ∀ (Q : Ideal ↥(integralClosure A L)) [Q.IsPrime],
      (Q.comap (algebraMap A ↥(integralClosure A L))).height = 1 → Algebra.IsUnramifiedAt A Q)
    (n : ℕ) (α : L) (f : K) (hf : f ≠ 0) (hα : α ^ n = algebraMap K L f)
    (q : Ideal A) [q.IsPrime] (hq : q.height = 1) :
    ∃ (g : K) (r s : A), r ∉ q ∧ s ∉ q ∧ f * algebraMap A K s = g ^ n * algebraMap A K r := by
  classical

  haveI : Module.Finite A ↥(integralClosure A L) := IsIntegralClosure.finite A K L _
  haveI : IsFractionRing ↥(integralClosure A L) L :=
    IsIntegralClosure.isFractionRing_of_finite_extension A K L _
  haveI : Algebra.IsIntegral A ↥(integralClosure A L) := Algebra.IsIntegral.of_finite A _
  have hAB : Function.Injective (algebraMap A ↥(integralClosure A L)) := by
    intro x y h
    have := congrArg (fun b : ↥(integralClosure A L) => (b : L)) h
    have h2 : algebraMap A L x = algebraMap A L y := this
    rw [IsScalarTower.algebraMap_apply A K L, IsScalarTower.algebraMap_apply A K L] at h2
    exact IsFractionRing.injective A K ((algebraMap K L).injective h2)

  haveI hdvr : IsDiscreteValuationRing (Localization.AtPrime q) :=
    Localization.AtPrime.isDiscreteValuationRing_of_height_eq_one q hq
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible (Localization.AtPrime q)
  obtain ⟨⟨π₀, sπ⟩, hπ₀⟩ := IsLocalization.mk'_surjective q.primeCompl ϖ
  dsimp only at hπ₀
  have hϖ' : Irreducible (algebraMap A (Localization.AtPrime q) π₀) := by
    have hassoc : Associated ϖ (algebraMap A (Localization.AtPrime q) π₀) := by
      refine ⟨((IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime q) q (sπ : A)).mpr sπ.2).unit, ?_⟩
      rw [IsUnit.unit_spec, ← hπ₀, IsLocalization.mk'_spec]
    exact hassoc.irreducible hϖ
  have hπ₀q : π₀ ∈ q := by
    by_contra h
    have : IsUnit (algebraMap A (Localization.AtPrime q) π₀) :=
      (IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime q) q π₀).mpr h
    exact hϖ'.not_isUnit this
  have hπ₀0 : π₀ ≠ 0 := by
    rintro rfl; rw [map_zero] at hϖ'; exact hϖ'.ne_zero rfl
  have hmaxq : IsLocalRing.maximalIdeal (Localization.AtPrime q) =
      Ideal.span {algebraMap A (Localization.AtPrime q) π₀} := hϖ'.maximalIdeal_eq

  obtain ⟨Q, hQp, hQ⟩ := Ideal.exists_ideal_over_prime_of_isIntegral_of_isDomain
    (S := ↥(integralClosure A L)) q (by rw [(RingHom.injective_iff_ker_eq_bot _).mp hAB]; exact bot_le)
  haveI := hQp
  haveI : Q.LiesOver q := ⟨hQ.symm⟩
  have hU : Algebra.IsUnramifiedAt A Q := hunr Q (by rw [hQ]; exact hq)
  letI := Localization.AtPrime.algebraOfLiesOver q Q
  obtain ⟨-, hmap⟩ := (Algebra.isUnramifiedAt_iff_map_eq A q Q).mp hU

  set BQ := Localization.AtPrime Q with hBQ
  have hmaxB : IsLocalRing.maximalIdeal BQ = Ideal.span {algebraMap A BQ π₀} := by
    rw [← hmap, IsScalarTower.algebraMap_eq A (Localization.AtPrime q) BQ, ← Ideal.map_map,
      Localization.AtPrime.map_eq_maximalIdeal, hmaxq, Ideal.map_span, Set.image_singleton,
      RingHom.comp_apply, ← IsScalarTower.algebraMap_apply]
  have hABQ : Function.Injective (algebraMap A BQ) := by
    rw [IsScalarTower.algebraMap_eq A ↥(integralClosure A L) BQ]
    exact (IsLocalization.injective BQ Q.primeCompl_le_nonZeroDivisors).comp hAB
  have hϖB0 : algebraMap A BQ π₀ ≠ 0 := (map_ne_zero_iff _ hABQ).mpr hπ₀0
  have hirrB : Irreducible (algebraMap A BQ π₀) :=
    IsDiscreteValuationRing.irreducible_of_span_eq_maximalIdeal _ hϖB0 hmaxB
  haveI : IsNoetherianRing ↥(integralClosure A L) := IsIntegralClosure.isNoetherianRing A K L _
  haveI : IsNoetherianRing BQ := IsLocalization.isNoetherianRing Q.primeCompl _ inferInstance
  haveI : IsPrincipalIdealRing BQ :=
    ((tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain BQ).out 4 0).mp
      (⟨⟨algebraMap A BQ π₀, hmaxB⟩⟩ : (IsLocalRing.maximalIdeal BQ).IsPrincipal)
  haveI : IsDiscreteValuationRing BQ :=
    { not_a_field' := by
        rw [hmaxB, Ne, Ideal.span_singleton_eq_bot]; exact hϖB0 }

  obtain ⟨b₁, b₂, hb₂, rfl⟩ := IsFractionRing.div_surjective (A := ↥(integralClosure A L)) α
  obtain ⟨r₁, r₂, hr₂, rfl⟩ := IsFractionRing.div_surjective (A := A) f
  have hr₂0 : r₂ ≠ 0 := nonZeroDivisors.ne_zero hr₂
  have hb₂0 : b₂ ≠ 0 := nonZeroDivisors.ne_zero hb₂
  have hr₁0 : r₁ ≠ 0 := by
    rintro rfl; apply hf; rw [map_zero, zero_div]
  rcases Nat.eq_zero_or_pos n with hn0 | hnpos
  ·
    subst hn0
    refine ⟨1, 1, 1, ?_, ?_, ?_⟩
    · exact fun h => (Ideal.IsPrime.ne_top inferInstance) ((Ideal.eq_top_iff_one q).mpr h)
    · exact fun h => (Ideal.IsPrime.ne_top inferInstance) ((Ideal.eq_top_iff_one q).mpr h)
    · rw [pow_zero] at hα ⊢
      have : algebraMap K L (algebraMap A K r₁ / algebraMap A K r₂) = 1 := hα.symm
      rw [map_eq_one_iff _ (algebraMap K L).injective] at this
      rw [this]
  have hb₁0 : b₁ ≠ 0 := by
    rintro rfl
    apply hf
    rw [map_zero, zero_div, zero_pow hnpos.ne'] at hα
    exact (map_eq_zero_iff _ (algebraMap K L).injective).mp hα.symm

  have hAL : ∀ r : A, algebraMap K L (algebraMap A K r) =
      algebraMap ↥(integralClosure A L) L (algebraMap A ↥(integralClosure A L) r) := by
    intro r; rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply]
  have hb₂L : algebraMap ↥(integralClosure A L) L b₂ ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective ↥(integralClosure A L) L)).mpr hb₂0
  have hr₂L : algebraMap K L (algebraMap A K r₂) ≠ 0 := by
    rw [map_ne_zero_iff _ (algebraMap K L).injective, map_ne_zero_iff _ (IsFractionRing.injective A K)]
    exact hr₂0
  have hB : b₁ ^ n * algebraMap A ↥(integralClosure A L) r₂ = b₂ ^ n * algebraMap A _ r₁ := by
    apply IsFractionRing.injective ↥(integralClosure A L) L
    rw [map_mul, map_mul, map_pow, map_pow, ← hAL, ← hAL]
    rw [div_pow, map_div₀, div_eq_div_iff (pow_ne_zero _ hb₂L) hr₂L] at hα
    rw [hα, mul_comm]

  have hBBQ : Function.Injective (algebraMap ↥(integralClosure A L) BQ) :=
    IsLocalization.injective BQ Q.primeCompl_le_nonZeroDivisors
  have hc₁ : algebraMap ↥(integralClosure A L) BQ b₁ ≠ 0 := (map_ne_zero_iff _ hBBQ).mpr hb₁0
  have hc₂ : algebraMap ↥(integralClosure A L) BQ b₂ ≠ 0 := (map_ne_zero_iff _ hBBQ).mpr hb₂0
  obtain ⟨k₁, v₁, hv₁⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hc₁ hirrB
  obtain ⟨k₂, v₂, hv₂⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hc₂ hirrB
  obtain ⟨a₁, r₁', s₁', hr₁', hs₁', h₁⟩ := exists_mul_eq_mul_pow_of_irreducible q π₀ hϖ' r₁ hr₁0
  obtain ⟨a₂, r₂', s₂', hr₂', hs₂', h₂⟩ := exists_mul_eq_mul_pow_of_irreducible q π₀ hϖ' r₂ hr₂0

  have hunit : ∀ t : A, t ∉ q → IsUnit (algebraMap A BQ t) := by
    intro t ht
    rw [IsScalarTower.algebraMap_apply A ↥(integralClosure A L) BQ]
    apply (IsLocalization.AtPrime.isUnit_to_map_iff BQ Q _).mpr
    show algebraMap A ↥(integralClosure A L) t ∉ Q
    rw [← Ideal.mem_comap, hQ]; exact ht
  have hexp : n * k₁ + a₂ = n * k₂ + a₁ := by
    have hBQ' := congrArg (algebraMap ↥(integralClosure A L) BQ) hB
    rw [map_mul, map_mul, map_pow, map_pow, ← IsScalarTower.algebraMap_apply,
      ← IsScalarTower.algebraMap_apply, hv₁, hv₂] at hBQ'

    have h₁' := congrArg (algebraMap A BQ) h₁
    have h₂' := congrArg (algebraMap A BQ) h₂
    rw [map_mul, map_mul, map_pow] at h₁' h₂'
    have key : ((v₁ ^ n * (hunit r₂' hr₂').unit * (hunit s₁' hs₁').unit : BQˣ) : BQ) *
        algebraMap A BQ π₀ ^ (n * k₁ + a₂) =
        ((v₂ ^ n * (hunit r₁' hr₁').unit * (hunit s₂' hs₂').unit : BQˣ) : BQ) *
        algebraMap A BQ π₀ ^ (n * k₂ + a₁) := by
      push_cast
      simp only [IsUnit.unit_spec]
      have e1 : (↑v₁ * algebraMap A BQ π₀ ^ k₁) ^ n * algebraMap A BQ r₂ * (algebraMap A BQ s₁' *
          algebraMap A BQ s₂') = (↑v₂ * algebraMap A BQ π₀ ^ k₂) ^ n * algebraMap A BQ r₁ *
          (algebraMap A BQ s₁' * algebraMap A BQ s₂') := by rw [hBQ']
      calc (↑(v₁ ^ n) : BQ) * algebraMap A BQ r₂' * algebraMap A BQ s₁' *
            algebraMap A BQ π₀ ^ (n * k₁ + a₂)
          = (↑v₁ * algebraMap A BQ π₀ ^ k₁) ^ n * (algebraMap A BQ r₂ * algebraMap A BQ s₂') *
              algebraMap A BQ s₁' := by rw [h₂']; push_cast; ring
        _ = (↑v₂ * algebraMap A BQ π₀ ^ k₂) ^ n * (algebraMap A BQ r₁ * algebraMap A BQ s₁') *
              algebraMap A BQ s₂' := by linear_combination e1
        _ = (↑(v₂ ^ n) : BQ) * algebraMap A BQ r₁' * algebraMap A BQ s₂' *
            algebraMap A BQ π₀ ^ (n * k₂ + a₁) := by rw [h₁']; push_cast; ring
    exact IsDiscreteValuationRing.unit_mul_pow_congr_pow hirrB hirrB _ _ _ _ key

  have hP : algebraMap A K π₀ ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective A K)).mpr hπ₀0
  have hR₂ : algebraMap A K r₂ ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective A K)).mpr hr₂0
  refine ⟨algebraMap A K π₀ ^ k₁ / algebraMap A K π₀ ^ k₂, r₁' * s₂', s₁' * r₂', ?_, ?_, ?_⟩
  · exact fun h => (Ideal.IsPrime.mem_or_mem inferInstance h).elim hr₁' hs₂'
  · exact fun h => (Ideal.IsPrime.mem_or_mem inferInstance h).elim hs₁' hr₂'
  · have h₁K := congrArg (algebraMap A K) h₁
    have h₂K := congrArg (algebraMap A K) h₂
    rw [map_mul, map_mul, map_pow] at h₁K h₂K
    have hPe : algebraMap A K π₀ ^ a₁ * algebraMap A K π₀ ^ (k₂ * n) =
        algebraMap A K π₀ ^ (k₁ * n) * algebraMap A K π₀ ^ a₂ := by
      rw [← pow_add, ← pow_add]; congr 1; linarith
    rw [div_pow, map_mul, map_mul, ← pow_mul, ← pow_mul, div_mul_eq_mul_div, div_mul_eq_mul_div,
      div_eq_div_iff hR₂ (pow_ne_zero _ hP)]
    linear_combination (algebraMap A K r₂' * algebraMap A K π₀ ^ (k₂ * n)) * h₁K -
      (algebraMap A K π₀ ^ (k₁ * n) * algebraMap A K r₁') * h₂K +
      algebraMap A K r₁' * algebraMap A K r₂' * hPe

end K2

end KummerClass44

namespace KummerClass44

section K2prime

end K2prime

end KummerClass44

namespace KummerClass44

section K3b

variable {R : Type*} [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsIntegrallyClosed R]
variable {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]

def UnitAt (K : Type*) [Field K] [Algebra R K] (P : Ideal R) (x : K) : Prop :=
  ∃ r s : R, r ∉ P ∧ s ∉ P ∧ x * algebraMap R K s = algebraMap R K r

omit [IsDomain R] [IsNoetherianRing R] [IsIntegrallyClosed R] [IsFractionRing R K] in
theorem UnitAt.mul {P : Ideal R} [P.IsPrime] {x y : K} (hx : UnitAt K P x) (hy : UnitAt K P y) :
    UnitAt K P (x * y) := by
  obtain ⟨r, s, hr, hs, h⟩ := hx
  obtain ⟨r', s', hr', hs', h'⟩ := hy
  refine ⟨r * r', s * s', fun hh => (Ideal.IsPrime.mem_or_mem inferInstance hh).elim hr hr',
    fun hh => (Ideal.IsPrime.mem_or_mem inferInstance hh).elim hs hs', ?_⟩
  rw [map_mul, map_mul]
  linear_combination (y * algebraMap R K s') * h + algebraMap R K r * h'

end K3b

end KummerClass44

namespace KummerClass44

open KummerNorm44

section K4Field

theorem exists_eq_pow_of_pow_eq_one' {W F : Type*} [CommRing W] [IsDomain W] [Field F]
    (f : W →+* F) (hf : Function.Injective f) (ζ : W) (n : ℕ) (hn : 0 < n) (hζ : IsPrimitiveRoot ζ n)
    (d : ℕ) (hd : d ∣ n) (η : F) (hη : η ^ d = 1) : ∃ i : ℕ, η = f (ζ ^ (n / d * i)) := by
  have hd0 : 0 < d := Nat.pos_of_dvd_of_pos hd hn
  haveI : NeZero d := ⟨hd0.ne'⟩
  have hnd0 : n / d ≠ 0 := (Nat.div_pos (Nat.le_of_dvd hn hd) hd0).ne'
  have hξ : IsPrimitiveRoot (f ζ ^ (n / d)) d := by
    have := (hζ.map_of_injective hf).pow_of_dvd hnd0 (Nat.div_dvd_of_dvd hd)
    rwa [Nat.div_div_self hd hn.ne'] at this
  obtain ⟨i, -, hi⟩ := hξ.eq_pow_of_pow_eq_one hη
  exact ⟨i, by rw [← hi, map_pow, pow_mul]⟩

theorem eq_one_of_pow_div_mem_range {K F : Type*} [Field K] [Field F] [Algebra K F]
    [FiniteDimensional K F] (β : F) (hβ : IntermediateField.adjoin K {β} = ⊤)
    (n d : ℕ) (hn : 0 < n) (hdeg : Module.finrank K F = n) (hd : d ∣ n)
    (hmem : β ^ (n / d) ∈ (algebraMap K F).range) : d = 1 := by
  obtain ⟨c, hc⟩ := hmem
  have hd0 : 0 < d := Nat.pos_of_dvd_of_pos hd hn
  have hnd : 0 < n / d := Nat.div_pos (Nat.le_of_dvd hn hd) hd0
  have hint : IsIntegral K β := .of_finite K β
  have hdvd : minpoly K β ∣ Polynomial.X ^ (n / d) - Polynomial.C c := by
    apply minpoly.dvd
    rw [map_sub, map_pow, Polynomial.aeval_X, Polynomial.aeval_C, hc, sub_self]
  have hle : (minpoly K β).natDegree ≤ n / d := by
    have h := Polynomial.natDegree_le_of_dvd hdvd (Polynomial.X_pow_sub_C_ne_zero hnd c)
    rwa [Polynomial.natDegree_X_pow_sub_C] at h
  have hfr : Module.finrank K (IntermediateField.adjoin K {β}) = (minpoly K β).natDegree :=
    IntermediateField.adjoin.finrank hint
  rw [hβ, IntermediateField.finrank_top', hdeg] at hfr
  rw [← hfr] at hle
  by_contra hne
  have h1 : 1 < d := lt_of_le_of_ne hd0 (Ne.symm hne)
  exact absurd (Nat.div_lt_self hn h1) (not_lt.mpr hle)

theorem exists_pow_eq_mul_of_coprime {K F : Type*} [Field K] [Field F] [Algebra K F]
    (β : F) (hβ : IntermediateField.adjoin K {β} = ⊤) (n j : ℕ) (hn : 0 < n)
    (hcop : Nat.Coprime j n) (c x : K) (hc : c ≠ 0) (hx : x ≠ 0)
    (hβn : β ^ n = algebraMap K F c * algebraMap K F x ^ j) :
    ∃ (b : ℕ) (θ : F), θ ^ n = algebraMap K F (c ^ b * x) ∧
      IntermediateField.adjoin K {θ} = ⊤ := by
  have hcF : algebraMap K F c ≠ 0 := (map_ne_zero _).mpr hc
  have hxF : algebraMap K F x ≠ 0 := (map_ne_zero _).mpr hx
  have hβ0 : β ≠ 0 := by
    rintro rfl
    rw [zero_pow hn.ne'] at hβn
    exact (mul_ne_zero hcF (pow_ne_zero _ hxF)) hβn.symm
  have key : ∀ θ : F, β ∈ IntermediateField.adjoin K {θ} →
      IntermediateField.adjoin K {θ} = ⊤ := by
    intro θ hmem
    rw [eq_top_iff, ← hβ]
    exact IntermediateField.adjoin_simple_le_iff.mpr hmem
  rcases Nat.lt_or_ge 1 n with h1n | hn1
  · obtain ⟨b, -, hb⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop h1n
    obtain ⟨k, hk⟩ : ∃ k, j * b = n * k + 1 := ⟨j * b / n, by
      have := Nat.div_add_mod (j * b) n
      rw [hb] at this
      exact this.symm⟩
    refine ⟨b, β ^ b / algebraMap K F x ^ k, ?_, ?_⟩
    · rw [map_mul, map_pow, div_pow, ← pow_mul β b n, ← pow_mul (algebraMap K F x) k n,
        mul_comm b n, pow_mul β n b, hβn, mul_pow, ← pow_mul (algebraMap K F x) j b, hk,
        div_eq_iff (pow_ne_zero _ hxF)]
      ring
    · set θ := β ^ b / algebraMap K F x ^ k with hθdef
      apply key
      have hθ : β ^ b = θ * algebraMap K F x ^ k := by
        rw [hθdef, div_mul_cancel₀ _ (pow_ne_zero _ hxF)]
      have hmem : (θ * algebraMap K F x ^ k) ^ j / (algebraMap K F c * algebraMap K F x ^ j) ^ k ∈
          IntermediateField.adjoin K {θ} :=
        div_mem (pow_mem (mul_mem (IntermediateField.mem_adjoin_simple_self K θ)
          (pow_mem (algebraMap_mem _ x) _)) _)
          (pow_mem (mul_mem (algebraMap_mem _ c) (pow_mem (algebraMap_mem _ x) _)) _)
      convert hmem using 1
      rw [← hθ, ← hβn, ← pow_mul β b j, ← pow_mul β n k, mul_comm b j, hk, pow_succ,
        mul_div_cancel_left₀ _ (pow_ne_zero _ hβ0)]
  · obtain rfl : n = 1 := le_antisymm hn1 hn
    refine ⟨0, algebraMap K F x, by rw [pow_one, pow_zero, one_mul], key _ ?_⟩
    rw [← pow_one β, hβn]
    exact mul_mem (algebraMap_mem _ c) (pow_mem (algebraMap_mem _ x) _)

end K4Field

section K4Residue

variable {W : Type*} [CommRing W] [IsDomain W] [IsNoetherianRing W] [IsLocalRing W]
  [HenselianRing W (IsLocalRing.maximalIdeal W)]

theorem exists_eq_const_of_pow_eq_const (c : W) (hc : c ∈ IsLocalRing.maximalIdeal W)
    [IsLocalRing (UVCrossingModel W c)]
    (n : ℕ) (hn : 0 < n) (hnW : IsUnit (n : W)) (ζ : W) (hζ : IsPrimitiveRoot ζ n)
    (d : ℕ) (hd : d ∣ n)
    (F : Type*) [Field F] [Algebra (UVCrossingModel W c) F]
    (hinj : Function.Injective (algebraMap (UVCrossingModel W c) F))
    [IsLocalRing ↥(integralClosure (UVCrossingModel W c) F)]
    (hres : ∀ b : ↥(integralClosure (UVCrossingModel W c) F), ∃ w : W,
      b - algebraMap (UVCrossingModel W c) _ (const c w) ∈
        IsLocalRing.maximalIdeal ↥(integralClosure (UVCrossingModel W c) F))
    (w : W) (hw : IsUnit w) (ε : F) (hε : ε ^ d = algebraMap (UVCrossingModel W c) F (const c w)) :
    ∃ w₁ : W, ε = algebraMap (UVCrossingModel W c) F (const c w₁) := by
  classical
  have hd0 : 0 < d := Nat.pos_of_dvd_of_pos hd hn

  have hdW : IsUnit (d : W) := by
    obtain ⟨e, he⟩ := hd
    have : (n : W) = (d : W) * (e : W) := by rw [he, Nat.cast_mul]
    rw [this] at hnW
    exact isUnit_of_mul_isUnit_left hnW

  have hεint : IsIntegral (UVCrossingModel W c) ε := by
    refine ⟨Polynomial.X ^ d - Polynomial.C (const c w), Polynomial.monic_X_pow_sub_C _ hd0.ne', ?_⟩
    rw [Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, hε, sub_self]
  have hεmem : ε ∈ integralClosure (UVCrossingModel W c) F := hεint
  obtain ⟨w', hw'⟩ := hres ⟨ε, hεmem⟩

  have h1 : (⟨ε, hεmem⟩ : ↥(integralClosure (UVCrossingModel W c) F)) ^ d =
      algebraMap (UVCrossingModel W c) _ (const c w) := by
    apply Subtype.ext
    rw [SubmonoidClass.coe_pow, Subalgebra.coe_algebraMap]
    exact hε
  have hmemB : algebraMap (UVCrossingModel W c) ↥(integralClosure (UVCrossingModel W c) F)
      (const c (w - w' ^ d)) ∈
        IsLocalRing.maximalIdeal ↥(integralClosure (UVCrossingModel W c) F) := by
    obtain ⟨q, hq⟩ := sub_dvd_pow_sub_pow
      (⟨ε, hεmem⟩ : ↥(integralClosure (UVCrossingModel W c) F))
      (algebraMap (UVCrossingModel W c) _ (const c w')) d
    have h2 : algebraMap (UVCrossingModel W c) ↥(integralClosure (UVCrossingModel W c) F)
        (const c (w - w' ^ d)) =
        (⟨ε, hεmem⟩ : ↥(integralClosure (UVCrossingModel W c) F)) ^ d -
          (algebraMap (UVCrossingModel W c) _ (const c w')) ^ d := by
      rw [← constHom_apply, map_sub, map_pow, map_sub, map_pow, constHom_apply, constHom_apply, h1]
    rw [h2, hq]
    exact Ideal.mul_mem_right _ _ hw'

  have hmW : w - w' ^ d ∈ IsLocalRing.maximalIdeal W := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, ← isUnit_const_iff c hc]
    intro hu
    exact (IsLocalRing.maximalIdeal.isMaximal _).ne_top
      (Ideal.eq_top_of_isUnit_mem _ hmemB (hu.map _))

  have hw'u : IsUnit w' := by
    by_contra h
    have h' : w' ^ d ∈ IsLocalRing.maximalIdeal W :=
      Ideal.pow_mem_of_mem _ ((IsLocalRing.mem_maximalIdeal _).mpr h) _ hd0
    have hwm : w ∈ IsLocalRing.maximalIdeal W := by
      have := Ideal.add_mem _ hmW h'
      rwa [sub_add_cancel] at this
    exact (IsLocalRing.mem_maximalIdeal _).mp hwm hw

  obtain ⟨v, hv⟩ := hw'u.exists_right_inv
  have ha : w * v ^ d - 1 ∈ IsLocalRing.maximalIdeal W := by
    have : w * v ^ d - 1 = (w - w' ^ d) * v ^ d := by
      rw [sub_mul, ← mul_pow, hv, one_pow]
    rw [this]
    exact Ideal.mul_mem_right _ _ hmW
  obtain ⟨ω, hωu, hω⟩ := exists_isUnit_pow_eq d hdW _ ha
  have hw1 : (w' * ω) ^ d = w := by
    calc (w' * ω) ^ d = w * (w' * v) ^ d := by rw [mul_pow, hω, mul_pow]; ring
      _ = w := by rw [hv, one_pow, mul_one]

  set f : W →+* F := (algebraMap (UVCrossingModel W c) F).comp (constHom c) with hfdef
  have hfinj : Function.Injective f := hinj.comp (const_injective c hc)
  have hfw : f (w' * ω) ≠ 0 := (map_ne_zero_iff f hfinj).mpr (hw'u.mul hωu).ne_zero
  have hfw' : f w ≠ 0 := (map_ne_zero_iff f hfinj).mpr hw.ne_zero
  have hε' : ε ^ d = f w := hε
  have hη : (ε / f (w' * ω)) ^ d = 1 := by
    rw [div_pow, ← map_pow, hw1, hε', div_self hfw']
  obtain ⟨i, hi⟩ := exists_eq_pow_of_pow_eq_one' f hfinj ζ n hn hζ d hd _ hη
  refine ⟨ζ ^ (n / d * i) * (w' * ω), ?_⟩
  rw [div_eq_iff hfw] at hi
  rw [hi, ← map_mul]
  rfl

end K4Residue

end KummerClass44

namespace KummerClass44

open KummerNorm44

section FinalGeneral

theorem kummer_class_general
    {W : Type*} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
    [IsAdicComplete (IsLocalRing.maximalIdeal W) W]
    (π : W) (hπ : Irreducible π) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (hnW : IsUnit (n : W))
    (hμ : ∃ ζ : W, IsPrimitiveRoot ζ n)
    (hmnW : IsUnit ((m * n : ℕ) : W)) (hμ' : ∃ ζ : W, IsPrimitiveRoot ζ (m * n))
    (K₀ : Type*) [Field K₀] [Algebra (UVCrossingModel W (π ^ (m * n))) K₀]
    [IsFractionRing (UVCrossingModel W (π ^ (m * n))) K₀]
    (F : Type*) [Field F] [Algebra K₀ F] [Algebra (UVCrossingModel W (π ^ (m * n))) F]
    [IsScalarTower (UVCrossingModel W (π ^ (m * n))) K₀ F]
    [FiniteDimensional K₀ F] [IsGalois K₀ F] (hcyc : IsCyclic (F ≃ₐ[K₀] F))
    (hdeg : Module.finrank K₀ F = n)
    [IsLocalRing ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F)]
    (hunr : ∀ (Q : Ideal ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F)) [Q.IsPrime],
      (Q.comap (algebraMap (UVCrossingModel W (π ^ (m * n)))
        ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F))).height = 1 →
      Algebra.IsUnramifiedAt (UVCrossingModel W (π ^ (m * n))) Q)
    (hres : ∀ b : ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F), ∃ w : W,
      b - algebraMap (UVCrossingModel W (π ^ (m * n))) _ (const (π ^ (m * n)) w) ∈
        IsLocalRing.maximalIdeal ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F)) :
    ∃ (u : (UVCrossingModel W (π ^ (m * n)))ˣ) (θ : F),
      θ ^ n = algebraMap (UVCrossingModel W (π ^ (m * n))) F (↑u * U (π ^ (m * n))) ∧
      IntermediateField.adjoin K₀ {θ} = ⊤ := by
  classical
  obtain ⟨ζ, hζ⟩ := hμ
  have hn0 : n ≠ 0 := hn.ne'
  have hmn : 1 ≤ m * n := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero hm.ne' hn0)
  have hπ0 : π ≠ 0 := hπ.ne_zero
  have hπmem : π ∈ IsLocalRing.maximalIdeal W := (IsLocalRing.mem_maximalIdeal _).mpr hπ.not_isUnit
  have hπmn : π ^ (m * n) ∈ IsLocalRing.maximalIdeal W := Ideal.pow_mem_of_mem _ hπmem _ hmn
  have hπmn0 : π ^ (m * n) ≠ 0 := pow_ne_zero _ hπ0
  obtain ⟨iD0, iL0, iIC0⟩ :=
    ModularCurve.UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow_of_isAdicComplete π hπ (m * n) hmn
  haveI : IsNoetherianRing (UVCrossingModel W (π ^ (m * n))) :=
    ModularCurve.UVCrossingModel.isNoetherianRing _
  haveI : IsAdicComplete (IsLocalRing.maximalIdeal (UVCrossingModel W (π ^ (m * n))))
      (UVCrossingModel W (π ^ (m * n))) :=
    ModularCurve.UVCrossingModel.isAdicComplete_maximalIdeal _

  have hRK : Function.Injective (algebraMap (UVCrossingModel W (π ^ (m * n))) K₀) :=
    IsFractionRing.injective _ _
  have hRF : Function.Injective (algebraMap (UVCrossingModel W (π ^ (m * n))) F) := by
    rw [IsScalarTower.algebraMap_eq (UVCrossingModel W (π ^ (m * n))) K₀ F, RingHom.coe_comp]
    exact (algebraMap K₀ F).injective.comp hRK

  obtain ⟨α, f, hf0, hαf, hαtop⟩ :=
    exists_kummer_generator π hπ m n hm hn hnW ⟨ζ, hζ⟩ K₀ F hcyc hdeg

  have hloc : ∀ (P : Ideal (UVCrossingModel W (π ^ (m * n)))) [P.IsPrime], P.height = 1 →
      ∃ (g : K₀) (r s : UVCrossingModel W (π ^ (m * n))), r ∉ P ∧ s ∉ P ∧
        f * algebraMap _ K₀ s = g ^ n * algebraMap _ K₀ r :=
    fun P _ hP => exists_pow_mul_of_isUnramifiedAt_of_height_eq_one K₀ F hunr n α f hf0 hαf P hP

  obtain ⟨u₀, j, h, hfeq⟩ :=
    ModularCurve.UVCrossingModel.exists_eq_unit_mul_U_pow_mul_pow_of_forall_height_eq_one_of_isPrimitiveRoot_mul
      π hπ m n hm hn hmnW hμ' K₀ f hf0 hloc

  obtain ⟨wu, hwu⟩ := exists_const_mul_sub_one_mem (π ^ (m * n)) hπmn u₀
  have hnR0 : IsUnit ((n : ℕ) : UVCrossingModel W (π ^ (m * n))) := by
    have := hnW.map (constHom (π ^ (m * n)))
    rwa [map_natCast] at this
  obtain ⟨w₀, -, hw₀⟩ := exists_isUnit_pow_eq n hnR0 _ hwu
  have hu₀ : (u₀ : UVCrossingModel W (π ^ (m * n))) = const (π ^ (m * n)) (wu : W) * w₀ ^ n := by
    rw [hw₀, mul_left_comm, const_mul, Units.mul_inv, ← constHom_apply, map_one, mul_one]

  obtain ⟨cK, hcK⟩ : ∃ cK : K₀,
      cK = algebraMap (UVCrossingModel W (π ^ (m * n))) K₀ (const (π ^ (m * n)) (wu : W)) := ⟨_, rfl⟩
  obtain ⟨xK, hxK⟩ : ∃ xK : K₀,
      xK = algebraMap (UVCrossingModel W (π ^ (m * n))) K₀ (U (π ^ (m * n))) := ⟨_, rfl⟩
  obtain ⟨g, hg⟩ : ∃ g : K₀,
      g = algebraMap (UVCrossingModel W (π ^ (m * n))) K₀ w₀ * h := ⟨_, rfl⟩
  have hfeq' : f = cK * xK ^ j * g ^ n := by
    rw [hfeq, hu₀, map_mul, map_pow, hcK, hxK, hg, mul_pow]; ring
  have hg0 : g ≠ 0 := by
    intro hg0
    apply hf0
    rw [hfeq', hg0, zero_pow hn0, mul_zero]
  have hcK0 : cK ≠ 0 := by
    rw [hcK]
    exact (map_ne_zero_iff _ hRK).mpr ((isUnit_const_iff _ hπmn _).mpr wu.isUnit).ne_zero
  have hxK0 : xK ≠ 0 := by
    rw [hxK]
    exact (map_ne_zero_iff _ hRK).mpr (nonZeroDivisors.ne_zero
      (ModularCurve.UVCrossingModel.U_mem_nonZeroDivisors (mem_nonZeroDivisors_of_ne_zero hπmn0)))

  have hgF0 : algebraMap K₀ F g ≠ 0 := (map_ne_zero _).mpr hg0
  obtain ⟨β, hβ⟩ : ∃ β : F, β = α / algebraMap K₀ F g := ⟨_, rfl⟩
  have hβn : β ^ n = algebraMap K₀ F cK * algebraMap K₀ F xK ^ j := by
    rw [hβ, div_pow, hαf, hfeq', map_mul, map_mul, map_pow, map_pow,
      mul_div_cancel_right₀ _ (pow_ne_zero _ hgF0)]
  have hβtop : IntermediateField.adjoin K₀ {β} = ⊤ := by
    rw [eq_top_iff, ← hαtop, IntermediateField.adjoin_simple_le_iff]
    have hαβ : α = β * algebraMap K₀ F g := by rw [hβ, div_mul_cancel₀ _ hgF0]
    rw [hαβ]
    exact mul_mem (IntermediateField.mem_adjoin_simple_self K₀ β) (algebraMap_mem _ g)

  obtain ⟨d, hd⟩ : ∃ d, Nat.gcd j n = d := ⟨_, rfl⟩
  have hdn : d ∣ n := hd ▸ Nat.gcd_dvd_right j n
  have hdj : d ∣ j := hd ▸ Nat.gcd_dvd_left j n
  have hxF0 : algebraMap K₀ F xK ≠ 0 := (map_ne_zero _).mpr hxK0
  obtain ⟨ε, hε⟩ : ∃ ε : F, ε = β ^ (n / d) / algebraMap K₀ F xK ^ (j / d) := ⟨_, rfl⟩
  have hεd : ε ^ d = algebraMap (UVCrossingModel W (π ^ (m * n))) F (const (π ^ (m * n)) (wu : W)) := by
    rw [hε, div_pow, ← pow_mul, ← pow_mul, Nat.div_mul_cancel hdn, Nat.div_mul_cancel hdj, hβn,
      mul_div_cancel_right₀ _ (pow_ne_zero _ hxF0), hcK, ← IsScalarTower.algebraMap_apply]
  obtain ⟨w₁, hw₁⟩ := exists_eq_const_of_pow_eq_const (π ^ (m * n)) hπmn n hn hnW ζ hζ d hdn F hRF
    hres (wu : W) wu.isUnit ε hεd
  have hd1 : d = 1 := by
    refine eq_one_of_pow_div_mem_range β hβtop n d hn hdeg hdn (RingHom.mem_range.mpr
      ⟨algebraMap _ K₀ (const (π ^ (m * n)) w₁) * xK ^ (j / d), ?_⟩)
    rw [map_mul, map_pow, ← IsScalarTower.algebraMap_apply, ← hw₁, hε,
      div_mul_cancel₀ _ (pow_ne_zero _ hxF0)]
  have hcop : Nat.Coprime j n := hd.trans hd1

  obtain ⟨b, θ, hθn, hθtop⟩ :=
    exists_pow_eq_mul_of_coprime β hβtop n j hn hcop cK xK hcK0 hxK0 hβn
  have hcu : IsUnit (const (π ^ (m * n)) (wu : W) ^ b) :=
    ((isUnit_const_iff _ hπmn _).mpr wu.isUnit).pow b
  refine ⟨hcu.unit, θ, ?_, hθtop⟩
  rw [hθn, hcu.unit_spec, IsScalarTower.algebraMap_apply (UVCrossingModel W (π ^ (m * n))) K₀ F
      (const (π ^ (m * n)) (wu : W) ^ b * U (π ^ (m * n))),
    map_mul (algebraMap (UVCrossingModel W (π ^ (m * n))) K₀),
    map_pow (algebraMap (UVCrossingModel W (π ^ (m * n))) K₀), ← hcK, ← hxK]

end FinalGeneral

end KummerClass44

theorem solution
    {W : Type*} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
    [IsAdicComplete (IsLocalRing.maximalIdeal W) W]
    (π : W) (hπ : Irreducible π) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (hnW : IsUnit (n : W))
    (hμ : ∃ ζ : W, IsPrimitiveRoot ζ n)
    (hmnW : IsUnit ((m * n : ℕ) : W)) (hμ' : ∃ ζ : W, IsPrimitiveRoot ζ (m * n))
    (K₀ : Type*) [Field K₀] [Algebra (UVCrossingModel W (π ^ (m * n))) K₀]
    [IsFractionRing (UVCrossingModel W (π ^ (m * n))) K₀]
    (F : Type*) [Field F] [Algebra K₀ F] [Algebra (UVCrossingModel W (π ^ (m * n))) F]
    [IsScalarTower (UVCrossingModel W (π ^ (m * n))) K₀ F]
    [FiniteDimensional K₀ F] [IsGalois K₀ F] (hcyc : IsCyclic (F ≃ₐ[K₀] F))
    (hdeg : Module.finrank K₀ F = n)
    [IsLocalRing ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F)]
    (hunr : ∀ (Q : Ideal ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F)) [Q.IsPrime],
      (Q.comap (algebraMap (UVCrossingModel W (π ^ (m * n)))
        ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F))).height = 1 →
      Algebra.IsUnramifiedAt (UVCrossingModel W (π ^ (m * n))) Q)
    (hres : ∀ b : ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F), ∃ w : W,
      b - algebraMap (UVCrossingModel W (π ^ (m * n))) _ (const (π ^ (m * n)) w) ∈
        IsLocalRing.maximalIdeal ↥(integralClosure (UVCrossingModel W (π ^ (m * n))) F)) :
    ∃ (u : (UVCrossingModel W (π ^ (m * n)))ˣ) (θ : F),
      θ ^ n = algebraMap (UVCrossingModel W (π ^ (m * n))) F (↑u * U (π ^ (m * n))) ∧
      IntermediateField.adjoin K₀ {θ} = ⊤ :=
  KummerClass44.kummer_class_general π hπ m n hm hn hnW hμ hmnW hμ' K₀ F hcyc hdeg hunr hres
