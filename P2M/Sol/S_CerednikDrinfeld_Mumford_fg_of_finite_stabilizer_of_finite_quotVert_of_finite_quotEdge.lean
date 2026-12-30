module
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Limits.Shapes.SingleObj
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.GroupAction.SubMulAction.Combination
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.LinearAlgebra.Projectivization.Action
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.LocallyConstant.Algebra
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Exact
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Quiver.Covering
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Set.PowersetCard
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.SpecificGroups.Alternating.MaximalSubgroups
import Mathlib.GroupTheory.Transfer
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Center
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.IsDiag
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Congruence.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.Invariant.Galois
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
public import Definitions.Def_CerednikDrinfeld_MumfordPeriod
import Definitions.Def_CerednikDrinfeld_Ribbon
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
namespace P2MW.S_CerednikDrinfeld_Mumford_fg_of_finite_stabilizer_of_finite_quotVert_of_finite_quotEdge

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.Mumford

namespace TreeLatticeFG13

open MulAction

variable {G : Type} [Group G] {W : Type} [MulAction G W]

theorem exists_smul_out_eq (w : W) :
    ∃ g : G, g • (Quotient.mk (orbitRel G W) w : orbitRel.Quotient G W).out = w := by
  have h : (Quotient.mk (orbitRel G W) ((Quotient.mk (orbitRel G W) w : orbitRel.Quotient G W).out)
      : orbitRel.Quotient G W) = Quotient.mk (orbitRel G W) w := Quotient.out_eq _
  have := MulAction.mem_orbit_iff.1 (Quotient.exact h)
  obtain ⟨g, hg⟩ := this
  exact ⟨g⁻¹, by rw [← hg, inv_smul_smul]⟩

theorem out_eq_out_of_smul_eq (q q' : orbitRel.Quotient G W) (g : G) (h : g • q.out = q'.out) : q = q' := by
  rw [← Quotient.out_eq q, ← Quotient.out_eq q']
  apply Quotient.sound
  exact MulAction.mem_orbit_iff.2 ⟨g⁻¹, by rw [← h, inv_smul_smul]⟩

end TreeLatticeFG13

open TreeLatticeFG13 MulAction in
theorem solution
    {G : Type} [Group G] {W : Type} [MulAction G W] (𝒯 : SimpleGraph W) [GraphAction G 𝒯]
    (hconn : 𝒯.Connected)
    (hstab : ∀ w : W, Finite (MulAction.stabilizer G w))
    (hV : Finite (QuotVert G W)) (hE : Finite (QuotEdge G 𝒯)) :
    Group.FG G := by
  classical

  let r : QuotVert G W → W := fun q => q.out
  let qv : W → QuotVert G W := fun w => Quotient.mk (orbitRel G W) w
  have hr : ∀ q, qv (r q) = q := fun q => Quotient.out_eq q
  choose σ hσ using fun w : W => exists_smul_out_eq (G := G) w

  let rd : QuotEdge G 𝒯 → 𝒯.Dart := fun e => e.out
  let A : QuotEdge G 𝒯 → G := fun e => σ (rd e).fst
  let B : QuotEdge G 𝒯 → G := fun e => σ (rd e).snd

  let X : Set G := (⋃ q : QuotVert G W, (stabilizer G (r q) : Set G)) ∪ (Set.range A ∪ Set.range B)
  have hXfin : X.Finite := by
    refine Set.Finite.union ?_ ((Set.finite_range A).union (Set.finite_range B))
    haveI : Fintype (QuotVert G W) := Fintype.ofFinite _
    exact Set.finite_iUnion fun q => Set.toFinite _
  let H : Subgroup G := Subgroup.closure X
  have hstabH : ∀ q, stabilizer G (r q) ≤ H := by
    intro q g hg
    exact Subgroup.subset_closure (Set.mem_union_left _ (Set.mem_iUnion.2 ⟨q, hg⟩))
  have hAH : ∀ e, A e ∈ H := fun e => Subgroup.subset_closure (Set.mem_union_right _ (Set.mem_union_left _ ⟨e, rfl⟩))
  have hBH : ∀ e, B e ∈ H := fun e => Subgroup.subset_closure (Set.mem_union_right _ (Set.mem_union_right _ ⟨e, rfl⟩))

  let P : W → Prop := fun v => ∃ h ∈ H, ∃ q : QuotVert G W, h • r q = v
  have hstep : ∀ v v' : W, 𝒯.Adj v v' → P v → P v' := by
    intro v v' hadj ⟨h, hh, q, hv⟩
    let δ : 𝒯.Dart := ⟨(v, v'), hadj⟩
    let e : QuotEdge G 𝒯 := Quotient.mk (orbitRel G 𝒯.Dart) δ

    have hδ : (Quotient.mk (orbitRel G 𝒯.Dart) (rd e) : QuotEdge G 𝒯) = e := Quotient.out_eq e
    obtain ⟨g, hg⟩ : ∃ g : G, g • rd e = δ := MulAction.mem_orbit_iff.1 (Quotient.exact hδ.symm)
    have hg1 : g • (rd e).fst = v := by
      have := congrArg (fun d : 𝒯.Dart => d.fst) hg; exact this
    have hg2 : g • (rd e).snd = v' := by
      have := congrArg (fun d : 𝒯.Dart => d.snd) hg; exact this

    have hA := hσ (rd e).fst
    have hB := hσ (rd e).snd

    have hq : qv (rd e).fst = q := by
      apply out_eq_out_of_smul_eq (G := G) _ _ (h⁻¹ * g * A e)
      show (h⁻¹ * g * A e) • r (qv (rd e).fst) = r q
      rw [mul_smul, mul_smul, hA, hg1, ← hv, inv_smul_smul]
    have hgH : g ∈ H := by
      have hs : h⁻¹ * g * A e ∈ stabilizer G (r q) := by
        rw [mem_stabilizer_iff, mul_smul, mul_smul, ← hq, hA, hg1, ← hv, inv_smul_smul, hq]
      have h1 := hstabH q hs
      have : g = h * (h⁻¹ * g * A e) * (A e)⁻¹ := by group
      rw [this]
      exact H.mul_mem (H.mul_mem hh h1) (H.inv_mem (hAH e))
    refine ⟨g * B e, H.mul_mem hgH (hBH e), qv (rd e).snd, ?_⟩
    rw [mul_smul, hB, hg2]

  obtain ⟨w₀⟩ := hconn.nonempty
  have hP0 : P (r (qv w₀)) := ⟨1, H.one_mem, qv w₀, one_smul _ _⟩
  have hwalk : ∀ (u w : W) (p : 𝒯.Walk u w), P u → P w := by
    intro u w p
    induction p with
    | nil => exact id
    | cons hadj p ih => exact fun hu => ih (hstep _ _ hadj hu)
  have hall : ∀ v : W, P v := by
    intro v
    obtain ⟨p⟩ := hconn.preconnected (r (qv w₀)) v
    exact hwalk _ _ p hP0

  have hHtop : H = ⊤ := by
    rw [eq_top_iff]
    intro g _
    obtain ⟨h, hh, q, hq⟩ := hall (g • r (qv w₀))
    have hq' : q = qv w₀ := by
      apply out_eq_out_of_smul_eq (G := G) _ _ (g⁻¹ * h)
      show (g⁻¹ * h) • r q = r (qv w₀)
      rw [mul_smul, hq, inv_smul_smul]
    have hs : h⁻¹ * g ∈ stabilizer G (r q) := by
      rw [mem_stabilizer_iff, mul_smul, hq', ← hq, inv_smul_smul, hq']
    have := hstabH q hs
    have e : g = h * (h⁻¹ * g) := by group
    rw [e]; exact H.mul_mem hh this
  exact (Group.fg_iff).2 ⟨X, hHtop, hXfin⟩
