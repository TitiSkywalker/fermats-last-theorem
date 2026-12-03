import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_ModularCurve_UVCrossingModel
import Definitions.Def_ModularCurve_UVCrossingGaussOrder
import Definitions.Def_ModularCurve_UVCrossingDominantIndices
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
namespace P2MW.S_ModularCurve_UVCrossingModel_sSup_dominantIndices_eq_neg_of_sub_mul_V_pow_mem

set_option autoImplicit false

universe u

namespace AnnulusGT

open ModularCurve ModularCurve.UVCrossingModel IsLocalRing

variable {W : Type*} [CommRing W]

theorem coeff_X_mul_X_mul_single (G : MvPowerSeries (Fin 2) W) (s : Fin 2) (j : ℕ) :
    MvPowerSeries.coeff (Finsupp.single s j)
      ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 * G) = 0 := by
  classical
  have hXX : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 =
      MvPowerSeries.monomial (Finsupp.single 0 1 + Finsupp.single 1 1) 1 := by
    rw [MvPowerSeries.X, MvPowerSeries.X, MvPowerSeries.monomial_mul_monomial, one_mul]
  rw [hXX, MvPowerSeries.coeff_monomial_mul, if_neg]
  intro h
  fin_cases s
  · have := h 1
    simp at this
  · have := h 0
    simp at this

theorem coeff_axis_of_congr (π ϖ : W) (e : ℕ) (he : 1 ≤ e) (hπ : π = ϖ ^ e) (s s' : Fin 2) (hss' : s ≠ s')
    (F G : MvPowerSeries (Fin 2) W) (n : ℕ)
    (h : mk π F - mk π G * mk π (MvPowerSeries.X s) ^ n ∈
      Ideal.span {mk π (MvPowerSeries.C ϖ), mk π (MvPowerSeries.X s')}) (j : ℕ) :
    ∃ z : W, MvPowerSeries.coeff (Finsupp.single s j) F =
      (if n ≤ j then MvPowerSeries.coeff (Finsupp.single s (j - n)) G else 0) + ϖ * z := by
  classical
  obtain ⟨r, t, hrt⟩ := Ideal.mem_span_pair.mp h
  obtain ⟨Rr, rfl⟩ := mk_surjective π r
  obtain ⟨T, rfl⟩ := mk_surjective π t
  have hmem : F - G * MvPowerSeries.X s ^ n - (Rr * MvPowerSeries.C ϖ + T * MvPowerSeries.X s') ∈
      uvCrossingIdeal W π := by
    rw [← Ideal.Quotient.eq]
    change mk π _ = mk π _
    rw [map_sub, map_mul, map_pow, map_add, map_mul, map_mul, hrt]
  rw [Ideal.mem_span_singleton'] at hmem
  obtain ⟨Q, hQ⟩ := hmem
  have hc := congrArg (MvPowerSeries.coeff (Finsupp.single s j)) hQ
  rw [mul_comm, sub_mul, map_sub, coeff_X_mul_X_mul_single, MvPowerSeries.coeff_C_mul, zero_sub,
    map_sub, map_sub, map_add, MvPowerSeries.coeff_mul_C, MvPowerSeries.X_pow_eq,
    MvPowerSeries.coeff_mul_monomial, MvPowerSeries.X, MvPowerSeries.coeff_mul_monomial] at hc
  have hle : Finsupp.single s n ≤ Finsupp.single s j ↔ n ≤ j := by
    constructor
    · intro h'
      simpa using h' s
    · intro h' i
      by_cases hi : s = i
      · subst hi; simpa using h'
      · simp [hi]
  have hsub : Finsupp.single s j - Finsupp.single s n = Finsupp.single s (j - n) := by
    ext i
    simp only [Finsupp.tsub_apply, Finsupp.single_apply]
    split_ifs <;> simp
  have hle' : ¬ Finsupp.single s' 1 ≤ Finsupp.single s j := by
    intro h'
    have := h' s'
    simp [hss'] at this
  rw [if_neg hle', add_zero, hsub, mul_one] at hc
  simp only [hle] at hc
  have hπ' : π = ϖ * ϖ ^ (e - 1) := by rw [hπ, ← pow_succ', Nat.sub_add_cancel he]
  rw [hπ'] at hc
  exact ⟨MvPowerSeries.coeff (Finsupp.single s j) Rr - ϖ ^ (e - 1) * MvPowerSeries.coeff (Finsupp.single s j) Q,
    by linear_combination -hc⟩

theorem constantCoeff_mul_eq_of_isUnit_mk (π : W) (G : MvPowerSeries (Fin 2) W) (hG : IsUnit (mk π G)) :
    ∃ D Q : MvPowerSeries (Fin 2) W,
      MvPowerSeries.constantCoeff G * MvPowerSeries.constantCoeff D = 1 - π * MvPowerSeries.constantCoeff Q := by
  obtain ⟨δ, hδ⟩ := hG.exists_right_inv
  obtain ⟨D, rfl⟩ := mk_surjective π δ
  have hmem : G * D - 1 ∈ uvCrossingIdeal W π := by
    rw [← Ideal.Quotient.eq]
    change mk π _ = mk π _
    rw [map_mul, map_one, hδ]
  rw [Ideal.mem_span_singleton'] at hmem
  obtain ⟨Q, hQ⟩ := hmem
  have hc := congrArg MvPowerSeries.constantCoeff hQ
  simp only [map_mul, map_sub, map_one, MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_C,
    mul_zero, zero_sub] at hc
  exact ⟨D, Q, by linear_combination -hc⟩

section DVR

variable {W : Type*} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

theorem one_le_addVal_of_eq_mul {ϖ : W} (hϖ : Irreducible ϖ) {c z : W} (h : c = ϖ * z) :
    1 ≤ IsDiscreteValuationRing.addVal W c := by
  rw [h, IsDiscreteValuationRing.addVal_mul, IsDiscreteValuationRing.addVal_uniformizer hϖ]
  exact le_self_add

theorem addVal_eq_zero_of_isUnit {ϖ : W} (hϖ : Irreducible ϖ) {c : W} (hc : IsUnit c) :
    IsDiscreteValuationRing.addVal W c = 0 := by
  obtain ⟨u, rfl⟩ := hc
  have := IsDiscreteValuationRing.addVal_def (u : W) u hϖ 0 (by simp)
  simpa using this

theorem isUnit_add_mul {ϖ : W} (hϖ : Irreducible ϖ) {g z : W} (hg : IsUnit g) : IsUnit (g + ϖ * z) := by
  by_contra h
  have h1 : g + ϖ * z ∈ maximalIdeal W := (mem_maximalIdeal _).mpr h
  have h2 : ϖ * z ∈ maximalIdeal W := Ideal.mul_mem_right _ _ ((mem_maximalIdeal _).mpr hϖ.not_isUnit)
  have h3 : g ∈ maximalIdeal W := by simpa using sub_mem h1 h2
  exact (mem_maximalIdeal _).mp h3 hg

theorem isUnit_constantCoeff_of_isUnit_mk {ϖ : W} (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (G : MvPowerSeries (Fin 2) W) (hG : IsUnit (mk (ϖ ^ e) G)) : IsUnit (MvPowerSeries.constantCoeff G) := by
  obtain ⟨D, Q, hGD⟩ := constantCoeff_mul_eq_of_isUnit_mk (ϖ ^ e) G hG
  have hu : IsUnit (1 - ϖ ^ e * MvPowerSeries.constantCoeff Q) := by
    apply isUnit_one_sub_self_of_mem_nonunits
    rw [← Nat.sub_add_cancel he, pow_succ', mul_assoc]
    exact mul_mem_nonunits_left hϖ.not_isUnit
  rw [← hGD] at hu
  exact isUnit_of_mul_isUnit_left hu

theorem addVal_coeff_axis {ϖ : W} (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (s s' : Fin 2) (hss' : s ≠ s')
    (F G : MvPowerSeries (Fin 2) W) (hG : IsUnit (mk (ϖ ^ e) G)) (n : ℕ)
    (h : mk (ϖ ^ e) F - mk (ϖ ^ e) G * mk (ϖ ^ e) (MvPowerSeries.X s) ^ n ∈
      Ideal.span {mk (ϖ ^ e) (MvPowerSeries.C ϖ), mk (ϖ ^ e) (MvPowerSeries.X s')}) :
    (∀ j, j < n → 1 ≤ IsDiscreteValuationRing.addVal W (MvPowerSeries.coeff (Finsupp.single s j) F)) ∧
      IsDiscreteValuationRing.addVal W (MvPowerSeries.coeff (Finsupp.single s n) F) = 0 := by
  constructor
  · intro j hj
    obtain ⟨z, hz⟩ := coeff_axis_of_congr (ϖ ^ e) ϖ e he rfl s s' hss' F G n h j
    rw [if_neg (by omega), zero_add] at hz
    exact one_le_addVal_of_eq_mul hϖ hz
  · obtain ⟨z, hz⟩ := coeff_axis_of_congr (ϖ ^ e) ϖ e he rfl s s' hss' F G n h n
    rw [if_pos le_rfl, Nat.sub_self, Finsupp.single_zero, MvPowerSeries.coeff_zero_eq_constantCoeff_apply] at hz
    rw [hz]
    exact addVal_eq_zero_of_isUnit hϖ (isUnit_add_mul hϖ (isUnit_constantCoeff_of_isUnit_mk hϖ e he G hG))

theorem sSup_dominantIndices_eq_neg [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e))
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (γ : UVCrossingModel W (ϖ ^ e)) (hγ : IsUnit γ) (n : ℕ)
    (hxγ : x - γ * V (ϖ ^ e) ^ n ∈ Ideal.span {const (ϖ ^ e) ϖ, U (ϖ ^ e)}) :
    gaussOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ e) (q * e) (q * e) x = 0 ∧
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) ab)
        = -(n : ℤ) := by
  classical
  obtain ⟨G, rfl⟩ := mk_surjective (ϖ ^ e) γ

  have key : ∀ F : MvPowerSeries (Fin 2) W, mk (ϖ ^ e) F = x →
      (∀ j, j < n → 1 ≤ IsDiscreteValuationRing.addVal W (MvPowerSeries.coeff (Finsupp.single 1 j) F)) ∧
        IsDiscreteValuationRing.addVal W (MvPowerSeries.coeff (Finsupp.single 1 n) F) = 0 := by
    intro F hF
    apply addVal_coeff_axis hϖ e he 1 0 (by decide) F G hγ n
    rw [hF]
    exact hxγ
  set vq : W → ℕ∞ := fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w with hvq
  have hw : ∀ j, annulusWeight (q * e) (q * e) (Finsupp.single (1 : Fin 2) j) = 0 := by
    intro j; simp [annulusWeight]
  have hrep0 : ∀ F : MvPowerSeries (Fin 2) W, mk (ϖ ^ e) F = x → repGaussOrder vq (q * e) (q * e) F ≤ 0 := by
    intro F hF
    refine le_trans (repGaussOrder_le vq _ _ F (Finsupp.single 1 n)) ?_
    rw [hw]
    simp only [hvq]
    rw [(key F hF).2]
    simp
  refine ⟨le_antisymm ((gaussOrder_le_iff vq _ _ _ x 0).mpr hrep0) zero_le, ?_⟩

  have hrep : repGaussOrder vq (q * e) (q * e) (inU ab.1 + inV ab.2) = 0 :=
    le_antisymm (hrep0 _ habx) zero_le
  obtain ⟨hlow, htop⟩ := key _ habx
  have hb' : PowerSeries.coeff 0 ab.2 = 0 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff_apply]; exact hb
  have hcoef0 : MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) 0) (inU ab.1 + inV ab.2) =
      PowerSeries.coeff 0 ab.1 := by
    rw [map_add, coeff_inU, coeff_inV]; simp [hb']
  have hcoefS : ∀ j : ℕ, MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) (j + 1)) (inU ab.1 + inV ab.2) =
      PowerSeries.coeff (j + 1) ab.2 := by
    intro j; rw [map_add, coeff_inU, coeff_inV]; simp
  have hq0 : (q : ℕ∞) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hT0 : ∀ i : ℕ, termOrder vq (q * e) (q * e) ab (Int.ofNat i) =
      (q : ℕ∞) * IsDiscreteValuationRing.addVal W (PowerSeries.coeff i ab.1) + ((i * (q * e) : ℕ) : ℕ∞) := by
    intro i
    show (q : ℕ∞) * IsDiscreteValuationRing.addVal W (PowerSeries.coeff i ab.1) +
      ((annulusWeight (q * e) (q * e) (Finsupp.single 0 i) : ℕ) : ℕ∞) = _
    simp [annulusWeight]
  have hT1 : ∀ j : ℕ, termOrder vq (q * e) (q * e) ab (Int.negSucc j) =
      (q : ℕ∞) * IsDiscreteValuationRing.addVal W (PowerSeries.coeff (j + 1) ab.2) := by
    intro j
    show (q : ℕ∞) * IsDiscreteValuationRing.addVal W (PowerSeries.coeff (j + 1) ab.2) +
      ((annulusWeight (q * e) (q * e) (Finsupp.single 1 (j + 1)) : ℕ) : ℕ∞) = _
    simp [annulusWeight]
  apply IsGreatest.csSup_eq
  constructor
  ·
    show termOrder vq (q * e) (q * e) ab (-(n : ℤ)) = repGaussOrder vq (q * e) (q * e) (inU ab.1 + inV ab.2)
    rw [hrep]
    cases n with
    | zero =>
        show termOrder vq (q * e) (q * e) ab (Int.ofNat 0) = 0
        rw [hT0, ← hcoef0, htop]; simp
    | succ k =>
        show termOrder vq (q * e) (q * e) ab (Int.negSucc k) = 0
        rw [hT1, ← hcoefS, htop]; simp
  ·
    intro N hN
    change termOrder vq (q * e) (q * e) ab N = repGaussOrder vq (q * e) (q * e) (inU ab.1 + inV ab.2) at hN
    rw [hrep] at hN
    cases N with
    | ofNat i =>
        rw [hT0, add_eq_zero] at hN
        obtain ⟨h1, h2⟩ := hN
        rw [mul_eq_zero] at h1
        rw [Nat.cast_eq_zero] at h2
        have hi : i = 0 := by
          rcases Nat.mul_eq_zero.mp h2 with h3 | h3
          · exact h3
          · exfalso; rcases Nat.mul_eq_zero.mp h3 with h4 | h4 <;> omega
        subst hi
        have ha0 : IsDiscreteValuationRing.addVal W (PowerSeries.coeff 0 ab.1) = 0 := by
          rcases h1 with h1 | h1
          · exact absurd h1 hq0
          · exact h1
        rcases Nat.eq_zero_or_pos n with hn | hn
        · subst hn; simp
        · exfalso
          have := hlow 0 hn
          rw [hcoef0, ha0] at this
          simp at this
    | negSucc j =>
        rw [hT1, mul_eq_zero] at hN
        have hbj : IsDiscreteValuationRing.addVal W (PowerSeries.coeff (j + 1) ab.2) = 0 := by
          rcases hN with h1 | h1
          · exact absurd h1 hq0
          · exact h1
        have hnj : n ≤ j + 1 := by
          by_contra hlt
          push Not at hlt
          have := hlow (j + 1) hlt
          rw [hcoefS, hbj] at this
          simp at this
        rw [Int.negSucc_eq]; omega

end DVR

end AnnulusGT

open ModularCurve ModularCurve.UVCrossingModel IsLocalRing in
theorem solution
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (γ : UVCrossingModel W (ϖ ^ e)) (hγ : IsUnit γ) (n : ℕ)
    (hxγ : x - γ * V (ϖ ^ e) ^ n ∈ Ideal.span {const (ϖ ^ e) ϖ, U (ϖ ^ e)}) :
    gaussOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (ϖ ^ e) (q * e) (q * e) x = 0 ∧
      sSup (dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) ab) = -(n : ℤ) :=
  AnnulusGT.sSup_dominantIndices_eq_neg ϖ hϖ e he q hq x ab hb habx γ hγ n hxγ
