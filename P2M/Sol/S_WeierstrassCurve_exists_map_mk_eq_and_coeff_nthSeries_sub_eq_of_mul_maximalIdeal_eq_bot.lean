import Mathlib
import Definitions.Def_FormalGroup_NSeries
import Definitions.Def_FormalGroup_DrinfeldBasis
import Definitions.Def_FormalGroup_PointTransport
import Definitions.Def_WeierstrassCurve_FormalGroupLaw
import Definitions.Def_WeierstrassCurve_FormalGroup
import Definitions.Def_WeierstrassCurve_HasseInvariant
import Theorems.Thm_WeierstrassCurve_exists_coeff_nthSeries_eq_mul_hasseInvariant
import Theorems.Thm_WeierstrassCurve_exists_map_fstHom_eq_and_snd_hasseInvariant_ne_zero
import Theorems.Thm_WeierstrassCurve_exists_forall_coeff_nthSeries_sub_eq_sum_of_mul_maximalIdeal_eq_bot
import Theorems.Thm_FormalGroup_coeff_nthSeries_eq_of_lawIso_of_mul_maximalIdeal_eq_bot
import Theorems.Thm_WeierstrassCurve_eq_zero_of_firstOrderVariableChange_eq_zero
import Theorems.Thm_WeierstrassCurve_hasseInvariant_variableChange
import Theorems.Thm_WeierstrassCurve_formalW_map_and_formalGroupLawFixed_map
import Theorems.Thm_FormalGroup_IsBaseChange_nthSeries_eq_map
import Theorems.Thm_FormalGroup_isDrinfeldBasisAdic_zero_zero_iff
import P2M.Util
namespace P2MW.S_WeierstrassCurve_exists_map_mk_eq_and_coeff_nthSeries_sub_eq_of_mul_maximalIdeal_eq_bot
attribute [-simp] ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ

set_option autoImplicit false

open FormalGroup IsLocalRing

namespace DerivAux

open WeierstrassCurve

theorem twoTorsionPolynomial_map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (W : WeierstrassCurve R) :
    (W.map f).twoTorsionPolynomial = Cubic.map f W.twoTorsionPolynomial := by
  simp only [WeierstrassCurve.twoTorsionPolynomial, Cubic.map, WeierstrassCurve.map_b₂, WeierstrassCurve.map_b₄,
    WeierstrassCurve.map_b₆, map_mul, map_ofNat]

theorem hasseInvariant_map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (q : ℕ) (W : WeierstrassCurve R) :
    (W.map f).hasseInvariant q = f (W.hasseInvariant q) := by
  unfold WeierstrassCurve.hasseInvariant
  rw [twoTorsionPolynomial_map, Cubic.map_toPoly, ← Polynomial.map_pow, Polynomial.coeff_map]

end DerivAux

namespace H2Aux

open TrivSqZeroExt

variable {k : Type} [Field k]

noncomputable def Cinf (μ ρ ς τ : k) : WeierstrassCurve.VariableChange (TrivSqZeroExt k k) where
  u := Units.mkOfMulEqOne (1 - inr μ) (1 + inr μ) (by
    rw [mul_add, sub_mul, sub_mul, one_mul, one_mul, mul_one, inr_mul_inr, sub_zero, sub_add_cancel])
  r := inr ρ
  s := inr ς
  t := inr τ

theorem Cinf_uinv (μ ρ ς τ : k) : (((Cinf μ ρ ς τ).u⁻¹ : (TrivSqZeroExt k k)ˣ) : TrivSqZeroExt k k) = inl 1 + inr μ := by
  show (1 : TrivSqZeroExt k k) + inr μ = inl 1 + inr μ
  rw [inl_one]

theorem Cinf_u (μ ρ ς τ : k) : (((Cinf μ ρ ς τ).u : (TrivSqZeroExt k k)ˣ) : TrivSqZeroExt k k) = inl 1 - inr μ := by
  show (1 : TrivSqZeroExt k k) - inr μ = inl 1 - inr μ
  rw [inl_one]

theorem Cinf_map_fst (μ ρ ς τ : k) :
    (Cinf μ ρ ς τ).map (TrivSqZeroExt.fstHom k k k).toRingHom = 1 := by
  apply WeierstrassCurve.VariableChange.ext
  · apply Units.ext
    show (TrivSqZeroExt.fstHom k k k).toRingHom (((Cinf μ ρ ς τ).u : (TrivSqZeroExt k k)ˣ) : TrivSqZeroExt k k) = 1
    rw [Cinf_u]; show fst (inl (1 : k) - inr μ) = 1
    rw [fst_sub, fst_inl, fst_inr, sub_zero]
  · show fst (inr ρ : TrivSqZeroExt k k) = 0; exact fst_inr _ _
  · show fst (inr ς : TrivSqZeroExt k k) = 0; exact fst_inr _ _
  · show fst (inr τ : TrivSqZeroExt k k) = 0; exact fst_inr _ _

theorem inl_add_inr_pow (a μ : k) (n : ℕ) :
    (inl a + inr μ : TrivSqZeroExt k k) ^ n = inl (a ^ n) + inr (n * a ^ (n - 1) * μ) := by
  induction n with
  | zero => simp [← inl_one]
  | succ n ih =>
    rw [pow_succ, ih]
    apply TrivSqZeroExt.ext
    · simp only [fst_mul, fst_add, fst_inl, fst_inr, _root_.add_zero, pow_succ]
    · simp only [snd_mul, snd_add, snd_inl, snd_inr, _root_.zero_add, fst_add, fst_inl, fst_inr, _root_.add_zero, smul_eq_mul,
        MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op, Nat.cast_succ, Nat.succ_sub_one]
      rcases n with _ | n
      · simp
      · simp only [Nat.succ_sub_one, Nat.cast_succ, pow_succ]; ring

theorem Cinf_smul (E₀ : WeierstrassCurve k) (μ ρ ς τ : k) :
    Cinf μ ρ ς τ • (E₀.map (algebraMap k (TrivSqZeroExt k k))) =
      ⟨inl E₀.a₁ + inr (E₀.a₁ * μ + 2 * ς),
       inl E₀.a₂ + inr (2 * E₀.a₂ * μ + 3 * ρ - E₀.a₁ * ς),
       inl E₀.a₃ + inr (3 * E₀.a₃ * μ + E₀.a₁ * ρ + 2 * τ),
       inl E₀.a₄ + inr (4 * E₀.a₄ * μ + 2 * E₀.a₂ * ρ - E₀.a₃ * ς - E₀.a₁ * τ),
       inl E₀.a₆ + inr (6 * E₀.a₆ * μ + E₀.a₄ * ρ - E₀.a₃ * τ)⟩ := by
  have hinl : ∀ x : k, algebraMap k (TrivSqZeroExt k k) x = inl x := fun x => congrFun (algebraMap_eq_inl k k) x
  have hU : ∀ n : ℕ, (((Cinf μ ρ ς τ).u⁻¹ : (TrivSqZeroExt k k)ˣ) : TrivSqZeroExt k k) ^ n =
      inl 1 + inr ((n : k) * μ) := by
    intro n; rw [Cinf_uinv, inl_add_inr_pow, one_pow, one_pow, mul_one]
  have hU1 : (((Cinf μ ρ ς τ).u⁻¹ : (TrivSqZeroExt k k)ˣ) : TrivSqZeroExt k k) = inl 1 + inr ((1 : k) * μ) := by
    rw [← pow_one (((Cinf μ ρ ς τ).u⁻¹ : (TrivSqZeroExt k k)ˣ) : TrivSqZeroExt k k), hU, Nat.cast_one]
  have hn : ∀ n : ℕ, [OfNat (TrivSqZeroExt k k) n] → [OfNat k n] → True := fun _ _ _ => trivial
  have h2 : (2 : TrivSqZeroExt k k) = inl 2 := ((map_ofNat (algebraMap k (TrivSqZeroExt k k)) 2).symm).trans (hinl 2)
  have h3 : (3 : TrivSqZeroExt k k) = inl 3 := ((map_ofNat (algebraMap k (TrivSqZeroExt k k)) 3).symm).trans (hinl 3)
  have hr : (Cinf μ ρ ς τ).r = inr ρ := rfl
  have hs : (Cinf μ ρ ς τ).s = inr ς := rfl
  have ht : (Cinf μ ρ ς τ).t = inr τ := rfl
  refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_
  all_goals
    simp only [WeierstrassCurve.variableChange_a₁, WeierstrassCurve.variableChange_a₂, WeierstrassCurve.variableChange_a₃,
      WeierstrassCurve.variableChange_a₄, WeierstrassCurve.variableChange_a₆, WeierstrassCurve.map, hinl, hU, hr, hs, ht, h2, h3]
    try rw [hU1]
    apply TrivSqZeroExt.ext
    · simp only [pow_two, pow_three, fst_mul, fst_add, fst_sub, fst_neg, fst_inl, fst_inr, smul_eq_mul,
        MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op]
      ring
    · simp only [pow_two, pow_three, snd_mul, snd_add, snd_sub, snd_neg, snd_inl, snd_inr, fst_mul, fst_add, fst_sub,
        fst_neg, fst_inl, fst_inr, smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op]
      ring

noncomputable def tangentMap (E₀ : WeierstrassCurve k) : (Fin 4 → k) →ₗ[k] (Fin 5 → k) where
  toFun m := ![E₀.a₁ * m 0 + 2 * m 2, 2 * E₀.a₂ * m 0 + 3 * m 1 - E₀.a₁ * m 2,
    3 * E₀.a₃ * m 0 + E₀.a₁ * m 1 + 2 * m 3, 4 * E₀.a₄ * m 0 + 2 * E₀.a₂ * m 1 - E₀.a₃ * m 2 - E₀.a₁ * m 3,
    6 * E₀.a₆ * m 0 + E₀.a₄ * m 1 - E₀.a₃ * m 3]
  map_add' m m' := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r m := by ext i; fin_cases i <;> simp <;> ring

theorem tangentMap_apply (E₀ : WeierstrassCurve k) (m : Fin 4 → k) :
    tangentMap E₀ m = ![E₀.a₁ * m 0 + 2 * m 2, 2 * E₀.a₂ * m 0 + 3 * m 1 - E₀.a₁ * m 2,
      3 * E₀.a₃ * m 0 + E₀.a₁ * m 1 + 2 * m 3, 4 * E₀.a₄ * m 0 + 2 * E₀.a₂ * m 1 - E₀.a₃ * m 2 - E₀.a₁ * m 3,
      6 * E₀.a₆ * m 0 + E₀.a₄ * m 1 - E₀.a₃ * m 3] := rfl

noncomputable def functional (c : Fin 5 → k) : (Fin 5 → k) →ₗ[k] k := ∑ i, c i • LinearMap.proj i

theorem functional_apply (c δ : Fin 5 → k) : functional c δ = ∑ i, c i * δ i := by
  simp only [functional, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul]

end H2Aux

namespace L2Aux

open TrivSqZeroExt

variable {R : Type} [CommRing R]

end L2Aux

namespace L2Aux

open TrivSqZeroExt

end L2Aux

namespace L2Aux

theorem exists_law (S : Type) [CommRing S] (W : WeierstrassCurve S) (hW : IsUnit W.Δ) :
    ∃ G : FormalGroup S, G.toPowerSeries = W.formalGroupLawFixed := by
  classical
  let P := MvPolynomial (Fin 5) ℤ
  let Wu : WeierstrassCurve P :=
    ⟨MvPolynomial.X 0, MvPolynomial.X 1, MvPolynomial.X 2, MvPolynomial.X 3, MvPolynomial.X 4⟩
  have hΔ0 : Wu.Δ ≠ 0 := by
    intro h
    have h1 : (Wu.map (MvPolynomial.eval (![0, 0, 0, -1, 0] : Fin 5 → ℤ))).Δ = 0 := by
      rw [WeierstrassCurve.map_Δ, h, map_zero]
    have h2 : Wu.map (MvPolynomial.eval (![0, 0, 0, -1, 0] : Fin 5 → ℤ)) = ⟨0, 0, 0, -1, 0⟩ := by
      refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_ <;>
      · show MvPolynomial.eval _ (MvPolynomial.X _) = _
        rw [MvPolynomial.eval_X]; rfl
    rw [h2] at h1
    revert h1
    norm_num [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]
  obtain ⟨D, hD⟩ : ∃ D : P, Wu.Δ = D := ⟨_, rfl⟩
  have hpow : Submonoid.powers D ≤ nonZeroDivisors P := powers_le_nonZeroDivisors_of_noZeroDivisors (hD ▸ hΔ0)
  let A := Localization.Away D
  haveI : IsDomain A := IsLocalization.isDomain_localization hpow
  let WA : WeierstrassCurve A := Wu.map (algebraMap P A)
  have hΔA : IsUnit WA.Δ := by
    rw [WeierstrassCurve.map_Δ, hD]; exact IsLocalization.Away.algebraMap_isUnit D
  haveI : WA.IsElliptic := ⟨hΔA⟩
  let φ₀ : P →+* S := MvPolynomial.eval₂Hom (Int.castRingHom S) ![W.a₁, W.a₂, W.a₃, W.a₄, W.a₆]
  have hφ₀W : Wu.map φ₀ = W := by
    refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_ <;>
    · show MvPolynomial.eval₂Hom (Int.castRingHom S) _ (MvPolynomial.X _) = _
      rw [MvPolynomial.coe_eval₂Hom, MvPolynomial.eval₂_X]; rfl
  have hφ₀Δ : IsUnit (φ₀ D) := by rw [← hD, ← WeierstrassCurve.map_Δ, hφ₀W]; exact hW
  let φ : A →+* S := IsLocalization.Away.lift D hφ₀Δ
  have hWφ : WA.map φ = W := by rw [WeierstrassCurve.map_map, IsLocalization.Away.lift_comp, hφ₀W]
  refine ⟨WA.formalGroup.map φ, ?_⟩
  rw [FormalGroup.map_toPowerSeries, ← hWφ, (WeierstrassCurve.formalW_map_and_formalGroupLawFixed_map WA φ).2]; rfl

end L2Aux

theorem solution
    (q : ℕ) [Fact q.Prime] (hq : q ≠ 2) (k : Type) [Field k] [CharP k q]
    (E₀ : WeierstrassCurve k) [E₀.IsElliptic] (hE₀ : E₀.formalGroup.IsDrinfeldBasisAdic ⊥ q 0 0)
    (T : Type) [CommRing T] [IsLocalRing T] (I : Ideal T) (hI : I * maximalIdeal T = ⊥) (hIm : I ≤ maximalIdeal T)
    (resT : T →+* k) (hresT : Function.Surjective resT) (hkerT : RingHom.ker resT = maximalIdeal T)
    (E : WeierstrassCurve T) (hE : E.map resT = E₀) (c : T) (hc : c ∈ I) :
    ∃ E' : WeierstrassCurve T, E'.map (Ideal.Quotient.mk I) = E.map (Ideal.Quotient.mk I) ∧
      ∀ (G G' : FormalGroup T), G.toPowerSeries = E.formalGroupLawFixed →
        G'.toPowerSeries = E'.formalGroupLawFixed →
          PowerSeries.coeff q (G'.nthSeries q) - PowerSeries.coeff q (G.nthSeries q) = c := by
  classical
  have hprime : q.Prime := Fact.out
  have hq2 : 2 ≤ q := hprime.two_le
  have hqlt : q < q * q := by nlinarith
  have hmem : ∀ x : T, x ∈ maximalIdeal T ↔ resT x = 0 := fun x => by rw [← hkerT, RingHom.mem_ker]
  have hImul : ∀ a b : T, a ∈ I → b ∈ maximalIdeal T → a * b = 0 := by
    intro a b ha hb
    have : a * b ∈ I * maximalIdeal T := Ideal.mul_mem_mul ha hb
    rwa [hI, Ideal.mem_bot] at this

  set π : DualNumber k →+* k := (TrivSqZeroExt.fstHom k k k).toRingHom with hπ
  have hπapp : ∀ x : DualNumber k, π x = TrivSqZeroExt.fst x := fun x => by rw [hπ]; rfl
  have hinl : ∀ x : k, algebraMap k (DualNumber k) x = TrivSqZeroExt.inl x :=
    fun x => congrFun (TrivSqZeroExt.algebraMap_eq_inl k k) x
  have hres : ∀ a : k, π (algebraMap k (DualNumber k) a) = a := fun a => by
    rw [hπapp, hinl]; exact TrivSqZeroExt.fst_inl k a
  have hπsurj : Function.Surjective π := fun a => ⟨algebraMap k _ a, hres a⟩
  have hkerε : RingHom.ker π = maximalIdeal (DualNumber k) :=
    IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective π hπsurj)
  have hsqε : maximalIdeal (DualNumber k) * maximalIdeal (DualNumber k) = ⊥ := by
    rw [← pow_two, DualNumber.maximalIdeal_eq_span_singleton_eps, Ideal.span_singleton_pow, pow_two,
      DualNumber.eps_mul_eps, Ideal.span_singleton_eq_bot]
  haveI : CharP (DualNumber k) q := charP_of_injective_algebraMap (algebraMap k (DualNumber k)).injective q
  have hπalg : π.comp (algebraMap k (DualNumber k)) = RingHom.id k := RingHom.ext hres
  have hmemε : ∀ x : DualNumber k, x ∈ maximalIdeal (DualNumber k) ↔ TrivSqZeroExt.fst x = 0 := fun x => by
    rw [← hkerε, RingHom.mem_ker, hπapp]

  set Eε : WeierstrassCurve (DualNumber k) := E₀.map (algebraMap k (DualNumber k)) with hEε
  have hEεa : Eε.a₁ = TrivSqZeroExt.inl E₀.a₁ ∧ Eε.a₂ = TrivSqZeroExt.inl E₀.a₂ ∧ Eε.a₃ = TrivSqZeroExt.inl E₀.a₃ ∧
      Eε.a₄ = TrivSqZeroExt.inl E₀.a₄ ∧ Eε.a₆ = TrivSqZeroExt.inl E₀.a₆ := by
    rw [hEε]; exact ⟨hinl _, hinl _, hinl _, hinl _, hinl _⟩
  have hEεπ : Eε.map π = E₀ := by rw [hEε, WeierstrassCurve.map_map, hπalg, WeierstrassCurve.map_id]
  set Gε : FormalGroup (DualNumber k) := E₀.formalGroup.map (algebraMap k (DualNumber k)) with hGε
  have hGεser : Gε.toPowerSeries = Eε.formalGroupLawFixed := by
    rw [hGε, FormalGroup.map_toPowerSeries, hEε,
      (WeierstrassCurve.formalW_map_and_formalGroupLawFixed_map E₀ (algebraMap k (DualNumber k))).2]; rfl

  obtain ⟨c₁, hc₁0, hF1⟩ := WeierstrassCurve.exists_coeff_nthSeries_eq_mul_hasseInvariant q hq
  have hck : (c₁ : k) ≠ 0 := fun h =>
    hc₁0 ((ZMod.intCast_zmod_eq_zero_iff_dvd c₁ q).mpr ((CharP.intCast_eq_zero_iff k q c₁).mp h))
  haveI : IsAdicComplete (⊥ : Ideal k) k := inferInstance
  obtain ⟨u₀, hu₀, hq0⟩ := (FormalGroup.isDrinfeldBasisAdic_zero_zero_iff (⊥ : Ideal k) E₀.formalGroup q).mp hE₀
  have hH0 : E₀.hasseInvariant q = 0 := by
    have h1 := hF1 k E₀ E₀.isUnit_Δ E₀.formalGroup rfl
    rw [hq0, PowerSeries.coeff_mul_X_pow', if_neg (not_le.mpr hqlt)] at h1
    exact (mul_eq_zero.mp h1.symm).resolve_left hck
  have hHε : Eε.hasseInvariant q = 0 := by rw [hEε, DerivAux.hasseInvariant_map, hH0, map_zero]
  have hcoefε : PowerSeries.coeff q (Gε.nthSeries q) = 0 := by
    rw [hF1 (DualNumber k) Eε (by rw [hEε, WeierstrassCurve.map_Δ]; exact E₀.isUnit_Δ.map _) Gε hGεser, hHε, mul_zero]

  have hsnd_c : ∀ (a : k) (x : DualNumber k), TrivSqZeroExt.snd ((algebraMap k (DualNumber k) a) * x) =
      a * TrivSqZeroExt.snd x := by
    intro a x
    rw [hinl, TrivSqZeroExt.snd_mul, TrivSqZeroExt.fst_inl, TrivSqZeroExt.snd_inl, smul_zero, _root_.add_zero, smul_eq_mul]
  have hsnd_int : ∀ (x : DualNumber k), TrivSqZeroExt.snd ((c₁ : DualNumber k) * x) = (c₁ : k) * TrivSqZeroExt.snd x := by
    intro x; rw [← map_intCast (algebraMap k (DualNumber k)) c₁, hsnd_c]

  obtain ⟨cv, hcv⟩ := WeierstrassCurve.exists_forall_coeff_nthSeries_sub_eq_sum_of_mul_maximalIdeal_eq_bot q k E₀

  have hFOε : ∀ (E' : WeierstrassCurve (DualNumber k)) (G' : FormalGroup (DualNumber k)),
      E'.map π = E₀ → G'.toPowerSeries = E'.formalGroupLawFixed →
      TrivSqZeroExt.snd (PowerSeries.coeff q (G'.nthSeries q)) =
        ∑ i, cv i * (![E'.a₁.snd, E'.a₂.snd, E'.a₃.snd, E'.a₄.snd, E'.a₆.snd] : Fin 5 → k) i := by
    intro E' G' hE' hG'
    obtain ⟨e1, e2, e3, e4, e6⟩ := WeierstrassCurve.ext_iff.mp hE'
    have key : ∀ (x : DualNumber k) (a : k), π x = a → x - TrivSqZeroExt.inl a ∈ maximalIdeal (DualNumber k) := by
      intro x a hx; rw [hmemε, TrivSqZeroExt.fst_sub, TrivSqZeroExt.fst_inl, ← hπapp, hx, sub_self]
    have e := hcv (DualNumber k) (maximalIdeal (DualNumber k)) hsqε le_rfl π hπsurj hkerε Eε E' hEεπ (by
        obtain ⟨f1, f2, f3, f4, f6⟩ := hEεa
        refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_
        · show Ideal.Quotient.mk _ E'.a₁ = Ideal.Quotient.mk _ Eε.a₁; rw [f1, Ideal.Quotient.eq]; exact key _ _ e1
        · show Ideal.Quotient.mk _ E'.a₂ = Ideal.Quotient.mk _ Eε.a₂; rw [f2, Ideal.Quotient.eq]; exact key _ _ e2
        · show Ideal.Quotient.mk _ E'.a₃ = Ideal.Quotient.mk _ Eε.a₃; rw [f3, Ideal.Quotient.eq]; exact key _ _ e3
        · show Ideal.Quotient.mk _ E'.a₄ = Ideal.Quotient.mk _ Eε.a₄; rw [f4, Ideal.Quotient.eq]; exact key _ _ e4
        · show Ideal.Quotient.mk _ E'.a₆ = Ideal.Quotient.mk _ Eε.a₆; rw [f6, Ideal.Quotient.eq]; exact key _ _ e6)
      Gε G' hGεser hG' (fun i => algebraMap k (DualNumber k) (cv i)) (fun i => hres (cv i))
    have e' := congrArg TrivSqZeroExt.snd e
    rw [TrivSqZeroExt.snd_sub, hcoefε, TrivSqZeroExt.snd_zero, sub_zero] at e'
    rw [e']
    obtain ⟨f1, f2, f3, f4, f6⟩ := hEεa
    simp only [TrivSqZeroExt.snd_add, hsnd_c, TrivSqZeroExt.snd_sub, f1, f2, f3, f4, f6, TrivSqZeroExt.snd_inl, sub_zero,
      Fin.sum_univ_five, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    try rfl

  have hcomp : LinearMap.range (H2Aux.tangentMap E₀) ≤ LinearMap.ker (H2Aux.functional cv) := by
    rintro _ ⟨m, rfl⟩
    rw [LinearMap.mem_ker, H2Aux.functional_apply]
    set E' := H2Aux.Cinf (m 0) (m 1) (m 2) (m 3) • Eε with hE'
    have hE'π : E'.map π = E₀ := by
      rw [hE', ← WeierstrassCurve.map_variableChange, hEεπ, hπ, H2Aux.Cinf_map_fst, one_smul]
    have hΔ' : IsUnit E'.Δ := by
      rw [hE', WeierstrassCurve.variableChange_Δ]
      refine IsUnit.mul (IsUnit.pow _ (Units.isUnit _)) ?_
      rw [hEε, WeierstrassCurve.map_Δ]; exact E₀.isUnit_Δ.map _
    obtain ⟨G', hG'⟩ := L2Aux.exists_law _ E' hΔ'
    have e := hFOε E' G' hE'π hG'
    rw [hF1 (DualNumber k) E' hΔ' G' hG', hE', WeierstrassCurve.hasseInvariant_variableChange, hHε, mul_zero, mul_zero,
      TrivSqZeroExt.snd_zero] at e
    have hsm := H2Aux.Cinf_smul E₀ (m 0) (m 1) (m 2) (m 3)
    rw [← hEε] at hsm
    rw [hsm] at e
    simp only [TrivSqZeroExt.snd_add, TrivSqZeroExt.snd_inl, TrivSqZeroExt.snd_inr, _root_.zero_add] at e
    rw [e, H2Aux.tangentMap_apply]
    all_goals (simp only [Fin.sum_univ_five, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; try rfl)

  obtain ⟨E₂, hE₂, hsnd₂⟩ := WeierstrassCurve.exists_map_fstHom_eq_and_snd_hasseInvariant_ne_zero q hq k E₀ hH0
  have hΔ₂ : IsUnit E₂.Δ := by
    rw [TrivSqZeroExt.isUnit_iff_isUnit_fst, ← hπapp, ← WeierstrassCurve.map_Δ, hE₂]; exact E₀.isUnit_Δ
  obtain ⟨G₂, hG₂⟩ := L2Aux.exists_law _ E₂ hΔ₂
  set v₂ : Fin 5 → k := ![E₂.a₁.snd, E₂.a₂.snd, E₂.a₃.snd, E₂.a₄.snd, E₂.a₆.snd] with hv₂
  have hlam₂ : H2Aux.functional cv v₂ ≠ 0 := by
    rw [H2Aux.functional_apply, hv₂, ← hFOε E₂ G₂ hE₂ hG₂, hF1 (DualNumber k) E₂ hΔ₂ G₂ hG₂, hsnd_int]
    exact mul_ne_zero hck hsnd₂

  have hci : ∃ i, cv i ≠ 0 := by
    by_contra h
    push_neg at h
    apply hlam₂
    rw [H2Aux.functional_apply]
    exact Finset.sum_eq_zero fun i _ => by rw [h i, zero_mul]
  obtain ⟨i₀, hi₀⟩ := hci

  choose t ht using fun i : Fin 5 => hresT (cv i)
  have htu : IsUnit (t i₀) := by
    by_contra hu
    have : t i₀ ∈ maximalIdeal T := (IsLocalRing.mem_maximalIdeal _).mpr hu
    rw [hmem, ht] at this; exact hi₀ this
  obtain ⟨tu, htu'⟩ := htu
  set d : T := ((tu⁻¹ : Tˣ) : T) * c with hd
  have hdI : d ∈ I := I.mul_mem_left _ hc
  set δ : Fin 5 → T := Pi.single i₀ d with hδ
  have hδI : ∀ i, δ i ∈ I := by
    intro i; rw [hδ]; by_cases h : i = i₀
    · subst h; rw [Pi.single_eq_same]; exact hdI
    · rw [Pi.single_eq_of_ne h]; exact I.zero_mem
  let E' : WeierstrassCurve T := ⟨E.a₁ + δ 0, E.a₂ + δ 1, E.a₃ + δ 2, E.a₄ + δ 3, E.a₆ + δ 4⟩
  have hEE' : E'.map (Ideal.Quotient.mk I) = E.map (Ideal.Quotient.mk I) := by
    have key : ∀ (x : T) (i : Fin 5), Ideal.Quotient.mk I (x + δ i) = Ideal.Quotient.mk I x := by
      intro x i; rw [Ideal.Quotient.eq, add_sub_cancel_left]; exact hδI i
    exact WeierstrassCurve.ext (key _ _) (key _ _) (key _ _) (key _ _) (key _ _)
  refine ⟨E', hEE', fun G G' hG hG' => ?_⟩
  rw [hcv T I hI hIm resT hresT hkerT E E' hE hEE' G G' hG hG' t ht]
  show t 0 * (E.a₁ + δ 0 - E.a₁) + t 1 * (E.a₂ + δ 1 - E.a₂) + t 2 * (E.a₃ + δ 2 - E.a₃) + t 3 * (E.a₄ + δ 3 - E.a₄) +
      t 4 * (E.a₆ + δ 4 - E.a₆) = c
  simp only [add_sub_cancel_left]
  have hsum : ∑ i, t i * δ i = c := by
    rw [Finset.sum_eq_single i₀, hδ, Pi.single_eq_same, hd, ← mul_assoc, ← htu', Units.mul_inv, one_mul]
    · intro j _ hj; rw [hδ, Pi.single_eq_of_ne hj, mul_zero]
    · intro h; exact absurd (Finset.mem_univ i₀) h
  rw [← hsum, Fin.sum_univ_five]
