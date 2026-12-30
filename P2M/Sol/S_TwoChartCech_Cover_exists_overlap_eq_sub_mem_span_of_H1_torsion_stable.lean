module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Basic
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.AlgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SMul
import Mathlib.Geometry.Manifold.Algebra.Structures
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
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
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.Limits.Products
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicGeometry_TwoChartCech
import Lean.Compiler.LCNF.Main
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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TwoChartCech_Cover_exists_overlap_eq_sub_mem_span_of_H1_torsion_stable

namespace TwoChartLift

universe u v

open TwoChartCech

variable {R : Type u} [CommRing R]

theorem exists_lift_idem {A : Type v} [CommRing A] (q : A) (m : ℕ) (hm : 0 < m) (c : A)
    (hc : c * c - c ∈ Ideal.span {q}) :
    ∃ c' : A, c' - c ∈ Ideal.span {q} ∧ c' * c' - c' ∈ Ideal.span {q ^ m} := by

  have hle : Ideal.span {q ^ m} ≤ Ideal.span {q} :=
    Ideal.span_singleton_le_span_singleton.mpr (dvd_pow_self q hm.ne')
  let f : A ⧸ Ideal.span {q ^ m} →+* A ⧸ Ideal.span {q} := Ideal.Quotient.factor hle
  have hker : ∀ x ∈ RingHom.ker f, IsNilpotent x := by
    intro x hx
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective x
    have hx' : x ∈ Ideal.span {q} := by
      rw [RingHom.mem_ker, Ideal.Quotient.factor_mk, Ideal.Quotient.eq_zero_iff_mem] at hx
      exact hx
    obtain ⟨y, rfl⟩ := Ideal.mem_span_singleton'.mp hx'
    refine ⟨m, ?_⟩
    rw [← map_pow, Ideal.Quotient.eq_zero_iff_mem, mul_pow]
    exact Ideal.mem_span_singleton'.mpr ⟨y ^ m, rfl⟩
  have hidem : IsIdempotentElem (Ideal.Quotient.mk (Ideal.span {q}) c) := by
    rw [IsIdempotentElem, ← map_mul, ← sub_eq_zero, ← map_sub, Ideal.Quotient.eq_zero_iff_mem]
    exact hc
  have hrange : Ideal.Quotient.mk (Ideal.span {q}) c ∈ f.range :=
    ⟨Ideal.Quotient.mk _ c, Ideal.Quotient.factor_mk hle c⟩
  obtain ⟨e', he', hfe'⟩ := exists_isIdempotentElem_eq_of_ker_isNilpotent f hker _ hrange hidem
  obtain ⟨c', rfl⟩ := Ideal.Quotient.mk_surjective e'
  refine ⟨c', ?_, ?_⟩
  · rw [Ideal.Quotient.factor_mk] at hfe'
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero]
    exact hfe'
  · rw [IsIdempotentElem, ← map_mul] at he'
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero]
    exact he'

theorem sub_mem_of_idem {A : Type v} [CommRing A] (q : A) (m : ℕ) (x y : A)
    (hx : x * x - x ∈ Ideal.span {q ^ m}) (hy : y * y - y ∈ Ideal.span {q ^ m})
    (hxy : x - y ∈ Ideal.span {q}) : x - y ∈ Ideal.span {q ^ m} := by
  have hidem : ∀ z : A, z * z - z ∈ Ideal.span {q ^ m} →
      IsIdempotentElem (Ideal.Quotient.mk (Ideal.span {q ^ m}) z) := fun z hz => by
    rw [IsIdempotentElem, ← map_mul, ← sub_eq_zero, ← map_sub, Ideal.Quotient.eq_zero_iff_mem]
    exact hz
  have hnil : IsNilpotent (Ideal.Quotient.mk (Ideal.span {q ^ m}) x - Ideal.Quotient.mk (Ideal.span {q ^ m}) y) := by
    obtain ⟨z, hz⟩ := Ideal.mem_span_singleton'.mp hxy
    refine ⟨m, ?_⟩
    rw [← map_sub, ← map_pow, Ideal.Quotient.eq_zero_iff_mem, ← hz, mul_pow]
    exact Ideal.mem_span_singleton'.mpr ⟨z ^ m, rfl⟩
  have := eq_of_isNilpotent_sub_of_isIdempotentElem (hidem x hx) (hidem y hy) hnil
  rw [← sub_eq_zero, ← map_sub, Ideal.Quotient.eq_zero_iff_mem] at this
  exact this

variable (𝒰 : Cover.{u, v} R) (p : R)

theorem mem_span_algebraMap_iff {A : Type v} [CommRing A] [Algebra R A] (x : A) (k : ℕ) :
    x ∈ Ideal.span {algebraMap R A p ^ k} ↔ ∃ y : A, x = p ^ k • y := by
  rw [Ideal.mem_span_singleton']
  constructor
  · rintro ⟨y, rfl⟩; exact ⟨y, by rw [Algebra.smul_def, map_pow, mul_comm]⟩
  · rintro ⟨y, rfl⟩; exact ⟨y, by rw [Algebra.smul_def, map_pow, mul_comm]⟩

theorem main (n : ℕ)
    (htors : ∀ x : 𝒰.structureSheaf.H1, p ^ (n + 1) • x = 0 → p ^ n • x = 0)
    (c0 : 𝒰.A0) (c1 : 𝒰.A1)
    (h0 : c0 * c0 - c0 ∈ Ideal.span {algebraMap R 𝒰.A0 p})
    (h1 : c1 * c1 - c1 ∈ Ideal.span {algebraMap R 𝒰.A1 p})
    (h01 : 𝒰.ρ0 c0 - 𝒰.ρ1 c1 ∈ Ideal.span {algebraMap R 𝒰.A01 p}) :
    ∃ (a0 : 𝒰.A0) (a1 : 𝒰.A1), 𝒰.ρ0 a0 = 𝒰.ρ1 a1 ∧
      a0 - c0 ∈ Ideal.span {algebraMap R 𝒰.A0 p} ∧ a1 - c1 ∈ Ideal.span {algebraMap R 𝒰.A1 p} := by

  obtain ⟨c0', hc0', hc0'idem⟩ := exists_lift_idem (algebraMap R 𝒰.A0 p) (n + 1) n.succ_pos c0 h0
  obtain ⟨c1', hc1', hc1'idem⟩ := exists_lift_idem (algebraMap R 𝒰.A1 p) (n + 1) n.succ_pos c1 h1

  have hρ0 : 𝒰.ρ0 c0' * 𝒰.ρ0 c0' - 𝒰.ρ0 c0' ∈ Ideal.span {algebraMap R 𝒰.A01 p ^ (n + 1)} := by
    rw [← map_mul, ← map_sub, ← 𝒰.ρ0.commutes p, ← map_pow]
    have h := Ideal.mem_map_of_mem 𝒰.ρ0 hc0'idem
    rwa [Ideal.map_span, Set.image_singleton] at h
  have hρ1 : 𝒰.ρ1 c1' * 𝒰.ρ1 c1' - 𝒰.ρ1 c1' ∈ Ideal.span {algebraMap R 𝒰.A01 p ^ (n + 1)} := by
    rw [← map_mul, ← map_sub, ← 𝒰.ρ1.commutes p, ← map_pow]
    have h := Ideal.mem_map_of_mem 𝒰.ρ1 hc1'idem
    rwa [Ideal.map_span, Set.image_singleton] at h
  have hdiff : 𝒰.ρ0 c0' - 𝒰.ρ1 c1' ∈ Ideal.span {algebraMap R 𝒰.A01 p} := by
    have e : 𝒰.ρ0 c0' - 𝒰.ρ1 c1' = 𝒰.ρ0 (c0' - c0) - 𝒰.ρ1 (c1' - c1) + (𝒰.ρ0 c0 - 𝒰.ρ1 c1) := by
      simp only [map_sub]; ring
    rw [e]
    refine Ideal.add_mem _ (Ideal.sub_mem _ ?_ ?_) h01
    · have := Ideal.mem_map_of_mem 𝒰.ρ0 hc0'
      rwa [Ideal.map_span, Set.image_singleton, AlgHom.commutes] at this
    · have := Ideal.mem_map_of_mem 𝒰.ρ1 hc1'
      rwa [Ideal.map_span, Set.image_singleton, AlgHom.commutes] at this
  have h01' : 𝒰.ρ0 c0' - 𝒰.ρ1 c1' ∈ Ideal.span {algebraMap R 𝒰.A01 p ^ (n + 1)} :=
    sub_mem_of_idem _ (n + 1) _ _ hρ0 hρ1 hdiff

  obtain ⟨y, hy⟩ := (mem_span_algebraMap_iff p _ (n + 1)).mp h01'
  let S := 𝒰.structureSheaf
  have hSd : ∀ (a : 𝒰.A0) (b : 𝒰.A1), S.cechDiff (a, b) = 𝒰.ρ1 b - 𝒰.ρ0 a := fun a b => by
    rw [TwoChartCech.Sections.cechDiff_apply]
    change ((1 : 𝒰.A01ˣ) : 𝒰.A01) * 𝒰.ρ1 b - 𝒰.ρ0 a = _
    rw [Units.val_one, one_mul]
  have htor : p ^ (n + 1) • (Submodule.Quotient.mk y : S.H1) = 0 := by
    rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero]
    refine ⟨(-c0', -c1'), ?_⟩
    rw [hSd, map_neg, map_neg, ← hy]
    ring
  have htor' := htors _ htor
  rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero] at htor'
  obtain ⟨⟨a, b⟩, hab⟩ := htor'
  rw [hSd] at hab

  refine ⟨c0' + p • a, c1' + p • b, ?_, ?_, ?_⟩
  · rw [← sub_eq_zero]
    have e : 𝒰.ρ0 (c0' + p • a) - 𝒰.ρ1 (c1' + p • b) =
        (𝒰.ρ0 c0' - 𝒰.ρ1 c1') - p • (𝒰.ρ1 b - 𝒰.ρ0 a) := by
      simp only [map_add, map_smul, smul_sub]; abel
    rw [e, hab, hy, smul_smul, ← pow_succ', sub_self]
  · rw [add_sub_right_comm]
    refine Ideal.add_mem _ hc0' ?_
    rw [Algebra.smul_def]
    exact Ideal.mul_mem_right _ _ (Ideal.subset_span rfl)
  · rw [add_sub_right_comm]
    refine Ideal.add_mem _ hc1' ?_
    rw [Algebra.smul_def]
    exact Ideal.mul_mem_right _ _ (Ideal.subset_span rfl)

end TwoChartLift

universe u v in
theorem solution
    {R : Type u} [CommRing R] (𝒰 : TwoChartCech.Cover.{u, v} R) (p : R) (n : ℕ)
    (htors : ∀ x : 𝒰.structureSheaf.H1, p ^ (n + 1) • x = 0 → p ^ n • x = 0)
    (c0 : 𝒰.A0) (c1 : 𝒰.A1)
    (h0 : c0 * c0 - c0 ∈ Ideal.span {algebraMap R 𝒰.A0 p})
    (h1 : c1 * c1 - c1 ∈ Ideal.span {algebraMap R 𝒰.A1 p})
    (h01 : 𝒰.ρ0 c0 - 𝒰.ρ1 c1 ∈ Ideal.span {algebraMap R 𝒰.A01 p}) :
    ∃ (a0 : 𝒰.A0) (a1 : 𝒰.A1), 𝒰.ρ0 a0 = 𝒰.ρ1 a1 ∧
      a0 - c0 ∈ Ideal.span {algebraMap R 𝒰.A0 p} ∧ a1 - c1 ∈ Ideal.span {algebraMap R 𝒰.A1 p} :=
  TwoChartLift.main 𝒰 p n htors c0 c1 h0 h1 h01
