import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.LocalRing
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AdicCompletionLocalRing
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
namespace P2MW.S_IsDiscreteValuationRing_adicCompletion_isDomain_isDiscreteValuationRing_isAdicComplete

set_option autoImplicit false

universe u

open IsLocalRing

namespace ADICDVRe133

variable {C : Type u} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]

theorem maximalIdeal_eq_span (ϖ : C) (hϖ : Irreducible ϖ) :
    maximalIdeal (AdicCompletion (maximalIdeal C) C) =
      Ideal.span {algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ} := by
  rw [AdicCompletion.maximalIdeal_eq_map, hϖ.maximalIdeal_eq, Ideal.map_span, Set.image_singleton]

theorem maximalIdeal_pow_eq_span (ϖ : C) (hϖ : Irreducible ϖ) (n : ℕ) :
    maximalIdeal (AdicCompletion (maximalIdeal C) C) ^ n =
      Ideal.span {algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ ^ n} := by
  rw [maximalIdeal_eq_span ϖ hϖ, Ideal.span_singleton_pow]

theorem eq_zero_of_forall_mem_pow (x : AdicCompletion (maximalIdeal C) C)
    (h : ∀ n, x ∈ maximalIdeal (AdicCompletion (maximalIdeal C) C) ^ n) : x = 0 := by
  refine AdicCompletion.ext_evalₐ (fun n => ?_)
  have hn := h n
  rw [AdicCompletion.maximalIdeal_pow_eq_ker_evalₐ, RingHom.mem_ker] at hn
  rw [hn, map_zero]

theorem algebraMap_pow_ne_zero (ϖ : C) (hϖ : Irreducible ϖ) (m : ℕ) :
    algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ ^ m ≠ 0 := by
  intro h
  have h1 : AdicCompletion.evalₐ (maximalIdeal C) (m + 1)
      (algebraMap C (AdicCompletion (maximalIdeal C) C) (ϖ ^ m)) = 0 := by
    rw [map_pow, h, map_zero]
  rw [AdicCompletion.evalₐ_algebraMap, Ideal.Quotient.eq_zero_iff_mem, hϖ.maximalIdeal_eq,
    Ideal.span_singleton_pow, Ideal.mem_span_singleton] at h1

  obtain ⟨c, hc⟩ := h1
  have hϖ0 : ϖ ≠ 0 := hϖ.ne_zero
  have h2 : ϖ ^ m * 1 = ϖ ^ m * (ϖ * c) := by rw [mul_one, ← mul_assoc, ← pow_succ]; exact hc
  have h3 : (1 : C) = ϖ * c := mul_left_cancel₀ (pow_ne_zero m hϖ0) h2
  exact hϖ.not_isUnit (isUnit_iff_exists_inv.mpr ⟨c, h3.symm⟩)

theorem exists_eq_unit_mul_pow (ϖ : C) (hϖ : Irreducible ϖ) (x : AdicCompletion (maximalIdeal C) C) (hx : x ≠ 0) :
    ∃ (n : ℕ) (v : (AdicCompletion (maximalIdeal C) C)ˣ),
      x = (v : AdicCompletion (maximalIdeal C) C) * algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ ^ n := by
  classical

  have hex : ∃ n, x ∉ maximalIdeal (AdicCompletion (maximalIdeal C) C) ^ n := by
    by_contra hall
    push Not at hall
    exact hx (eq_zero_of_forall_mem_pow x hall)

  let N := Nat.find hex
  have hN : x ∉ maximalIdeal (AdicCompletion (maximalIdeal C) C) ^ N := Nat.find_spec hex
  have hN0 : N ≠ 0 := by
    intro h0
    apply hN
    rw [h0, pow_zero, Ideal.one_eq_top]
    exact Submodule.mem_top
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hN0
  have hxn : x ∈ maximalIdeal (AdicCompletion (maximalIdeal C) C) ^ n := by
    have hlt : n < N := by rw [hn]; exact Nat.lt_succ_self n
    have := Nat.find_min hex hlt
    simpa using this
  rw [maximalIdeal_pow_eq_span ϖ hϖ n, Ideal.mem_span_singleton] at hxn
  obtain ⟨x', hx'⟩ := hxn

  have hx'u : IsUnit x' := by
    by_contra hnu
    apply hN
    rw [hn, maximalIdeal_pow_eq_span ϖ hϖ, Ideal.mem_span_singleton, hx']
    have hmem : x' ∈ maximalIdeal (AdicCompletion (maximalIdeal C) C) := (mem_maximalIdeal x').mpr hnu
    rw [maximalIdeal_eq_span ϖ hϖ, Ideal.mem_span_singleton] at hmem
    obtain ⟨x'', rfl⟩ := hmem
    exact ⟨x'', by rw [Nat.succ_eq_add_one, pow_succ]; ring⟩
  refine ⟨n, hx'u.unit, ?_⟩
  rw [hx', IsUnit.unit_spec, mul_comm]

theorem isDomain (ϖ : C) (hϖ : Irreducible ϖ) : IsDomain (AdicCompletion (maximalIdeal C) C) := by
  haveI : NoZeroDivisors (AdicCompletion (maximalIdeal C) C) := by
    refine ⟨fun {a b} hab => ?_⟩
    by_contra hne
    push Not at hne
    obtain ⟨m, v, hv⟩ := exists_eq_unit_mul_pow ϖ hϖ a hne.1
    obtain ⟨n, w, hw⟩ := exists_eq_unit_mul_pow ϖ hϖ b hne.2
    have h : (v : AdicCompletion (maximalIdeal C) C) * w * algebraMap C _ ϖ ^ (m + n) = 0 := by
      rw [← hab, hv, hw]; ring
    have h' : algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ ^ (m + n) = 0 := by
      have hu : IsUnit ((v : AdicCompletion (maximalIdeal C) C) * w) := (Units.isUnit v).mul (Units.isUnit w)
      exact (hu.mul_right_eq_zero).mp h
    exact algebraMap_pow_ne_zero ϖ hϖ (m + n) h'
  exact NoZeroDivisors.to_isDomain _

theorem irreducible_algebraMap (ϖ : C) (hϖ : Irreducible ϖ) :
    Irreducible (algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ) := by
  haveI := isDomain ϖ hϖ
  have hπ0 : algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ ≠ 0 := by
    have := algebraMap_pow_ne_zero ϖ hϖ 1
    rwa [pow_one] at this
  have hπnu : ¬ IsUnit (algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ) := by
    intro hu
    have hmem : algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ ∈ maximalIdeal _ := by
      rw [maximalIdeal_eq_span ϖ hϖ]; exact Ideal.mem_span_singleton_self _
    exact (mem_maximalIdeal _).mp hmem hu
  refine ⟨hπnu, fun a b hab => ?_⟩
  by_cases ha0 : a = 0
  · exact absurd (by rw [hab, ha0, zero_mul]) hπ0
  by_cases hb0 : b = 0
  · exact absurd (by rw [hab, hb0, mul_zero]) hπ0
  obtain ⟨m, v, hv⟩ := exists_eq_unit_mul_pow ϖ hϖ a ha0
  obtain ⟨n, w, hw⟩ := exists_eq_unit_mul_pow ϖ hϖ b hb0
  rcases Nat.eq_zero_or_pos m with hm | hm
  · left
    rw [hv, hm, pow_zero, mul_one]
    exact Units.isUnit v
  rcases Nat.eq_zero_or_pos n with hn | hn
  · right
    rw [hw, hn, pow_zero, mul_one]
    exact Units.isUnit w

  exfalso
  obtain ⟨k, hk⟩ : ∃ k, m + n = k + 2 := ⟨m + n - 2, by omega⟩
  have h1 : algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ =
      (v : AdicCompletion (maximalIdeal C) C) * w * algebraMap C _ ϖ ^ (k + 2) := by
    calc algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ = a * b := hab
      _ = ((v : AdicCompletion (maximalIdeal C) C) * algebraMap C _ ϖ ^ m) *
            ((w : AdicCompletion (maximalIdeal C) C) * algebraMap C _ ϖ ^ n) := by rw [hv, hw]
      _ = (v : AdicCompletion (maximalIdeal C) C) * w * algebraMap C _ ϖ ^ (m + n) := by ring
      _ = (v : AdicCompletion (maximalIdeal C) C) * w * algebraMap C _ ϖ ^ (k + 2) := by rw [hk]
  have h2 : algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ * 1 =
      algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ *
        ((v : AdicCompletion (maximalIdeal C) C) * w * algebraMap C _ ϖ ^ (k + 1)) := by
    rw [mul_one]
    conv_lhs => rw [h1]
    ring
  have h3 : (1 : AdicCompletion (maximalIdeal C) C) =
      (v : AdicCompletion (maximalIdeal C) C) * w * algebraMap C _ ϖ ^ (k + 1) :=
    mul_left_cancel₀ hπ0 h2
  have hu : IsUnit (algebraMap C (AdicCompletion (maximalIdeal C) C) ϖ ^ (k + 1)) :=
    isUnit_iff_exists_inv.mpr ⟨(v : AdicCompletion (maximalIdeal C) C) * w, by rw [mul_comm]; exact h3.symm⟩
  exact hπnu ((isUnit_pow_iff (Nat.succ_ne_zero k)).mp hu)

theorem isDiscreteValuationRing (ϖ : C) (hϖ : Irreducible ϖ) :
    @IsDiscreteValuationRing (AdicCompletion (maximalIdeal C) C) _ (isDomain ϖ hϖ) := by
  haveI := isDomain ϖ hϖ
  exact IsDiscreteValuationRing.ofHasUnitMulPowIrreducibleFactorization
    ⟨algebraMap C _ ϖ, irreducible_algebraMap ϖ hϖ, fun {x} hx => by
      obtain ⟨n, v, hv⟩ := exists_eq_unit_mul_pow ϖ hϖ x hx
      exact ⟨n, v, by rw [hv, mul_comm]⟩⟩

theorem isAdicComplete_maximalIdeal :
    IsAdicComplete (maximalIdeal (AdicCompletion (maximalIdeal C) C)) (AdicCompletion (maximalIdeal C) C) := by
  rw [AdicCompletion.maximalIdeal_eq_map]
  exact (IsAdicComplete.map_algebraMap_iff (maximalIdeal C) (AdicCompletion (maximalIdeal C) C)).mpr
    (AdicCompletion.isAdicComplete AdicCompletion.maximalIdeal_fg)

end ADICDVRe133

open ADICDVRe133 in

theorem solution
    (C : Type u) [CommRing C] [IsDomain C] [IsDiscreteValuationRing C] (ϖ : C) (hϖ : Irreducible ϖ) :
    ∃ (_ : IsDomain (AdicCompletion (IsLocalRing.maximalIdeal C) C))
      (_ : IsDiscreteValuationRing (AdicCompletion (IsLocalRing.maximalIdeal C) C))
      (_ : IsAdicComplete (IsLocalRing.maximalIdeal (AdicCompletion (IsLocalRing.maximalIdeal C) C)) (AdicCompletion (IsLocalRing.maximalIdeal C) C)),
      Irreducible (algebraMap C (AdicCompletion (IsLocalRing.maximalIdeal C) C) ϖ) ∧
      (∀ (n : ℕ) (c : C), algebraMap C (AdicCompletion (IsLocalRing.maximalIdeal C) C) c ∈
          Ideal.span {algebraMap C (AdicCompletion (IsLocalRing.maximalIdeal C) C) ϖ ^ n} → c ∈ Ideal.span {ϖ ^ n}) ∧
      (∀ (n : ℕ) (w : AdicCompletion (IsLocalRing.maximalIdeal C) C), ∃ c : C,
          w - algebraMap C (AdicCompletion (IsLocalRing.maximalIdeal C) C) c ∈
            Ideal.span {algebraMap C (AdicCompletion (IsLocalRing.maximalIdeal C) C) ϖ ^ n}) := by
  haveI := isDomain ϖ hϖ
  haveI := isDiscreteValuationRing ϖ hϖ
  refine ⟨inferInstance, inferInstance, isAdicComplete_maximalIdeal, irreducible_algebraMap ϖ hϖ, fun n c hc => ?_,
    fun n w => ?_⟩
  · rw [← maximalIdeal_pow_eq_span ϖ hϖ n, AdicCompletion.maximalIdeal_pow_eq_ker_evalₐ, RingHom.mem_ker,
      AdicCompletion.evalₐ_algebraMap, Ideal.Quotient.eq_zero_iff_mem, hϖ.maximalIdeal_eq,
      Ideal.span_singleton_pow] at hc
    exact hc
  · obtain ⟨a, y, hy, hw⟩ :=
      AdicCompletion.exists_eq_algebraMap_add (maximalIdeal C) AdicCompletion.maximalIdeal_fg n w
    refine ⟨a, ?_⟩
    rw [hw, add_sub_cancel_left, ← maximalIdeal_pow_eq_span ϖ hϖ n, AdicCompletion.maximalIdeal_pow_eq_ker_evalₐ,
      AdicCompletion.ker_evalₐ_eq_map_pow _ AdicCompletion.maximalIdeal_fg]
    exact hy
