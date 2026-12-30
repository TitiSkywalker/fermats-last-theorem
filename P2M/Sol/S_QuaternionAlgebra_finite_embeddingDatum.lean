module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.Reduce
import Mathlib.Data.Finmap
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Pi.Interval
import Mathlib.Data.Rat.Star
import Mathlib.Data.Semiquot
import Mathlib.Data.Setoid.Partition
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Interval.Lex
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime
import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
import Lean.Compiler.LCNF.Main
import Lean.Compiler.LCNF.PassManager
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuaternionAlgebra_finite_embeddingDatum

open scoped Quaternion

noncomputable section

section SqEq
open QuaternionAlgebra
variable {a b : ℚ}

theorem q15_sq_eq (α : ℍ[ℚ, a, b]) :
    α * α = (2 * α.re) • α - (α.re ^ 2 - a * α.imI ^ 2 - b * α.imJ ^ 2 + a * b * α.imK ^ 2) • (1 : ℍ[ℚ, a, b]) := by
  ext <;> simp <;> ring
end SqEq

section FiniteData

open QuaternionAlgebra

variable {a b : ℚ}

theorem q15_exists_den (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hfg : Λ.FG) :
    ∃ M : ℕ, M ≠ 0 ∧ ∀ x ∈ Λ, (∃ z : ℤ, (M : ℚ) * x.re = z) ∧ (∃ z : ℤ, (M : ℚ) * x.imI = z) ∧
      (∃ z : ℤ, (M : ℚ) * x.imJ = z) ∧ (∃ z : ℤ, (M : ℚ) * x.imK = z) := by
  classical
  obtain ⟨s, hs⟩ := hfg

  refine ⟨∏ g ∈ s, (g.re.den * g.imI.den * g.imJ.den * g.imK.den), ?_, ?_⟩
  · exact Finset.prod_ne_zero_iff.mpr fun g _ =>
      mul_ne_zero (mul_ne_zero (mul_ne_zero g.re.den_nz g.imI.den_nz) g.imJ.den_nz) g.imK.den_nz
  set M : ℕ := ∏ g ∈ s, (g.re.den * g.imI.den * g.imJ.den * g.imK.den) with hM

  have hint : ∀ q : ℚ, (q.den : ℕ) ∣ M → ∃ z : ℤ, (M : ℚ) * q = z := by
    intro q hq
    obtain ⟨k, hk⟩ := hq
    refine ⟨k * q.num, ?_⟩
    have h1 : (M : ℚ) = (q.den : ℚ) * k := by exact_mod_cast hk
    rw [h1, mul_comm (q.den : ℚ), mul_assoc, Rat.den_mul_eq_num, Int.cast_mul, Int.cast_natCast]
  have hgen : ∀ g ∈ s, (g.re.den ∣ M) ∧ (g.imI.den ∣ M) ∧ (g.imJ.den ∣ M) ∧ (g.imK.den ∣ M) := by
    intro g hg
    have hd : g.re.den * g.imI.den * g.imJ.den * g.imK.den ∣ M := Finset.dvd_prod_of_mem _ hg
    exact ⟨dvd_trans ⟨g.imI.den * g.imJ.den * g.imK.den, by ring⟩ hd,
      dvd_trans ⟨g.re.den * g.imJ.den * g.imK.den, by ring⟩ hd,
      dvd_trans ⟨g.re.den * g.imI.den * g.imK.den, by ring⟩ hd,
      dvd_trans ⟨g.re.den * g.imI.den * g.imJ.den, by ring⟩ hd⟩
  intro x hx
  rw [← hs] at hx
  refine Submodule.span_induction (p := fun x _ => (∃ z : ℤ, (M : ℚ) * x.re = z) ∧ (∃ z : ℤ, (M : ℚ) * x.imI = z) ∧
      (∃ z : ℤ, (M : ℚ) * x.imJ = z) ∧ (∃ z : ℤ, (M : ℚ) * x.imK = z)) ?_ ?_ ?_ ?_ hx
  · intro g hg
    obtain ⟨h0, h1, h2, h3⟩ := hgen g hg
    exact ⟨hint _ h0, hint _ h1, hint _ h2, hint _ h3⟩
  · exact ⟨⟨0, by simp⟩, ⟨0, by simp⟩, ⟨0, by simp⟩, ⟨0, by simp⟩⟩
  · rintro x y - - ⟨⟨z0, h0⟩, ⟨z1, h1⟩, ⟨z2, h2⟩, ⟨z3, h3⟩⟩ ⟨⟨w0, e0⟩, ⟨w1, e1⟩, ⟨w2, e2⟩, ⟨w3, e3⟩⟩
    refine ⟨⟨z0 + w0, ?_⟩, ⟨z1 + w1, ?_⟩, ⟨z2 + w2, ?_⟩, ⟨z3 + w3, ?_⟩⟩
    · show (M : ℚ) * (x.re + y.re) = _; rw [mul_add, h0, e0, Int.cast_add]
    · show (M : ℚ) * (x.imI + y.imI) = _; rw [mul_add, h1, e1, Int.cast_add]
    · show (M : ℚ) * (x.imJ + y.imJ) = _; rw [mul_add, h2, e2, Int.cast_add]
    · show (M : ℚ) * (x.imK + y.imK) = _; rw [mul_add, h3, e3, Int.cast_add]
  · rintro k x - ⟨⟨z0, h0⟩, ⟨z1, h1⟩, ⟨z2, h2⟩, ⟨z3, h3⟩⟩
    refine ⟨⟨k * z0, ?_⟩, ⟨k * z1, ?_⟩, ⟨k * z2, ?_⟩, ⟨k * z3, ?_⟩⟩
    · show (M : ℚ) * ((k • x).re) = _
      rw [show (k • x).re = (k : ℚ) * x.re by rw [← Int.cast_smul_eq_zsmul ℚ k x]; rfl, mul_left_comm, h0, Int.cast_mul]
    · show (M : ℚ) * ((k • x).imI) = _
      rw [show (k • x).imI = (k : ℚ) * x.imI by rw [← Int.cast_smul_eq_zsmul ℚ k x]; rfl, mul_left_comm, h1, Int.cast_mul]
    · show (M : ℚ) * ((k • x).imJ) = _
      rw [show (k • x).imJ = (k : ℚ) * x.imJ by rw [← Int.cast_smul_eq_zsmul ℚ k x]; rfl, mul_left_comm, h2, Int.cast_mul]
    · show (M : ℚ) * ((k • x).imK) = _
      rw [show (k • x).imK = (k : ℚ) * x.imK by rw [← Int.cast_smul_eq_zsmul ℚ k x]; rfl, mul_left_comm, h3, Int.cast_mul]

theorem q15_datum_bounds (ha : a < 0) (hb : b < 0) {t n : ℤ} {x : ℍ[ℚ, a, b]} (hq : IsQuadraticDatum t n x) :
    x.re ^ 2 ≤ (t : ℚ) ^ 2 + 2 * |(n : ℚ)| ∧ (-a) * x.imI ^ 2 ≤ |(n : ℚ)| ∧ (-b) * x.imJ ^ 2 ≤ |(n : ℚ)| ∧
      (a * b) * x.imK ^ 2 ≤ |(n : ℚ)| := by
  have e1 := q15_sq_eq x
  have e2 : x * x = (t : ℚ) • x - (n : ℚ) • (1 : ℍ[ℚ, a, b]) := by
    have h : x * x - (t : ℚ) • x + (n : ℚ) • (1 : ℍ[ℚ, a, b]) = 0 := hq
    rw [← sub_eq_zero]; rw [← h]; abel
  have e3 : (2 * x.re) • x - (x.re ^ 2 - a * x.imI ^ 2 - b * x.imJ ^ 2 + a * b * x.imK ^ 2) • (1 : ℍ[ℚ, a, b])
      = (t : ℚ) • x - (n : ℚ) • (1 : ℍ[ℚ, a, b]) := by rw [← e1, e2]
  have hre := congrArg QuaternionAlgebra.re e3
  have hI := congrArg QuaternionAlgebra.imI e3
  have hJ := congrArg QuaternionAlgebra.imJ e3
  have hK := congrArg QuaternionAlgebra.imK e3
  simp at hre hI hJ hK

  have hS : (-a) * x.imI ^ 2 + (-b) * x.imJ ^ 2 + (a * b) * x.imK ^ 2 = x.re ^ 2 - t * x.re + n := by linarith
  have hIpos : 0 ≤ (-a) * x.imI ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  have hJpos : 0 ≤ (-b) * x.imJ ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  have hKpos : 0 ≤ (a * b) * x.imK ^ 2 := mul_nonneg (by nlinarith) (sq_nonneg _)
  have hn : (n : ℚ) ≤ |(n : ℚ)| := le_abs_self _
  have hn' : -(n : ℚ) ≤ |(n : ℚ)| := neg_le_abs _

  by_cases hc : x.imI = 0 ∧ x.imJ = 0 ∧ x.imK = 0
  · obtain ⟨h1, h2, h3⟩ := hc
    rw [h1, h2, h3] at hS ⊢
    refine ⟨?_, by simpa using abs_nonneg (n : ℚ), by simpa using abs_nonneg (n : ℚ), by simpa using abs_nonneg (n : ℚ)⟩

    linarith [sq_nonneg (x.re - t), sq_nonneg (x.re + t), sq_abs (n : ℚ), abs_nonneg (n : ℚ)]
  · have h2re : 2 * x.re = t := by
      rw [not_and_or, not_and_or] at hc
      rcases hc with h | h | h
      · exact hI.resolve_right h
      · exact hJ.resolve_right h
      · exact hK.resolve_right h
    have hre2 : x.re = (t : ℚ) / 2 := by linarith
    have hsq : x.re ^ 2 = (t : ℚ) ^ 2 / 4 := by rw [hre2]; ring
    have hS' : (-a) * x.imI ^ 2 + (-b) * x.imJ ^ 2 + (a * b) * x.imK ^ 2 ≤ |(n : ℚ)| := by
      have e : x.re ^ 2 - (t : ℚ) * x.re + n = n - (t : ℚ) ^ 2 / 4 := by rw [hre2]; ring
      rw [hS, e]
      linarith [sq_nonneg (t : ℚ)]
    refine ⟨?_, by linarith, by linarith, by linarith⟩
    rw [hsq]; linarith [abs_nonneg (n : ℚ), sq_nonneg (t : ℚ)]

theorem q15_natAbs_le_of_sq_le {z : ℤ} {R : ℚ} (h : ((z : ℚ)) ^ 2 ≤ R) : z.natAbs ≤ ⌈R⌉₊ := by
  have h1 : ((z.natAbs : ℤ) : ℚ) ≤ ((z : ℚ)) ^ 2 := by
    have : (z.natAbs : ℤ) ≤ z ^ 2 := Int.natAbs_le_self_sq z
    exact_mod_cast this
  have h2 : (z.natAbs : ℚ) ≤ R := by
    have : ((z.natAbs : ℤ) : ℚ) = (z.natAbs : ℚ) := Int.cast_natCast _
    linarith
  exact_mod_cast h2.trans (Nat.le_ceil R)

theorem q15_finite_embeddingDatum (ha : a < 0) (hb : b < 0) (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hfg : Λ.FG) (t n : ℤ) :
    Finite (EmbeddingDatum Λ t n) := by
  classical
  obtain ⟨M, hM0, hM⟩ := q15_exists_den Λ hfg
  have hMq : (M : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hM0

  have hapos : 0 < -a := by linarith
  have hbpos : 0 < -b := by linarith
  have habpos : 0 < a * b := by nlinarith
  set R : ℚ := (M : ℚ) ^ 2 * ((t : ℚ) ^ 2 + 2 * |(n : ℚ)|) * (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b)) with hR
  set N : ℕ := ⌈R⌉₊ with hN
  let S : Finset ℤ := Finset.Icc (-(N : ℤ)) N
  let g : ℤ × ℤ × ℤ × ℤ → ℍ[ℚ, a, b] := fun z => ⟨(z.1 : ℚ) / M, (z.2.1 : ℚ) / M, (z.2.2.1 : ℚ) / M, (z.2.2.2 : ℚ) / M⟩
  have hfin : Set.Finite (g '' ((S ×ˢ S ×ˢ S ×ˢ S : Finset (ℤ × ℤ × ℤ × ℤ)) : Set (ℤ × ℤ × ℤ × ℤ))) :=
    (Finset.finite_toSet _).image g
  have hsub : {x : ℍ[ℚ, a, b] | x ∈ Λ ∧ IsQuadraticDatum t n x} ⊆ g '' ((S ×ˢ S ×ˢ S ×ˢ S : Finset (ℤ × ℤ × ℤ × ℤ)) : Set _) := by
    rintro x ⟨hxΛ, hq⟩
    obtain ⟨⟨z0, h0⟩, ⟨z1, h1⟩, ⟨z2, h2⟩, ⟨z3, h3⟩⟩ := hM x hxΛ
    obtain ⟨bre, bI, bJ, bK⟩ := q15_datum_bounds ha hb hq
    have hT : 0 ≤ (t : ℚ) ^ 2 + 2 * |(n : ℚ)| := by positivity
    have hF : 1 ≤ (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b)) := by
      have : 0 ≤ 1 / (-a) + 1 / (-b) + 1 / (a * b) := by positivity
      linarith

    have hz0 : ((z0 : ℚ)) ^ 2 ≤ R := by
      rw [← h0, mul_pow, hR]
      have : x.re ^ 2 ≤ ((t : ℚ) ^ 2 + 2 * |(n : ℚ)|) * (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b)) := by nlinarith
      calc (M : ℚ) ^ 2 * x.re ^ 2 ≤ (M : ℚ) ^ 2 * (((t : ℚ) ^ 2 + 2 * |(n : ℚ)|) * (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b))) :=
            mul_le_mul_of_nonneg_left this (sq_nonneg _)
        _ = _ := by ring
    have key : ∀ (c : ℚ) (y : ℚ), 0 < c → c * y ^ 2 ≤ |(n : ℚ)| → 1 / c ≤ (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b)) →
        ∀ z : ℤ, (M : ℚ) * y = z → ((z : ℚ)) ^ 2 ≤ R := by
      intro c y hc hcy hcF z hz
      rw [← hz, mul_pow, hR]
      have hy : y ^ 2 ≤ |(n : ℚ)| * (1 / c) := by
        rw [mul_one_div, le_div_iff₀ hc]; linarith
      have : y ^ 2 ≤ ((t : ℚ) ^ 2 + 2 * |(n : ℚ)|) * (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b)) := by
        calc y ^ 2 ≤ |(n : ℚ)| * (1 / c) := hy
          _ ≤ ((t : ℚ) ^ 2 + 2 * |(n : ℚ)|) * (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b)) := by
              apply mul_le_mul _ hcF (by positivity) hT
              linarith [abs_nonneg (n : ℚ), sq_nonneg (t : ℚ)]
      calc (M : ℚ) ^ 2 * y ^ 2 ≤ (M : ℚ) ^ 2 * (((t : ℚ) ^ 2 + 2 * |(n : ℚ)|) * (1 + 1 / (-a) + 1 / (-b) + 1 / (a * b))) :=
            mul_le_mul_of_nonneg_left this (sq_nonneg _)
        _ = _ := by ring
    have hFa : 1 / (-a) ≤ 1 + 1 / (-a) + 1 / (-b) + 1 / (a * b) := by
      have : 0 ≤ 1 / (-b) + 1 / (a * b) := by positivity
      linarith
    have hFb : 1 / (-b) ≤ 1 + 1 / (-a) + 1 / (-b) + 1 / (a * b) := by
      have : 0 ≤ 1 / (-a) + 1 / (a * b) := by positivity
      linarith
    have hFab : 1 / (a * b) ≤ 1 + 1 / (-a) + 1 / (-b) + 1 / (a * b) := by
      have : 0 ≤ 1 / (-a) + 1 / (-b) := by positivity
      linarith
    have hz1 := key (-a) x.imI hapos bI hFa z1 h1
    have hz2 := key (-b) x.imJ hbpos bJ hFb z2 h2
    have hz3 := key (a * b) x.imK habpos bK hFab z3 h3
    have memS : ∀ z : ℤ, ((z : ℚ)) ^ 2 ≤ R → z ∈ S := by
      intro z hz
      have h := q15_natAbs_le_of_sq_le hz
      rw [Finset.mem_Icc]
      constructor <;> omega
    refine ⟨(z0, z1, z2, z3), ?_, ?_⟩
    · simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe]
      exact ⟨memS z0 hz0, memS z1 hz1, memS z2 hz2, memS z3 hz3⟩
    · ext
      · show (z0 : ℚ) / M = x.re
        rw [← h0, mul_div_cancel_left₀ _ hMq]
      · show (z1 : ℚ) / M = x.imI
        rw [← h1, mul_div_cancel_left₀ _ hMq]
      · show (z2 : ℚ) / M = x.imJ
        rw [← h2, mul_div_cancel_left₀ _ hMq]
      · show (z3 : ℚ) / M = x.imK
        rw [← h3, mul_div_cancel_left₀ _ hMq]
  have hsetfin : Set.Finite {x : ℍ[ℚ, a, b] | x ∈ Λ ∧ IsQuadraticDatum t n x} := hfin.subset hsub
  exact hsetfin.to_subtype

end FiniteData

open scoped Quaternion in
theorem solution
    {a b : ℚ} (ha : a < 0) (hb : b < 0) (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hfg : Λ.FG) (t n : ℤ) :
    Finite (QuaternionAlgebra.EmbeddingDatum Λ t n) :=
  q15_finite_embeddingDatum ha hb Λ hfg t n

end
