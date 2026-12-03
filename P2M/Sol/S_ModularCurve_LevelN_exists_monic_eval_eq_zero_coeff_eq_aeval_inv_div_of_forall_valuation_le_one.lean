import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_ModularCurve_LevelNFunctionField
import Definitions.Def_ModularCurve_JqCoeff
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_ModularCurve_LevelN_exists_monic_eval_eq_zero_coeff_eq_aeval_inv_div_of_forall_valuation_le_one

set_option autoImplicit false

open scoped MatrixGroups IntermediateField
open Polynomial

namespace N3Prep

open Polynomial

section Val

variable {k L Γ₀ : Type*} [Field k] [Field L] [Algebra k L]
  [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation L Γ₀)

theorem val_aeval_le_one (hk : ∀ a : k, v (algebraMap k L a) ≤ 1) {T : L} (hT : v T ≤ 1)
    (p : k[X]) : v (aeval T p) ≤ 1 := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add]; exact (v.map_add _ _).trans (max_le hp hq)
  | monomial n a =>
    rw [aeval_monomial, map_mul, map_pow]
    exact mul_le_one' (hk a) (pow_le_one' hT n)

theorem val_aeval_eq_one (hk : ∀ a : k, v (algebraMap k L a) ≤ 1)
    (hk1 : ∀ a : k, a ≠ 0 → v (algebraMap k L a) = 1) {T : L} (hT : v T < 1)
    {p : k[X]} (hp : p.coeff 0 ≠ 0) : v (aeval T p) = 1 := by
  have hdecomp : aeval T p = algebraMap k L (p.coeff 0) + T * aeval T p.divX := by
    conv_lhs => rw [← Polynomial.divX_mul_X_add p]
    rw [map_add, map_mul, aeval_X, aeval_C, mul_comm, add_comm]
  rw [hdecomp, Valuation.map_add_eq_of_lt_left]
  · exact hk1 _ hp
  · rw [hk1 _ hp, map_mul]
    exact mul_lt_one_of_lt_of_le hT (val_aeval_le_one v hk hT.le _)

theorem val_aeval_lt_one (hk : ∀ a : k, v (algebraMap k L a) ≤ 1) {T : L} (hT : v T < 1)
    {r : k[X]} (hr : r.coeff 0 = 0) : v (aeval T r) < 1 := by
  have hdecomp : aeval T r = T * aeval T r.divX := by
    conv_lhs => rw [← Polynomial.divX_mul_X_add r]
    rw [hr, map_zero, add_zero, map_mul, aeval_X, mul_comm]
  rw [hdecomp, map_mul]
  exact mul_lt_one_of_lt_of_le hT (val_aeval_le_one v hk hT.le _)

end Val

section Reduce

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

theorem exists_aeval_div_aeval_eq (t : K) (ht : t ≠ 0) :
    ∀ (n : ℕ) (p r : k[X]), r.natDegree ≤ n →
      ∃ p' r' : k[X], aeval t p / aeval t r = aeval t p' / aeval t r' ∧
        (r' = 0 ∨ p'.coeff 0 ≠ 0 ∨ r'.coeff 0 ≠ 0) := by
  intro n
  induction n with
  | zero =>
    intro p r hr
    refine ⟨p, r, rfl, ?_⟩
    by_cases h0 : r.coeff 0 = 0
    · left
      rw [Polynomial.eq_C_of_natDegree_le_zero hr, h0, map_zero]
    · exact Or.inr (Or.inr h0)
  | succ n ih =>
    intro p r hr
    by_cases hp0 : p.coeff 0 = 0
    · by_cases hr0 : r.coeff 0 = 0
      ·
        have hp' : aeval t p = t * aeval t p.divX := by
          conv_lhs => rw [← Polynomial.divX_mul_X_add p]
          rw [hp0, map_zero, add_zero, map_mul, aeval_X, mul_comm]
        have hr' : aeval t r = t * aeval t r.divX := by
          conv_lhs => rw [← Polynomial.divX_mul_X_add r]
          rw [hr0, map_zero, add_zero, map_mul, aeval_X, mul_comm]
        have hdeg : r.divX.natDegree ≤ n := by
          rw [Polynomial.natDegree_divX_eq_natDegree_tsub_one]; omega
        obtain ⟨p', r', h, h'⟩ := ih p.divX r.divX hdeg
        refine ⟨p', r', ?_, h'⟩
        rw [hp', hr', mul_div_mul_left _ _ ht, h]
      · exact ⟨p, r, rfl, Or.inr (Or.inr hr0)⟩
    · exact ⟨p, r, rfl, Or.inr (Or.inl hp0)⟩

end Reduce

end N3Prep

theorem valinf_draft (M : ℕ) [NeZero M]
    (K : Type*) [Field K] [Algebra ℂ K] [Algebra (ModularCurve.LevelN.ring M) K]
    [IsScalarTower ℂ (ModularCurve.LevelN.ring M) K] [IsFractionRing (ModularCurve.LevelN.ring M) K]
    (E : K →ₐ[ℂ] LaurentSeries ℂ)
    (hEj : E (algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M)) =
      ModularCurve.qExpand ℂ M (ModularCurve.jqModC ℂ))
    (c : K) (hc : c ∈ ℂ⟮algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M)⟯)
    (hpole : Valued.v (E c) ≤ 1) :
    ∃ p q : ℂ[X], q.coeff 0 ≠ 0 ∧
      c = aeval (algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M))⁻¹ p /
        aeval (algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M))⁻¹ q := by
  set jK := algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M) with hjK

  have hcoeff : (E jK).coeff (-(M : ℤ)) = 1 := by
    rw [hEj, show (-(M : ℤ)) = (M : ℤ) * (-1) by ring, ModularCurve.qExpand_coeff_mul,
      ModularCurve.jqModC]
    have h : ((HahnSeries.single (-1 : ℤ)) (1 : ℂ) *
        HahnSeries.ofPowerSeries ℤ ℂ (ModularCurve.jNum.map (Int.castRingHom ℂ))).coeff (0 + (-1)) = 1 := by
      rw [HahnSeries.coeff_single_mul_add, one_mul, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl,
        HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_map,
        PowerSeries.coeff_zero_eq_constantCoeff_apply, ModularCurve.constantCoeff_jNum, map_one]
    simpa using h
  have hvj : 1 < Valued.v (E jK) := by
    by_contra h
    push Not at h
    have h' : Valued.v (E jK) ≤ WithZero.exp (-(0 : ℤ)) := by simpa using h
    have := (LaurentSeries.valuation_le_iff_coeff_lt_eq_zero ℂ).mp h' (-(M : ℤ))
      (by have := NeZero.ne M; omega)
    rw [hcoeff] at this
    exact one_ne_zero this
  have hjK0 : jK ≠ 0 := by
    intro h0; rw [h0, map_zero, map_zero] at hvj; exact not_lt_of_ge zero_le_one hvj
  have hvT : Valued.v (E jK⁻¹) < 1 := by
    rw [map_inv₀, map_inv₀]; exact inv_lt_one_of_one_lt₀ hvj

  have hk : ∀ a : ℂ, Valued.v (algebraMap ℂ (LaurentSeries ℂ) a) ≤ 1 := by
    intro a
    rw [LaurentSeries.val_le_one_iff_eq_coe]
    exact ⟨PowerSeries.C a, by rw [HahnSeries.ofPowerSeries_C, LaurentSeries.algebraMap_apply]⟩
  have hk1 : ∀ a : ℂ, a ≠ 0 → Valued.v (algebraMap ℂ (LaurentSeries ℂ) a) = 1 := by
    intro a ha
    apply le_antisymm (hk a)
    have h := hk a⁻¹
    rw [map_inv₀, map_inv₀] at h
    have hpos : 0 < Valued.v (algebraMap ℂ (LaurentSeries ℂ) a) := by
      rw [Valuation.pos_iff]; exact (_root_.map_ne_zero _).mpr ha
    exact (inv_le_one₀ hpos).mp h

  have hc' : c ∈ ℂ⟮jK⁻¹⟯ := by
    have hle : ℂ⟮jK⟯ ≤ ℂ⟮jK⁻¹⟯ := by
      rw [IntermediateField.adjoin_simple_le_iff]
      have := inv_mem (IntermediateField.mem_adjoin_simple_self ℂ jK⁻¹)
      rwa [inv_inv] at this
    exact hle hc
  obtain ⟨p₀, r₀, hc₀⟩ := (IntermediateField.mem_adjoin_simple_iff ℂ c).mp hc'

  obtain ⟨p, r, hpr, hcase⟩ :=
    N3Prep.exists_aeval_div_aeval_eq jK⁻¹ (inv_ne_zero hjK0) r₀.natDegree p₀ r₀ le_rfl
  rw [hpr] at hc₀

  rcases hcase with hr | hp | hr
  ·
    refine ⟨0, 1, by simp, ?_⟩
    rw [hc₀, hr]; simp
  · by_cases hr0 : r.coeff 0 = 0
    ·
      by_cases hrz : aeval jK⁻¹ r = 0
      · refine ⟨0, 1, by simp, ?_⟩
        rw [hc₀, hrz]; simp
      · exfalso
        have hEc : E c = aeval (E jK⁻¹) p / aeval (E jK⁻¹) r := by
          rw [hc₀, map_div₀, Polynomial.aeval_algHom_apply, Polynomial.aeval_algHom_apply]
        have h1 : Valued.v (aeval (E jK⁻¹) p) = 1 := N3Prep.val_aeval_eq_one _ hk hk1 hvT hp
        have h2 : Valued.v (aeval (E jK⁻¹) r) < 1 := N3Prep.val_aeval_lt_one _ hk hvT hr0
        have h3 : Valued.v (aeval (E jK⁻¹) r) ≠ 0 := by
          rw [Valuation.ne_zero_iff, Polynomial.aeval_algHom_apply]
          exact (_root_.map_ne_zero E).mpr hrz
        have : 1 < Valued.v (E c) := by
          rw [hEc, map_div₀, h1, one_div]
          exact (one_lt_inv₀ (zero_lt_iff.mpr h3)).mpr h2
        exact not_lt_of_ge hpole this
    · exact ⟨p, r, hr0, hc₀⟩
  · exact ⟨p, r, hr, hc₀⟩

theorem N3Prep.exists_monic_eval_eq_zero_coeff_mem_fixedField
    {F K L : Type*} [Field F] [Field K] [Algebra F K] [Field L] [Algebra F L]
    (H : Subgroup (K ≃ₐ[F] K)) [Finite H] (z : K) (E : K →ₐ[F] L) (S : Subring L)
    (hS : ∀ h : H, E ((h : K ≃ₐ[F] K) z) ∈ S) :
    ∃ P : K[X], P.Monic ∧ P.eval z = 0 ∧
      (∀ i, P.coeff i ∈ IntermediateField.fixedField H) ∧ ∀ i, E (P.coeff i) ∈ S := by
  classical
  haveI : Fintype H := Fintype.ofFinite H
  refine ⟨∏ h : H, (X - C ((h : K ≃ₐ[F] K) z)), ?_, ?_, ?_, ?_⟩
  · exact monic_prod_of_monic _ _ fun h _ => monic_X_sub_C _
  · rw [eval_prod]
    apply Finset.prod_eq_zero (Finset.mem_univ (1 : H))
    simp
  · intro i
    rw [IntermediateField.mem_fixedField_iff]
    intro g hg
    have hmap : (∏ h : H, (X - C ((h : K ≃ₐ[F] K) z))).map (g : K →+* K) =
        ∏ h : H, (X - C ((h : K ≃ₐ[F] K) z)) := by
      rw [Polynomial.map_prod]
      simp only [Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C, RingHom.coe_coe]
      exact Fintype.prod_bijective (fun h : H => (⟨g, hg⟩ : H) * h) (Group.mulLeft_bijective _)
        _ _ fun h => rfl
    have := congrArg (fun P : K[X] => P.coeff i) hmap
    simpa only [Polynomial.coeff_map, RingHom.coe_coe] using this
  · intro i
    set Q : S[X] := ∏ h : H, (X - C (⟨E ((h : K ≃ₐ[F] K) z), hS h⟩ : S)) with hQ
    have hmapE : (∏ h : H, (X - C ((h : K ≃ₐ[F] K) z))).map (E : K →+* L) = Q.map S.subtype := by
      rw [hQ, Polynomial.map_prod, Polynomial.map_prod]
      simp only [Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C, RingHom.coe_coe,
        Subring.subtype_apply]
    have h1 : E ((∏ h : H, (X - C ((h : K ≃ₐ[F] K) z))).coeff i) = (Q.map S.subtype).coeff i := by
      rw [← hmapE, Polynomial.coeff_map, RingHom.coe_coe]
    rw [h1, Polynomial.coeff_map]
    exact (Q.coeff i).2

theorem solution
    (M : ℕ) [NeZero M]
    (K : Type*) [Field K] [Algebra ℂ K] [Algebra (ModularCurve.LevelN.ring M) K]
    [IsScalarTower ℂ (ModularCurve.LevelN.ring M) K]
    [IsFractionRing (ModularCurve.LevelN.ring M) K]
    (σ : SL(2, ℤ) →* (K ≃ₐ[ℂ] K))
    (hker : σ.ker = CongruenceSubgroup.Gamma M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ)))
    (hfixed : IntermediateField.fixedField σ.range =
      IntermediateField.adjoin ℂ
        ({algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M)} : Set K))
    (E : K →ₐ[ℂ] LaurentSeries ℂ)
    (hEj : E (algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M)) =
      ModularCurve.qExpand ℂ M (ModularCurve.jqModC ℂ))
    (z : K) (hz : ∀ γ : SL(2, ℤ), Valued.v (E (σ γ z)) ≤ 1) :
    ∃ P : K[X], P.Monic ∧ P.eval z = 0 ∧
      ∀ i : ℕ, ∃ p q : ℂ[X], q.coeff 0 ≠ 0 ∧
        P.coeff i =
          aeval (algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M))⁻¹ p /
            aeval (algebraMap (ModularCurve.LevelN.ring M) K (ModularCurve.LevelN.jGen M))⁻¹ q := by
  classical

  haveI : σ.ker.FiniteIndex := by
    rw [hker]; exact Subgroup.finiteIndex_of_le le_sup_left
  haveI : Finite σ.range :=
    Finite.of_equiv _ (QuotientGroup.quotientKerEquivRange σ).toEquiv
  obtain ⟨P, hPm, hPz, hPfix, hPint⟩ :=
    N3Prep.exists_monic_eval_eq_zero_coeff_mem_fixedField σ.range z E
      (Valued.v (R := LaurentSeries ℂ)).integer (by
        rintro ⟨h, γ, rfl⟩
        exact (Valuation.mem_integer_iff _ _).mpr (hz γ))
  refine ⟨P, hPm, hPz, fun i => ?_⟩
  exact valinf_draft M K E hEj (P.coeff i) (hfixed ▸ hPfix i)
    ((Valuation.mem_integer_iff _ _).mp (hPint i))
