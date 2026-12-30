module
import Batteries.Data.NameSet
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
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
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.CofilteredSystem
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Subobject.FactorThru
import Mathlib.CategoryTheory.Subobject.WellPowered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Hom
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_SchurMultiplierTrivial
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
namespace P2MW.S_Ihara_hasTrivialSchurMultiplier_of_dicyclic

open scoped commutatorElement

theorem solution
    {G : Type*} [Group G] (x y : G) (m : ℕ)
    (hx : orderOf x = 2 * m) (hy : y ^ 2 = x ^ m) (hconj : y * x * y⁻¹ = x⁻¹)
    (hgen : Subgroup.closure {x, y} = ⊤) :
    Ihara.HasTrivialSchurMultiplier G := by
  intro E _ π hπ hcent hcomm
  classical
  obtain ⟨X, hX⟩ := hπ x
  obtain ⟨Y, hY⟩ := hπ y

  have hc : ∀ z : E, π z = 1 → ∀ g : E, g * z = z * g := fun z hz g =>
    Subgroup.mem_center_iff.mp (hcent (by rwa [MonoidHom.mem_ker])) g
  have hcC : ∀ z : E, π z = 1 → ∀ g : E, Commute z g := fun z hz g => (hc z hz g).symm

  set z₂ : E := Y * X * Y⁻¹ * X with hz₂_def
  set z₁ : E := X ^ m * (Y ^ 2)⁻¹ with hz₁_def
  have hz₂ : π z₂ = 1 := by
    simp only [hz₂_def, map_mul, map_inv, hX, hY, hconj, inv_mul_cancel]
  have hz₁ : π z₁ = 1 := by
    simp only [hz₁_def, map_mul, map_inv, map_pow, hX, hY, hy, mul_inv_cancel]
  have hc₂ : ∀ g : E, g * z₂ = z₂ * g := hc z₂ hz₂
  have hc₁ : ∀ g : E, g * z₁ = z₁ * g := hc z₁ hz₁
  have hcinv : ∀ g : E, g * z₂⁻¹ = z₂⁻¹ * g := fun g =>
    Subgroup.mem_center_iff.mp
      (inv_mem (Subgroup.mem_center_iff.mpr hc₂ : z₂ ∈ Subgroup.center E)) g

  have hYXY : Y * X * Y⁻¹ = z₂ * X⁻¹ := by
    rw [hz₂_def]; group
  have hYXinvY : Y * X⁻¹ * Y⁻¹ = X * z₂⁻¹ := by
    calc Y * X⁻¹ * Y⁻¹ = (Y * X * Y⁻¹)⁻¹ := by group
      _ = (z₂ * X⁻¹)⁻¹ := by rw [hYXY]
      _ = X * z₂⁻¹ := by group

  set v : E := z₂⁻¹ * X ^ 2 with hv_def
  have hπv : π v = x ^ 2 := by
    simp only [hv_def, map_mul, map_inv, map_pow, hz₂, hX, inv_one, one_mul]
  have hcomXY : ⁅X, Y⁆ = v := by
    calc ⁅X, Y⁆ = X * (Y * X⁻¹ * Y⁻¹) := by rw [commutatorElement_def]; group
      _ = X * (X * z₂⁻¹) := by rw [hYXinvY]
      _ = (X * X) * z₂⁻¹ := by group
      _ = z₂⁻¹ * (X * X) := hcinv (X * X)
      _ = v := by rw [hv_def, pow_two]
  have hXv : X * v * X⁻¹ = v := by
    calc X * v * X⁻¹ = (X * z₂⁻¹) * X ^ 2 * X⁻¹ := by rw [hv_def]; group
      _ = (z₂⁻¹ * X) * X ^ 2 * X⁻¹ := by rw [hcinv X]
      _ = v := by rw [hv_def]; group
  have hYv : Y * v * Y⁻¹ = v⁻¹ := by
    calc Y * v * Y⁻¹ = (Y * z₂⁻¹) * X ^ 2 * Y⁻¹ := by rw [hv_def]; group
      _ = (z₂⁻¹ * Y) * X ^ 2 * Y⁻¹ := by rw [hcinv Y]
      _ = z₂⁻¹ * ((Y * X * Y⁻¹) * (Y * X * Y⁻¹)) := by rw [pow_two]; group
      _ = z₂⁻¹ * ((z₂ * X⁻¹) * (z₂ * X⁻¹)) := by rw [hYXY]
      _ = X⁻¹ * (z₂ * X⁻¹) := by group
      _ = X⁻¹ * (X⁻¹ * z₂) := by rw [hc₂ X⁻¹]
      _ = v⁻¹ := by rw [hv_def]; group

  have hXm : z₁ * Y ^ 2 = X ^ m := by
    rw [hz₁_def]; group
  have hconjA : Y * X ^ m * Y⁻¹ = z₂ ^ m * (X⁻¹) ^ m := by
    have hcomm : Commute z₂ X⁻¹ := (hc₂ X⁻¹).symm
    rw [← hcomm.mul_pow, ← hYXY, conj_pow]
  have hconjB : Y * X ^ m * Y⁻¹ = X ^ m := by
    calc Y * X ^ m * Y⁻¹ = (Y * z₁) * Y ^ 2 * Y⁻¹ := by rw [← hXm]; group
      _ = (z₁ * Y) * Y ^ 2 * Y⁻¹ := by rw [hc₁ Y]
      _ = z₁ * Y ^ 2 := by group
      _ = X ^ m := hXm
  have hX2m : X ^ m * X ^ m = z₂ ^ m := by
    have h : X ^ m = z₂ ^ m * (X⁻¹) ^ m := hconjB.symm.trans hconjA
    calc X ^ m * X ^ m = z₂ ^ m * (X⁻¹) ^ m * X ^ m := congrArg (· * X ^ m) h
      _ = z₂ ^ m := by rw [inv_pow, inv_mul_cancel_right]
  have hvm : v ^ m = 1 := by
    have hcomm : Commute z₂⁻¹ (X ^ 2) := (hcinv (X ^ 2)).symm
    calc v ^ m = (z₂⁻¹) ^ m * (X ^ 2) ^ m := by rw [hv_def]; exact hcomm.mul_pow m
      _ = (z₂⁻¹) ^ m * (X ^ m * X ^ m) := by rw [← pow_mul, ← pow_add, two_mul]
      _ = 1 := by rw [hX2m, inv_pow, inv_mul_cancel]

  set S : Set E := {X, Y} ∪ (π.ker : Set E) with hS_def
  have hS : Subgroup.closure S = ⊤ := by
    refine eq_top_iff.mpr fun e _ => ?_
    have he : π e ∈ (Subgroup.closure {X, Y}).map π := by
      rw [MonoidHom.map_closure, Set.image_pair, hX, hY, hgen]
      exact Subgroup.mem_top _
    obtain ⟨e₀, he₀, hee₀⟩ := Subgroup.mem_map.mp he
    have h1 : e₀ ∈ Subgroup.closure S :=
      Subgroup.closure_mono Set.subset_union_left he₀
    have h2 : e₀⁻¹ * e ∈ Subgroup.closure S := by
      refine Subgroup.subset_closure (Set.subset_union_right ?_)
      rw [SetLike.mem_coe, MonoidHom.mem_ker, map_mul, map_inv, hee₀, inv_mul_cancel]
    have := Subgroup.mul_mem _ h1 h2
    rwa [mul_inv_cancel_left] at this

  set N : Subgroup E := Subgroup.zpowers v with hN_def
  have hvN : v ∈ N := Subgroup.mem_zpowers v
  have hgood : ∀ g : E, g * v * g⁻¹ ∈ N ∧ g⁻¹ * v * g ∈ N := by
    intro g
    have hg : g ∈ Subgroup.closure S := by rw [hS]; exact Subgroup.mem_top g
    induction hg using Subgroup.closure_induction with
    | mem s hs =>
      rcases hs with (rfl | rfl) | hs
      ·
        have h' : s⁻¹ * v * s = v := by
          calc s⁻¹ * v * s = s⁻¹ * (s * v * s⁻¹) * s := by rw [hXv]
            _ = v := by group
        rw [hXv, h']
        exact ⟨hvN, hvN⟩
      ·
        have h' : s⁻¹ * v * s = v⁻¹ := by
          have h1 : s⁻¹ * v⁻¹ * s = v := by
            calc s⁻¹ * v⁻¹ * s = s⁻¹ * (s * v * s⁻¹) * s := by rw [hYv]
              _ = v := by group
          calc s⁻¹ * v * s = (s⁻¹ * v⁻¹ * s)⁻¹ := by group
            _ = v⁻¹ := by rw [h1]
        rw [hYv, h']
        exact ⟨inv_mem hvN, inv_mem hvN⟩
      ·
        have hs' : π s = 1 := MonoidHom.mem_ker.mp hs
        have h1 : s * v * s⁻¹ = v := by rw [← hc s hs' v]; group
        have h2 : s⁻¹ * v * s = v := by rw [mul_assoc, hc s hs' v]; group
        rw [h1, h2]
        exact ⟨hvN, hvN⟩
    | one => simpa using hvN
    | mul a b _ _ iha ihb =>
      obtain ⟨ta, hta⟩ := Subgroup.mem_zpowers_iff.mp iha.2
      obtain ⟨tb, htb⟩ := Subgroup.mem_zpowers_iff.mp ihb.1
      constructor
      · have : a * b * v * (a * b)⁻¹ = (a * v * a⁻¹) ^ tb := by
          rw [conj_zpow, htb]; group
        rw [this]
        exact Subgroup.zpow_mem _ iha.1 tb
      · have : (a * b)⁻¹ * v * (a * b) = (b⁻¹ * v * b) ^ ta := by
          have h := conj_zpow (a := b⁻¹) (b := v) (i := ta)
          rw [inv_inv] at h
          rw [h, hta]; group
        rw [this]
        exact Subgroup.zpow_mem _ ihb.2 ta
    | inv a _ ih =>
      rw [inv_inv]
      exact ⟨ih.2, ih.1⟩

  haveI hN : N.Normal := by
    refine ⟨fun n hn g => ?_⟩
    obtain ⟨t, rfl⟩ := Subgroup.mem_zpowers_iff.mp hn
    rw [← conj_zpow]
    exact Subgroup.zpow_mem _ (hgood g).1 t
  let φ : E →* E ⧸ N := QuotientGroup.mk' N
  have hφXY : Commute (φ X) (φ Y) := by
    rw [← commutatorElement_eq_one_iff_commute, ← map_commutatorElement, hcomXY]
    exact (QuotientGroup.eq_one_iff v).mpr hvN
  have hSS : ∀ s ∈ S, ∀ t ∈ S, Commute (φ s) (φ t) := by
    intro s hs t ht
    rcases hs with (rfl | rfl) | hs
    · rcases ht with (rfl | rfl) | ht
      · exact Commute.refl _
      · exact hφXY
      · exact ((hcC t (MonoidHom.mem_ker.mp ht) s).map φ).symm
    · rcases ht with (rfl | rfl) | ht
      · exact hφXY.symm
      · exact Commute.refl _
      · exact ((hcC t (MonoidHom.mem_ker.mp ht) s).map φ).symm
    · exact (hcC s (MonoidHom.mem_ker.mp hs) t).map φ
  have hS1 : ∀ s ∈ S, ∀ b : E, Commute (φ s) (φ b) := by
    intro s hs b
    have hb : b ∈ Subgroup.closure S := by rw [hS]; exact Subgroup.mem_top b
    induction hb using Subgroup.closure_induction with
    | mem t ht => exact hSS s hs t ht
    | one => rw [map_one]; exact Commute.one_right _
    | mul a b _ _ iha ihb => rw [map_mul]; exact iha.mul_right ihb
    | inv a _ ih => rw [map_inv]; exact ih.inv_right
  have hS2 : ∀ a b : E, Commute (φ a) (φ b) := by
    intro a b
    have ha : a ∈ Subgroup.closure S := by rw [hS]; exact Subgroup.mem_top a
    induction ha using Subgroup.closure_induction with
    | mem s hs => exact hS1 s hs b
    | one => rw [map_one]; exact Commute.one_left _
    | mul a a' _ _ iha iha' => rw [map_mul]; exact iha.mul_left iha'
    | inv a _ ih => rw [map_inv]; exact ih.inv_left
  have hcommN : commutator E ≤ N := by
    rw [commutator_eq_closure, Subgroup.closure_le]
    rintro g ⟨a, b, rfl⟩
    refine (QuotientGroup.eq_one_iff _).mp ?_
    rw [← QuotientGroup.mk'_apply, map_commutatorElement, commutatorElement_eq_one_iff_commute]
    exact hS2 a b

  refine (Subgroup.eq_bot_iff_forall _).mpr fun a ha => ?_
  obtain ⟨t, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hcommN (hcomm ha))
  have hπa : x ^ ((2 : ℤ) * t) = 1 := by
    have h := MonoidHom.mem_ker.mp ha
    rwa [map_zpow, hπv, ← zpow_natCast, ← zpow_mul, Nat.cast_ofNat] at h
  have hdvd : ((2 * m : ℕ) : ℤ) ∣ 2 * t := by
    rw [← hx]; exact orderOf_dvd_iff_zpow_eq_one.mpr hπa
  have hmt : (m : ℤ) ∣ t := by
    rw [Nat.cast_mul, Nat.cast_ofNat] at hdvd
    exact (mul_dvd_mul_iff_left (by norm_num : (2 : ℤ) ≠ 0)).mp hdvd
  obtain ⟨s, rfl⟩ := hmt
  rw [zpow_mul, zpow_natCast, hvm, one_zpow]
