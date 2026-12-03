import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_Ramification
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
namespace P2MW.S_ValuationSubring_exists_uniform_pow_mul_mem_of_liesOverPrime

set_option autoImplicit false
set_option Elab.async false

namespace WindowDev

open IsLocalRing Polynomial

local notation "𝕂" => AlgebraicClosure ℚ

theorem inv_mem_of_isUnit_coe {K : Type*} [Field K] {A : ValuationSubring K} {x : A}
    (hx : IsUnit x) : ((x : K))⁻¹ ∈ A := by
  obtain ⟨u, hu⟩ := hx
  have h : ((x : A) : K) * (((u⁻¹ : Aˣ) : A) : K) = 1 := by
    have h0 : (u : A) * ((u⁻¹ : Aˣ) : A) = 1 := u.mul_inv
    rw [hu] at h0
    exact_mod_cast congrArg (fun z : A => (z : K)) h0
  rw [inv_eq_of_mul_eq_one_right h]
  exact Subtype.mem _

theorem inv_natCast_mem_of_not_dvd {A : ValuationSubring 𝕂} {p : ℕ} (hp : p.Prime)
    (hA : (p : 𝕂) ∈ A.nonunits) {m : ℕ} (hm : ¬ p ∣ m) : ((m : 𝕂))⁻¹ ∈ A := by
  obtain ⟨a, b, hab⟩ :=
    Nat.isCoprime_iff_coprime.mpr ((Nat.Prime.coprime_iff_not_dvd hp).mpr hm)
  have habK : (a : 𝕂) * p + b * m = 1 := by
    have h := congrArg (fun z : ℤ => (z : 𝕂)) hab
    push_cast at h
    exact h
  let P : A := ⟨(p : 𝕂), natCast_mem A p⟩
  let M : A := ⟨(m : 𝕂), natCast_mem A m⟩
  have hP : P ∈ maximalIdeal A := ValuationSubring.coe_mem_nonunits_iff.mp hA
  have hMu : IsUnit M := by
    by_contra hMu
    have hMm : M ∈ maximalIdeal A := (mem_maximalIdeal M).mpr (mem_nonunits_iff.mpr hMu)
    have hsum : (⟨(a : 𝕂), intCast_mem A a⟩ : A) * P + (⟨(b : 𝕂), intCast_mem A b⟩ : A) * M ∈
        maximalIdeal A :=
      Ideal.add_mem _ (Ideal.mul_mem_left _ _ hP) (Ideal.mul_mem_left _ _ hMm)
    have h1 : (⟨(a : 𝕂), intCast_mem A a⟩ : A) * P + (⟨(b : 𝕂), intCast_mem A b⟩ : A) * M = 1 := by
      apply Subtype.ext
      push_cast
      exact habK
    rw [h1] at hsum
    exact (maximalIdeal.isMaximal A).ne_top ((Ideal.eq_top_iff_one _).mpr hsum)
  exact inv_mem_of_isUnit_coe hMu

theorem aeval_int_mem (A : ValuationSubring 𝕂) {c : 𝕂} (hc : c ∈ A) (q : ℤ[X]) :
    aeval c q ∈ A := by
  refine Polynomial.induction_on' q ?_ ?_
  · intro f g hf hg
    rw [map_add]
    exact add_mem hf hg
  · intro n a
    rw [aeval_monomial, eq_intCast]
    exact mul_mem (intCast_mem A a) (pow_mem hc n)

theorem mem_of_isIntegral_int (A : ValuationSubring 𝕂) {y : 𝕂} (hy : IsIntegral ℤ y) : y ∈ A := by
  obtain ⟨f, hfm, hf⟩ := hy
  have hA : IsIntegral A y := by
    refine ⟨f.map (algebraMap ℤ A), hfm.map _, ?_⟩
    rw [eval₂_map, RingHom.ext_int ((algebraMap A 𝕂).comp (algebraMap ℤ A)) (algebraMap ℤ 𝕂)]
    exact hf
  obtain ⟨z, hz⟩ := (IsIntegrallyClosed.isIntegral_iff (R := A) (K := 𝕂)).mp hA
  rw [← hz]
  exact z.2

theorem exists_intCast_mul_inv_eq_aeval {y : 𝕂} (hy0 : y ≠ 0) :
    ∃ b : ℤ, b ≠ 0 ∧ ∃ r : ℤ[X], (b : 𝕂) * y⁻¹ = aeval y r := by
  have halg : IsAlgebraic ℤ y :=
    (IsFractionRing.isAlgebraic_iff ℤ ℚ 𝕂).mpr ((AlgebraicClosure.isAlgebraic ℚ).isAlgebraic y)
  obtain ⟨f, hf0, hfc⟩ := halg
  obtain ⟨g, hfg, hXg⟩ := Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd f hf0 0
  have hg0 : g.coeff 0 ≠ 0 := by
    intro h
    apply hXg
    rw [map_zero, sub_zero]
    exact X_dvd_iff.mpr h
  have hgc : aeval y g = 0 := by
    have h := hfc
    rw [hfg, map_mul, map_pow, map_sub, aeval_X, aeval_C, map_zero, sub_zero] at h
    exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hy0)
  refine ⟨g.coeff 0, hg0, -g.divX, ?_⟩
  have h := congrArg (aeval y) (X_mul_divX_add g)
  rw [map_add, map_mul, aeval_X, aeval_C, hgc, eq_intCast] at h
  rw [map_neg]
  field_simp
  linear_combination h

theorem exists_pow_mul_intCast_inv_mem {p : ℕ} (hp : p.Prime) {n : ℤ} (hn : n ≠ 0) :
    ∃ i : ℕ, ∀ A : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits → (p : 𝕂) ^ i * ((n : 𝕂))⁻¹ ∈ A := by
  have hn0 : n.natAbs ≠ 0 := Int.natAbs_ne_zero.mpr hn
  obtain ⟨i, m, hm, hnm⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn0 p hp.ne_one
  obtain ⟨u, hu⟩ := Int.dvd_natAbs.mpr (dvd_refl n)
  refine ⟨i, fun A hA => ?_⟩
  have hm0 : (m : 𝕂) ≠ 0 := by
    intro h
    rw [Nat.cast_eq_zero] at h
    rw [h, mul_zero] at hnm
    exact hn0 hnm
  have hnK : (n : 𝕂) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hcast : (n : 𝕂) * (u : 𝕂) = (p : 𝕂) ^ i * (m : 𝕂) := by
    have h1 : ((n.natAbs : ℤ) : 𝕂) = (n : 𝕂) * (u : 𝕂) := by rw [hu, Int.cast_mul]
    rw [Int.cast_natCast, hnm, Nat.cast_mul, Nat.cast_pow] at h1
    exact h1.symm
  have : (p : 𝕂) ^ i * ((n : 𝕂))⁻¹ = (u : 𝕂) * ((m : 𝕂))⁻¹ := by
    rw [← div_eq_mul_inv, ← div_eq_mul_inv, div_eq_div_iff hnK hm0]
    linear_combination -hcast
  rw [this]
  exact mul_mem (intCast_mem A u) (inv_natCast_mem_of_not_dvd hp hA hm)

theorem exists_uniform_window {p : ℕ} (hp : p.Prime) {x : 𝕂} (hx : x ≠ 0) :
    ∃ B : ℕ, ∀ A : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits →
      (p : 𝕂) ^ B * x ∈ A ∧ (p : 𝕂) ^ B * x⁻¹ ∈ A := by
  have halg : IsAlgebraic ℤ x :=
    (IsFractionRing.isAlgebraic_iff ℤ ℚ 𝕂).mpr ((AlgebraicClosure.isAlgebraic ℚ).isAlgebraic x)
  obtain ⟨d, hd0, hdx⟩ := halg.exists_integral_multiple
  rw [Algebra.smul_def, eq_intCast] at hdx
  set y : 𝕂 := (d : 𝕂) * x with hy
  have hdK : (d : 𝕂) ≠ 0 := Int.cast_ne_zero.mpr hd0
  have hy0 : y ≠ 0 := mul_ne_zero hdK hx
  obtain ⟨b, hb0, r, hbr⟩ := exists_intCast_mul_inv_eq_aeval hy0
  obtain ⟨i, hi⟩ := exists_pow_mul_intCast_inv_mem hp hd0
  obtain ⟨j, hj⟩ := exists_pow_mul_intCast_inv_mem hp hb0
  refine ⟨i + j, fun A hA => ?_⟩
  have hyA : y ∈ A := mem_of_isIntegral_int A hdx
  have hbyA : (b : 𝕂) * y⁻¹ ∈ A := by rw [hbr]; exact aeval_int_mem A hyA r
  have hpA : (p : 𝕂) ∈ A := natCast_mem A p
  have hbK : (b : 𝕂) ≠ 0 := Int.cast_ne_zero.mpr hb0
  have hdd : ((d : 𝕂))⁻¹ * (d : 𝕂) = 1 := inv_mul_cancel₀ hdK
  have hbb : ((b : 𝕂))⁻¹ * (b : 𝕂) = 1 := inv_mul_cancel₀ hbK
  have hxinv : x⁻¹ = (d : 𝕂) * y⁻¹ := by
    rw [hy, mul_inv, ← mul_assoc, mul_inv_cancel₀ hdK, one_mul]
  constructor
  · have : (p : 𝕂) ^ (i + j) * x = (p : 𝕂) ^ j * (((p : 𝕂) ^ i * ((d : 𝕂))⁻¹) * y) := by
      rw [hy]
      linear_combination (-((p : 𝕂) ^ (i + j) * x)) * hdd
    rw [this]
    exact mul_mem (pow_mem hpA j) (mul_mem (hi A hA) hyA)
  · have : (p : 𝕂) ^ (i + j) * x⁻¹
        = (p : 𝕂) ^ i * ((d : 𝕂) * (((p : 𝕂) ^ j * ((b : 𝕂))⁻¹) * ((b : 𝕂) * y⁻¹))) := by
      rw [hxinv]
      linear_combination (-((p : 𝕂) ^ (i + j) * (d : 𝕂) * y⁻¹)) * hbb
    rw [this]
    exact mul_mem (pow_mem hpA i) (mul_mem (intCast_mem A d) (mul_mem (hj A hA) hbyA))

end WindowDev

theorem solution {p : ℕ} (hp : p.Prime)
    {x : AlgebraicClosure ℚ} (hx : x ≠ 0) :
    ∃ B : ℕ, ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime p →
      (p : AlgebraicClosure ℚ) ^ B * x ∈ A ∧ (p : AlgebraicClosure ℚ) ^ B * x⁻¹ ∈ A := by
  obtain ⟨B, hB⟩ := WindowDev.exists_uniform_window hp hx
  exact ⟨B, fun A hA => hB A hA⟩
