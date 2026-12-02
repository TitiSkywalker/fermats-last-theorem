import Mathlib
import Definitions.Def_FormalGroup_NSeries
import Definitions.Def_FormalGroup_DrinfeldBasis
import Definitions.Def_FormalGroup_PointTransport
import Definitions.Def_WeierstrassCurve_FormalGroupLaw
import Definitions.Def_WeierstrassCurve_FormalGroup
import Theorems.Thm_WeierstrassCurve_exists_map_mk_eq_and_coeff_nthSeries_sub_eq_of_mul_maximalIdeal_eq_bot_of_prime
import Theorems.Thm_FormalGroup_exists_lawIso_of_coeff_nthSeries_eq_of_mul_maximalIdeal_eq_bot
import Theorems.Thm_FormalGroup_exists_lawIso_series_eq_of_isUnit_coeff_one
import Theorems.Thm_FormalGroup_LawIso_exists_symm_subst_eq_X
import Theorems.Thm_FormalGroup_LawHom_exists_comp_series_eq_subst
import Theorems.Thm_FormalGroup_LawHom_exists_isBaseChange_series_eq_map
import Theorems.Thm_FormalGroup_IsBaseChange_nthSeries_eq_map
import Theorems.Thm_WeierstrassCurve_formalW_map_and_formalGroupLawFixed_map
import Theorems.Thm_WeierstrassCurve_formalGroupLawFixed_comm_of_commRing
import Theorems.Thm_WeierstrassCurve_eq_zero_of_firstOrderVariableChange_eq_zero
import P2M.Util
namespace P2MW.S_WeierstrassCurve_exists_map_mk_eq_and_lawIso_of_lawIso_quotient_of_mul_maximalIdeal_eq_bot_of_prime
attribute [-instance] MvFormalGroup.instIsCommOfFormalGroup MvFormalGroup.instIsCommAddMv MvFormalGroup.End.instMonoid MvFormalGroup.End.instSemiring MvFormalGroup.End.instAddCommMonoid MvFormalGroup.Hom.instZero MvFormalGroup.Hom.instAdd MvFormalGroup.Hom.instAddCommMonoid MvFormalGroup.Hom.instNeg MvFormalGroup.End.instAddCommGroup MvFormalGroup.Hom.instAddCommGroup MvFormalGroup.End.instRing
attribute [-simp] ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ MvFormalGroup.e3_one MvFormalGroup.e3_zero MvFormalGroup.e3_two MvFormalGroup.e2_one MvFormalGroup.e2_zero FormalGroup.LawHom.ofMvHom_series MvFormalGroup.e1_apply FormalGroup.LawHom.toMvHom_toPowerSeries MvFormalGroup.mk.injEq MvFormalGroup.nthSeries_zero MvFormalGroup.Hom.mk.sizeOf_spec MvFormalGroup.Hom.mk.injEq MvFormalGroup.mk.sizeOf_spec MvFormalGroup.linearPartHom_apply MvFormalGroup.linearPart_zero MvFormalGroup.linearPart_X MvFormalGroup.End.toPowerSeries_mul MvFormalGroup.Hom.toPowerSeries_add MvFormalGroup.End.toPowerSeries_add MvFormalGroup.End.toPowerSeries_one MvFormalGroup.End.toPowerSeries_zero MvFormalGroup.Hom.toPowerSeries_zero MvFormalGroup.linearPartHom_natCast MvFormalGroup.Hom.toPowerSeries_zero' MvFormalGroup.End.toPowerSeries_natCast MvFormalGroup.Hom.toPowerSeries_sub MvFormalGroup.linearPartHom_intCast
attribute [-simp] MvFormalGroup.constantCoeff_negSeries MvFormalGroup.toPowerSeries_invHom MvFormalGroup.linearPartHom_neg MvFormalGroup.End.toPowerSeries_sub MvFormalGroup.End.toPowerSeries_neg MvFormalGroup.constantCoeff_invSeries MvFormalGroup.negApprox_zero MvFormalGroup.Hom.toPowerSeries_neg MvFormalGroup.Hom.toPowerSeries_neg'

set_option autoImplicit false

open FormalGroup IsLocalRing

namespace H2Aux

open TrivSqZeroExt

variable {k : Type} [Field k]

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
    (q : ℕ) [Fact q.Prime] (k : Type) [Field k] [CharP k q]
    (E₀ : WeierstrassCurve k) [E₀.IsElliptic] (hE₀ : E₀.formalGroup.IsDrinfeldBasisAdic ⊥ q 0 0)
    (T : Type) [CommRing T] [IsLocalRing T] (I : Ideal T) (hI : I * maximalIdeal T = ⊥) (hIm : I ≤ maximalIdeal T)
    (resT : T →+* k) (hresT : Function.Surjective resT) (hkerT : RingHom.ker resT = maximalIdeal T)

    (G : FormalGroup T) [G.IsComm] (hG : G.IsBaseChange resT E₀.formalGroup)
    (E₁ : WeierstrassCurve T) (hE₁ : E₁.map resT = E₀)
    (G₁ : FormalGroup T) [G₁.IsComm] (hG₁ : G₁.toPowerSeries = E₁.formalGroupLawFixed)

    (Gbar G₁bar : FormalGroup (T ⧸ I))
    (hGbar : G.IsBaseChange (Ideal.Quotient.mk I) Gbar) (hG₁bar : G₁.IsBaseChange (Ideal.Quotient.mk I) G₁bar)
    (ψbar : FormalGroup.LawIso G₁bar Gbar)
    (hψbar : ∀ m : ℕ, PowerSeries.coeff m ψbar.series - (if m = 1 then 1 else 0) ∈
      (maximalIdeal T).map (Ideal.Quotient.mk I)) :
    ∃ (E : WeierstrassCurve T) (_ : E.map (Ideal.Quotient.mk I) = E₁.map (Ideal.Quotient.mk I))
      (G' : FormalGroup T) (_ : G'.toPowerSeries = E.formalGroupLawFixed) (ψ : FormalGroup.LawIso G' G),
      ∀ m : ℕ, resT (PowerSeries.coeff m ψ.series) = if m = 1 then 1 else 0 := by
  classical
  have hmem : ∀ x : T, x ∈ maximalIdeal T ↔ resT x = 0 := fun x => by rw [← hkerT, RingHom.mem_ker]
  set πI : T →+* T ⧸ I := Ideal.Quotient.mk I with hπI
  have hπIsurj : Function.Surjective πI := Ideal.Quotient.mk_surjective
  have hkerI : ∀ x : T, πI x = 0 ↔ x ∈ I := fun x => by rw [hπI, Ideal.Quotient.eq_zero_iff_mem]

  set a : PowerSeries (T ⧸ I) := ψbar.series with ha
  have ha0 : PowerSeries.constantCoeff a = 0 := ψbar.constantCoeff_series
  choose sc hsc using fun m : ℕ => hπIsurj (PowerSeries.coeff m a)
  set s : PowerSeries T := PowerSeries.mk fun m => if m = 0 then 0 else sc m with hs
  have hs0 : PowerSeries.constantCoeff s = 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, hs, PowerSeries.coeff_mk, if_pos rfl]
  have hsmap : PowerSeries.map πI s = a := by
    ext m
    rw [PowerSeries.coeff_map, hs, PowerSeries.coeff_mk]
    by_cases hm : m = 0
    · subst hm; rw [if_pos rfl, map_zero, PowerSeries.coeff_zero_eq_constantCoeff_apply, ha0]
    · rw [if_neg hm, hsc]
  have hsm : ∀ m : ℕ, PowerSeries.coeff m s - (if m = 1 then 1 else 0) ∈ maximalIdeal T := by
    intro m
    have h1 : πI (PowerSeries.coeff m s - (if m = 1 then 1 else 0)) ∈ (maximalIdeal T).map πI := by
      rw [map_sub, ← PowerSeries.coeff_map, hsmap]
      convert hψbar m using 2
      split_ifs <;> simp
    obtain ⟨y, hy, hyx⟩ := (Ideal.mem_map_iff_of_surjective πI hπIsurj).mp h1
    have : PowerSeries.coeff m s - (if m = 1 then 1 else 0) - y ∈ I := by
      rw [← hkerI, map_sub, hyx, sub_self]
    have := (maximalIdeal T).add_mem (hIm this) hy
    rwa [sub_add_cancel] at this
  have hs1 : IsUnit (PowerSeries.coeff 1 s) := by
    by_contra hu
    have h1 : PowerSeries.coeff 1 s ∈ maximalIdeal T := (IsLocalRing.mem_maximalIdeal _).mpr hu
    have h2 := hsm 1
    rw [if_pos rfl] at h2
    have := (maximalIdeal T).sub_mem h1 h2
    rw [sub_sub_cancel] at this
    exact (maximalIdeal.isMaximal T).ne_top ((Ideal.eq_top_iff_one _).mpr this)
  set v : PowerSeries T := s.substInvOfIsUnit hs1 with hv
  have hv0 : PowerSeries.constantCoeff v = 0 := PowerSeries.constantCoeff_substInvOfIsUnit s hs1
  have hv1 : IsUnit (PowerSeries.coeff 1 v) := by
    rw [hv, PowerSeries.coeff_one_substInvOfIsUnit]; exact Units.isUnit _
  have hss : PowerSeries.HasSubst s := PowerSeries.HasSubst.of_constantCoeff_zero' hs0
  have hvs : PowerSeries.HasSubst v := PowerSeries.HasSubst.of_constantCoeff_zero' hv0
  have e_sv : PowerSeries.subst v s = PowerSeries.X := PowerSeries.subst_substInvOfIsUnit_right s hs0 hs1
  have e_vs : PowerSeries.subst s v = PowerSeries.X := PowerSeries.subst_substInvOfIsUnit_left s hs0 hs1

  have em : ∀ (S' : Type) [CommRing S'] (f : T →+* S') (p : PowerSeries T), MvPowerSeries.map f p = PowerSeries.map f p :=
    fun _ _ _ _ => rfl
  have hsres : PowerSeries.map resT s = PowerSeries.X := by
    ext m; rw [PowerSeries.coeff_map, PowerSeries.coeff_X]
    have := (hmem _).mp (hsm m); rw [map_sub, sub_eq_zero] at this
    rw [this]; split_ifs <;> simp
  have hmap_inv : ∀ (S' : Type) [CommRing S'] (f : T →+* S'),
      PowerSeries.subst (PowerSeries.map f s) (PowerSeries.map f v) = PowerSeries.X ∧
      PowerSeries.subst (PowerSeries.map f v) (PowerSeries.map f s) = PowerSeries.X := by
    intro S' _ f
    constructor
    · have := congrArg (PowerSeries.map f) e_vs
      rw [PowerSeries.map_X, ← em, PowerSeries.map_subst hss] at this
      try simp only [em] at this
      exact this
    · have := congrArg (PowerSeries.map f) e_sv
      rw [PowerSeries.map_X, ← em, PowerSeries.map_subst hvs] at this
      try simp only [em] at this
      exact this
  have hvres : PowerSeries.map resT v = PowerSeries.X := by
    have := (hmap_inv k resT).1
    rwa [hsres, PowerSeries.X_subst] at this

  obtain ⟨X, ⟨ξ, hξ⟩, hXc, -⟩ := FormalGroup.exists_lawIso_series_eq_of_isUnit_coeff_one G v hv0 hv1
  haveI : X.IsComm := hXc inferInstance
  obtain ⟨ξ', hξ1, hξ2⟩ := FormalGroup.LawIso.exists_symm_subst_eq_X ξ
  rw [hξ] at hξ1 hξ2
  have hξ's : ξ'.series = s := by
    have hξ's0 : PowerSeries.HasSubst ξ'.series := PowerSeries.HasSubst.of_constantCoeff_zero' ξ'.constantCoeff_series
    calc ξ'.series = PowerSeries.subst ξ'.series PowerSeries.X := (PowerSeries.subst_X hξ's0).symm
      _ = PowerSeries.subst ξ'.series (PowerSeries.subst v s) := by rw [e_sv]
      _ = PowerSeries.subst (PowerSeries.subst ξ'.series v) s := PowerSeries.subst_comp_subst_apply hvs hξ's0 s
      _ = s := by rw [hξ2, PowerSeries.X_subst]

  set Xbar : FormalGroup (T ⧸ I) := X.map πI with hXbar
  have hXbc : X.IsBaseChange πI Xbar := by
    show Xbar.toPowerSeries = MvPowerSeries.map πI X.toPowerSeries; rw [hXbar, FormalGroup.map_toPowerSeries]
  obtain ⟨ξb, hξb⟩ := FormalGroup.LawHom.exists_isBaseChange_series_eq_map πI ξ.toLawHom Gbar Xbar hGbar hXbc
  rw [show ξ.toLawHom.series = v from hξ] at hξb
  have hξb1 : IsUnit (PowerSeries.coeff 1 ξb.series) := by
    rw [hξb, PowerSeries.coeff_map]; exact hv1.map _
  obtain ⟨ψb', hp1, hp2⟩ := FormalGroup.LawIso.exists_symm_subst_eq_X ψbar
  have hab : PowerSeries.map πI s = a := hsmap
  have hvb : PowerSeries.subst a (PowerSeries.map πI v) = PowerSeries.X := by rw [← hab]; exact (hmap_inv _ πI).1
  have hp's : ψb'.series = PowerSeries.map πI v := by
    have hp0 : PowerSeries.HasSubst ψb'.series := PowerSeries.HasSubst.of_constantCoeff_zero' ψb'.constantCoeff_series
    have ha0' : PowerSeries.HasSubst a := PowerSeries.HasSubst.of_constantCoeff_zero' ha0
    symm
    calc PowerSeries.map πI v = PowerSeries.subst (PowerSeries.subst ψb'.series a) (PowerSeries.map πI v) := by
          rw [hp2, PowerSeries.X_subst]
      _ = PowerSeries.subst ψb'.series (PowerSeries.subst a (PowerSeries.map πI v)) :=
          (PowerSeries.subst_comp_subst_apply ha0' hp0 _).symm
      _ = ψb'.series := by rw [hvb, PowerSeries.subst_X hp0]
  have hvb0 : PowerSeries.constantCoeff (PowerSeries.map πI v) = 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply,
      hv0, map_zero]
  have hvb1 : IsUnit (PowerSeries.coeff 1 (PowerSeries.map πI v)) := by rw [PowerSeries.coeff_map]; exact hv1.map _
  obtain ⟨Y, -, -, hYu⟩ := FormalGroup.exists_lawIso_series_eq_of_isUnit_coeff_one Gbar (PowerSeries.map πI v) hvb0 hvb1
  have hX1 : Xbar = Y := hYu Xbar ⟨⟨ξb, hξb1⟩, hξb⟩
  have hG1Y : G₁bar = Y := hYu G₁bar ⟨ψb', hp's⟩
  have hXG₁ : MvPowerSeries.map πI X.toPowerSeries = MvPowerSeries.map πI G₁.toPowerSeries := by
    have e1 : Xbar.toPowerSeries = G₁bar.toPowerSeries := by rw [hX1, hG1Y]
    rw [hXbar, FormalGroup.map_toPowerSeries] at e1
    rw [e1]; exact hG₁bar
  have hq_bc : ∀ n : ℕ, PowerSeries.coeff n (X.nthSeries q) - PowerSeries.coeff n (G₁.nthSeries q) ∈ I := by
    intro n
    rw [← hkerI, map_sub, ← PowerSeries.coeff_map, ← PowerSeries.coeff_map,
      ← FormalGroup.IsBaseChange.nthSeries_eq_map X πI Xbar hXbc q,
      ← FormalGroup.IsBaseChange.nthSeries_eq_map G₁ πI G₁bar hG₁bar q, hX1, hG1Y, sub_self]

  obtain ⟨E, hEE₁, hL1⟩ := WeierstrassCurve.exists_map_mk_eq_and_coeff_nthSeries_sub_eq_of_mul_maximalIdeal_eq_bot_of_prime q k E₀
    hE₀ T I hI hIm resT hresT hkerT E₁ hE₁ _ (hq_bc q)
  obtain ⟨d1, d2, d3, d4, d6⟩ := WeierstrassCurve.ext_iff.mp hEE₁
  obtain ⟨r1, r2, r3, r4, r6⟩ := WeierstrassCurve.ext_iff.mp hE₁
  have hqI : ∀ x y : T, Ideal.Quotient.mk I x = Ideal.Quotient.mk I y → x - y ∈ I := fun x y h => (Ideal.Quotient.eq).mp h
  have hEres : E.map resT = E₀ := by
    have key : ∀ x y : T, x - y ∈ I → resT x = resT y := by
      intro x y h; rw [← sub_eq_zero, ← map_sub, ← hmem]; exact hIm h
    refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_
    · show resT E.a₁ = E₀.a₁; rw [key _ _ (hqI _ _ d1)]; exact r1
    · show resT E.a₂ = E₀.a₂; rw [key _ _ (hqI _ _ d2)]; exact r2
    · show resT E.a₃ = E₀.a₃; rw [key _ _ (hqI _ _ d3)]; exact r3
    · show resT E.a₄ = E₀.a₄; rw [key _ _ (hqI _ _ d4)]; exact r4
    · show resT E.a₆ = E₀.a₆; rw [key _ _ (hqI _ _ d6)]; exact r6
  have hEΔ : IsUnit E.Δ := by
    by_contra hu
    have hm : E.Δ ∈ maximalIdeal T := (IsLocalRing.mem_maximalIdeal _).mpr hu
    rw [hmem, ← WeierstrassCurve.map_Δ, hEres] at hm
    exact E₀.isUnit_Δ.ne_zero hm
  obtain ⟨G', hG'⟩ := L2Aux.exists_law T E hEΔ
  haveI : G'.IsComm := ⟨by rw [hG']; exact WeierstrassCurve.formalGroupLawFixed_comm_of_commRing E⟩
  have hG'bc : G'.IsBaseChange resT E₀.formalGroup := by
    show E₀.formalGroup.toPowerSeries = MvPowerSeries.map resT G'.toPowerSeries
    rw [hG', ← (WeierstrassCurve.formalW_map_and_formalGroupLawFixed_map E resT).2, hEres]; rfl
  have hcq : PowerSeries.coeff q (G'.nthSeries q) = PowerSeries.coeff q (X.nthSeries q) := by
    have := hL1 G₁ G' hG₁ hG'; rw [sub_eq_iff_eq_add] at this; rw [this]; ring
  have hGG' : ∀ n : Fin 2 →₀ ℕ, MvPowerSeries.coeff n G'.toPowerSeries - MvPowerSeries.coeff n X.toPowerSeries ∈ I := by
    intro n
    rw [← hkerI, map_sub, ← MvPowerSeries.coeff_map, ← MvPowerSeries.coeff_map, hXG₁, hG', hG₁,
      ← (WeierstrassCurve.formalW_map_and_formalGroupLawFixed_map E πI).2,
      ← (WeierstrassCurve.formalW_map_and_formalGroupLawFixed_map E₁ πI).2, hEE₁, sub_self]

  obtain ⟨ψ₁, hψ₁⟩ := FormalGroup.exists_lawIso_of_coeff_nthSeries_eq_of_mul_maximalIdeal_eq_bot q k E₀.formalGroup hE₀ T I hI
    hIm resT hresT hkerT G' X hG'bc hGG' hcq
  obtain ⟨κ, hκs, hκ1⟩ := FormalGroup.LawHom.exists_comp_series_eq_subst ψ₁.toLawHom ξ'.toLawHom
  have hκu : IsUnit (PowerSeries.coeff 1 κ.series) := by
    rw [hκ1]; exact IsUnit.mul ξ'.isUnit_coeff_one ψ₁.isUnit_coeff_one
  have hψ₁res : PowerSeries.map resT ψ₁.series = PowerSeries.X := by
    ext m; rw [PowerSeries.coeff_map, PowerSeries.coeff_X]
    have := (hmem _).mp (hIm (hψ₁ m)); rw [map_sub, sub_eq_zero] at this
    rw [this]; split_ifs <;> simp
  refine ⟨E, hEE₁, G', hG', ⟨κ, hκu⟩, fun m => ?_⟩
  show resT (PowerSeries.coeff m κ.series) = _
  have hfin : PowerSeries.map resT κ.series = PowerSeries.X := by
    rw [hκs, show ψ₁.toLawHom.series = ψ₁.series from rfl, show ξ'.toLawHom.series = ξ'.series from rfl, ← em,
      PowerSeries.map_subst (PowerSeries.HasSubst.of_constantCoeff_zero' ψ₁.constantCoeff_series)]
    try simp only [em]
    rw [hψ₁res, hξ's, hsres, PowerSeries.X_subst]
  rw [← PowerSeries.coeff_map, hfin, PowerSeries.coeff_X]
