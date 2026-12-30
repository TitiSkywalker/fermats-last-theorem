module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.Schreier
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.Prod
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Transfer
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.TopCat.Limits.Products
import Mathlib.Topology.MetricSpace.Cover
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
namespace P2MW.S_Ihara_hasTrivialSchurMultiplier_of_sylow

open scoped commutatorElement

namespace IharaSylowReduction

theorem commutatorElement_mul_central_left {E : Type*} [Group E] {z : E}
    (hz : z ∈ Subgroup.center E) (a b : E) : ⁅a * z, b⁆ = ⁅a, b⁆ := by
  have hc : ∀ g : E, g * z = z * g := fun g => Subgroup.mem_center_iff.mp hz g
  rw [commutatorElement_def, commutatorElement_def, mul_inv_rev, mul_assoc a z b, ← hc b]
  group

theorem commutatorElement_mul_central_right {E : Type*} [Group E] {z : E}
    (hz : z ∈ Subgroup.center E) (a b : E) : ⁅a, b * z⁆ = ⁅a, b⁆ := by
  have hc : ∀ g : E, g * z = z * g := fun g => Subgroup.mem_center_iff.mp hz g
  rw [commutatorElement_def, commutatorElement_def, mul_inv_rev, mul_assoc a (b * z) a⁻¹,
    mul_assoc b z a⁻¹, ← hc a⁻¹]
  group

theorem finite_of_stem {E G : Type*} [Group E] [Group G] [Finite G] (π : E →* G)
    (hπ : Function.Surjective π) (hcent : π.ker ≤ Subgroup.center E)
    (hcomm : π.ker ≤ commutator E) : Finite E := by
  classical
  have hidx : π.ker.FiniteIndex := by
    refine ⟨?_⟩
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hπ]
    exact Nat.card_pos.ne'
  haveI hZ : (Subgroup.center E).FiniteIndex :=
    ⟨fun h0 => hidx.1 (Nat.eq_zero_of_zero_dvd (h0 ▸ Subgroup.index_dvd_of_le hcent))⟩
  have hcs : (commutatorSet E).Finite := by
    let f : (E ⧸ Subgroup.center E) × (E ⧸ Subgroup.center E) → E :=
      fun q => ⁅q.1.out, q.2.out⁆
    refine (Set.finite_range f).subset ?_
    rintro g ⟨a, b, rfl⟩
    refine ⟨((a : E ⧸ Subgroup.center E), (b : E ⧸ Subgroup.center E)), ?_⟩
    obtain ⟨za, hza⟩ := QuotientGroup.mk_out_eq_mul (Subgroup.center E) a
    obtain ⟨zb, hzb⟩ := QuotientGroup.mk_out_eq_mul (Subgroup.center E) b
    show ⁅(a : E ⧸ Subgroup.center E).out, (b : E ⧸ Subgroup.center E).out⁆ = ⁅a, b⁆
    rw [hza, hzb, commutatorElement_mul_central_left za.2,
      commutatorElement_mul_central_right zb.2]
  haveI : Finite (commutatorSet E) := hcs.to_subtype
  haveI : Finite (commutator E) := inferInstance
  haveI : Finite π.ker :=
    Finite.of_injective (Subgroup.inclusion hcomm) (Subgroup.inclusion_injective hcomm)
  haveI : Finite (E ⧸ π.ker) := Subgroup.finite_quotient_of_finiteIndex
  exact Finite.of_subgroup_quotient π.ker

theorem central_pow_index_mem_commutator {E : Type*} [Group E]
    (H : Subgroup E) [H.FiniteIndex] {x : E}
    (hcent : x ∈ Subgroup.center E) (hxH : x ∈ H) (hxcomm : x ∈ commutator E) :
    (⟨x, hxH⟩ : ↥H) ^ H.index ∈ commutator ↥H := by
  classical
  have hkey : ∀ (k : ℕ) (g₀ : E), g₀⁻¹ * x ^ k * g₀ ∈ H →
      g₀⁻¹ * x ^ k * g₀ = x ^ k := by
    intro k g₀ _
    have hxc : x ^ k ∈ Subgroup.center E := Subgroup.pow_mem _ hcent k
    rw [mul_assoc, ← Subgroup.mem_center_iff.mp hxc g₀, inv_mul_cancel_left]
  have htr := MonoidHom.transfer_eq_pow
    (Abelianization.of : ↥H →* Abelianization ↥H) x hkey
  have hker : MonoidHom.transfer (Abelianization.of : ↥H →* Abelianization ↥H)
      x = 1 :=
    MonoidHom.mem_ker.mp
      (Abelianization.commutator_subset_ker
        (MonoidHom.transfer (Abelianization.of : ↥H →* Abelianization ↥H))
        hxcomm)
  rw [htr] at hker
  have hmem : (⟨x ^ H.index, pow_mem hxH H.index⟩ : ↥H) ∈
      (Abelianization.of : ↥H →* Abelianization ↥H).ker :=
    MonoidHom.mem_ker.mpr hker
  rw [Abelianization.ker_of] at hmem
  have heq : (⟨x, hxH⟩ : ↥H) ^ H.index =
      (⟨x ^ H.index, pow_mem hxH H.index⟩ : ↥H) :=
    Subtype.ext (by simp)
  rw [heq]
  exact hmem

universe u in

theorem eq_one_of_mem_sylow_of_mem_ker {G : Type u} [Group G] [Finite G]
    (h : ∀ (p : ℕ) [Fact p.Prime] (P : Sylow p G),
      Ihara.HasTrivialSchurMultiplier ↥(P : Subgroup G))
    {E : Type u} [Group E] [Finite E] (π : E →* G)
    (hπ : Function.Surjective π) (hcent : π.ker ≤ Subgroup.center E)
    (hcomm : π.ker ≤ commutator E)
    (p : ℕ) [Fact p.Prime] (S : Sylow p E) {x : E} (hxS : x ∈ (S : Subgroup E))
    (hx1 : π x = 1) : x = 1 := by
  classical
  let ρ : ↥(S : Subgroup E) →* ↥((S : Subgroup E).map π) := π.subgroupMap S
  have hρsurj : Function.Surjective ρ := π.subgroupMap_surjective S
  have htriv : Ihara.HasTrivialSchurMultiplier ↥((S : Subgroup E).map π) :=
    h p (S.mapSurjective hπ)

  have hkerπ : ∀ y : ↥(S : Subgroup E), y ∈ ρ.ker → (y : E) ∈ π.ker := by
    intro y hy
    rw [MonoidHom.mem_ker] at hy ⊢
    have := congrArg Subtype.val hy
    simpa [ρ] using this
  have hker_cent : ρ.ker ≤ Subgroup.center _ := by
    intro y hy
    have hyc : (y : E) ∈ Subgroup.center E := hcent (hkerπ y hy)
    rw [Subgroup.mem_center_iff] at hyc ⊢
    intro g
    exact Subtype.ext (hyc g)
  have hker_comm : ρ.ker ≤ commutator _ := by
    intro y hy
    have hyk : (y : E) ∈ π.ker := hkerπ y hy
    have hyc : (y : E) ∈ Subgroup.center E := hcent hyk
    have hycomm : (y : E) ∈ commutator E := hcomm hyk
    have hpow := central_pow_index_mem_commutator (S : Subgroup E) hyc y.2 hycomm

    obtain ⟨k, hk⟩ := S.isPGroup' y
    have hnd : ¬ p ∣ (S : Subgroup E).index := S.not_dvd_index
    have hcop : ((S : Subgroup E).index).Coprime (orderOf y) :=
      (Nat.Coprime.pow_right k
        ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hnd).symm).coprime_dvd_right
        (orderOf_dvd_of_pow_eq_one hk)
    obtain ⟨m, hm⟩ := exists_pow_eq_self_of_coprime hcop
    rw [← hm]
    exact Subgroup.pow_mem _ hpow m
  have hbot : ρ.ker = ⊥ := htriv _ ρ hρsurj hker_cent hker_comm
  have hxker : (⟨x, hxS⟩ : ↥(S : Subgroup E)) ∈ ρ.ker := by
    rw [MonoidHom.mem_ker]
    exact Subtype.ext (by simpa [ρ] using hx1)
  rw [hbot, Subgroup.mem_bot] at hxker
  exact congrArg Subtype.val hxker

end IharaSylowReduction

open IharaSylowReduction in
theorem solution
    {G : Type*} [Group G] [Finite G]
    (h : ∀ (p : ℕ) [Fact p.Prime] (P : Sylow p G),
      Ihara.HasTrivialSchurMultiplier ↥(P : Subgroup G)) :
    Ihara.HasTrivialSchurMultiplier G := by
  intro E _ π hπ hcent hcomm
  classical
  haveI : Finite E := finite_of_stem π hπ hcent hcomm
  refine (Subgroup.eq_bot_iff_forall _).mpr ?_
  intro a ha
  rw [MonoidHom.mem_ker] at ha
  by_contra hne
  have hord : orderOf a ≠ 1 := fun h1 => hne (orderOf_eq_one_iff.mp h1)
  haveI hpp : Fact (orderOf a).minFac.Prime := ⟨Nat.minFac_prime hord⟩
  set p := (orderOf a).minFac with hp
  have hpd : p ∣ orderOf a := Nat.minFac_dvd _
  set b := a ^ (orderOf a / p) with hb_def
  have hb : orderOf b = p := orderOf_pow_orderOf_div (orderOf_pos a).ne' hpd
  have hb1 : π b = 1 := by rw [hb_def, map_pow, ha, one_pow]
  have hpg : IsPGroup p (Subgroup.zpowers b) := by
    rintro ⟨g, hg⟩
    obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hg
    refine ⟨1, Subtype.ext ?_⟩
    show (b ^ i) ^ p ^ 1 = 1
    rw [pow_one, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, ← hb,
      pow_orderOf_eq_one, one_zpow]
  obtain ⟨S, hS⟩ := hpg.exists_le_sylow
  have hbS : b ∈ (S : Subgroup E) := hS (Subgroup.mem_zpowers b)
  have hb_one : b = 1 :=
    eq_one_of_mem_sylow_of_mem_ker h π hπ hcent hcomm p S hbS hb1
  rw [hb_one, orderOf_one] at hb
  exact hpp.out.one_lt.ne' hb.symm
