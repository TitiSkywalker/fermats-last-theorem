module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Ext.Finite
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.Fin.Fin2
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Basis.MulOpposite
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Multilinear.FiniteDimensional
import Mathlib.LinearAlgebra.PiTensorProduct.Finite
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.IsValuedIn
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Order
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.Finite
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.Lattice
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Grassmannian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_ArtinL_Abelian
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
namespace P2MW.S_ArtinL_Abelian_induced_apply_isConj_eq_nPlus_sub_nMinus

set_option autoImplicit false

noncomputable section

open NumberField NumberField.InfinitePlace
open scoped Classical

universe u

namespace ArtinArchProof

variable {F : Type u} [Field F] [NumberField F] [IsGalois ℚ F]

theorem comp_bijective (φ : F →+* ℂ) :
    Function.Bijective fun y : F ≃ₐ[ℚ] F => φ.comp (y : F →+* F) := by
  have hinj : Function.Injective fun y : F ≃ₐ[ℚ] F => φ.comp (y : F →+* F) := by
    intro y y' h
    apply AlgEquiv.ext
    intro z
    exact φ.injective (RingHom.congr_fun h z)
  refine (Fintype.bijective_iff_injective_and_card _).mpr ⟨hinj, ?_⟩
  rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank, NumberField.Embeddings.card]

theorem exists_eq_comp (φ φ' : F →+* ℂ) : ∃ y : F ≃ₐ[ℚ] F, φ' = φ.comp (y : F →+* F) := by
  obtain ⟨y, hy⟩ := (comp_bijective φ).2 φ'
  exact ⟨y, hy.symm⟩

omit [IsGalois ℚ F] in

theorem mul_self_eq_one_of_isConj {φ : F →+* ℂ} {σ : F ≃ₐ[ℚ] F}
    (hσ : ComplexEmbedding.IsConj φ σ) : σ * σ = 1 := by
  apply AlgEquiv.ext
  intro z
  rw [AlgEquiv.mul_apply, AlgEquiv.one_apply]
  exact ComplexEmbedding.isConj_apply_apply hσ z

variable (H : Subgroup (F ≃ₐ[ℚ] F))

abbrev fixK : IntermediateField ℚ F := IntermediateField.fixedField H

def emb (φ : F →+* ℂ) (x : F ≃ₐ[ℚ] F) : fixK H →+* ℂ :=
  (φ.comp (x : F →+* F)).comp (algebraMap (fixK H) F)

omit [IsGalois ℚ F] in
theorem emb_apply (φ : F →+* ℂ) (x : F ≃ₐ[ℚ] F) (k : fixK H) : emb H φ x k = φ (x k) := rfl

omit [IsGalois ℚ F] in
theorem mem_iff_forall_apply (g : F ≃ₐ[ℚ] F) : g ∈ H ↔ ∀ k : fixK H, g k = k := by
  constructor
  · intro hg k
    exact k.2 ⟨g, hg⟩
  · intro hg
    rw [← IntermediateField.fixingSubgroup_fixedField H, IntermediateField.mem_fixingSubgroup_iff]
    intro z hz
    exact hg ⟨z, hz⟩

omit [IsGalois ℚ F] in
theorem emb_eq_iff (φ : F →+* ℂ) (x y : F ≃ₐ[ℚ] F) : emb H φ x = emb H φ y ↔ x⁻¹ * y ∈ H := by
  rw [mem_iff_forall_apply]
  constructor
  · intro h k
    have hk := RingHom.congr_fun h k
    rw [emb_apply, emb_apply] at hk
    have hk' : x k = y k := φ.injective hk
    rw [AlgEquiv.mul_apply, ← hk']
    exact x.symm_apply_apply _
  · intro h
    apply RingHom.ext
    intro k
    rw [emb_apply, emb_apply]
    congr 1
    have hk := h k
    rw [AlgEquiv.mul_apply] at hk
    have := congrArg x hk
    rw [← AlgEquiv.mul_apply, mul_inv_cancel, AlgEquiv.one_apply] at this
    exact this.symm

omit [IsGalois ℚ F] in
theorem isReal_emb_iff {φ : F →+* ℂ} {σ : F ≃ₐ[ℚ] F} (hσ : ComplexEmbedding.IsConj φ σ)
    (x : F ≃ₐ[ℚ] F) : ComplexEmbedding.IsReal (emb H φ x) ↔ x⁻¹ * σ * x ∈ H := by
  have hx := hσ.comp x
  rw [mem_iff_forall_apply]
  constructor
  · intro hreal k
    apply (φ.comp (x : F →+* F)).injective
    rw [hx.eq]
    exact RingHom.congr_fun hreal k
  · intro h
    apply RingHom.ext
    intro k
    have h1 := hx.eq (k : F)
    rw [h k] at h1
    exact h1.symm

omit [IsGalois ℚ F] in

theorem card_fiber_le (φ : F →+* ℂ) (ρ : fixK H →+* ℂ) :
    (Finset.univ.filter fun x : F ≃ₐ[ℚ] F => emb H φ x = ρ).card ≤ Fintype.card H := by
  set S := Finset.univ.filter fun x : F ≃ₐ[ℚ] F => emb H φ x = ρ with hS
  rcases S.eq_empty_or_nonempty with hempty | ⟨x₀, hx₀⟩
  · rw [hempty, Finset.card_empty]
    exact Nat.zero_le _
  · rw [Finset.mem_filter] at hx₀
    have hmem : ∀ y ∈ S, x₀⁻¹ * y ∈ H := fun y hy => by
      rw [Finset.mem_filter] at hy
      exact (emb_eq_iff H φ x₀ y).mp (hx₀.2.trans hy.2.symm)
    rw [← Finset.card_univ]
    refine Finset.card_le_card_of_injOn (fun y => if hy : y ∈ S then ⟨x₀⁻¹ * y, hmem y hy⟩ else 1)
      (fun _ _ => Finset.mem_univ _) ?_
    intro y hy y' hy' h
    have hyS : y ∈ S := hy
    have hy'S : y' ∈ S := hy'
    simp only [dif_pos hyS, dif_pos hy'S, Subtype.mk.injEq] at h
    exact mul_left_cancel h

theorem card_gal_eq : Fintype.card (F ≃ₐ[ℚ] F) = Fintype.card (fixK H →+* ℂ) * Fintype.card H := by
  rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank, NumberField.Embeddings.card,
    ← Nat.card_eq_fintype_card (α := H), ← IntermediateField.finrank_fixedField_eq_card H,
    Module.finrank_mul_finrank]

theorem card_fiber_eq (φ : F →+* ℂ) (ρ : fixK H →+* ℂ) :
    (Finset.univ.filter fun x : F ≃ₐ[ℚ] F => emb H φ x = ρ).card = Fintype.card H := by
  have hsum : ∑ ρ' : fixK H →+* ℂ, (Finset.univ.filter fun x : F ≃ₐ[ℚ] F => emb H φ x = ρ').card =
      ∑ _ρ' : fixK H →+* ℂ, Fintype.card H := by
    rw [← Finset.card_eq_sum_card_fiberwise (fun x _ => Finset.mem_univ (emb H φ x)),
      Finset.sum_const, Finset.card_univ, smul_eq_mul, Finset.card_univ]
    exact card_gal_eq H
  exact (Finset.sum_eq_sum_iff_of_le fun ρ' _ => card_fiber_le H φ ρ').mp hsum ρ (Finset.mem_univ ρ)

theorem sum_comp_emb (φ : F →+* ℂ) (g : (fixK H →+* ℂ) → ℂ) :
    ∑ x : F ≃ₐ[ℚ] F, g (emb H φ x) = (Nat.card H : ℂ) * ∑ ρ : fixK H →+* ℂ, g ρ := by
  rw [← Finset.sum_fiberwise_of_maps_to' (g := emb H φ) (t := Finset.univ)
    (fun x _ => Finset.mem_univ (emb H φ x)) g, Finset.mul_sum]
  refine Finset.sum_congr rfl fun ρ _ => ?_
  rw [Finset.sum_const, card_fiber_eq H φ ρ, nsmul_eq_mul, Nat.card_eq_fintype_card]

variable (χ : H →* ℂˣ)

abbrev ψχ : (F ≃ₐ[fixK H] F) →* ℂˣ := ArtinL.Abelian.ofSubgroup H χ

def toGalK (g : F ≃ₐ[ℚ] F) (hg : g ∈ H) : F ≃ₐ[fixK H] F :=
  IntermediateField.fixingSubgroupEquiv (fixK H)
    ⟨g, by rw [IntermediateField.fixingSubgroup_fixedField H]; exact hg⟩

omit [IsGalois ℚ F] in
theorem coe_toGalK (g : F ≃ₐ[ℚ] F) (hg : g ∈ H) : ((toGalK H g hg : F ≃ₐ[fixK H] F) : F →+* F) =
    (g : F →+* F) := RingHom.ext fun _ => rfl

omit [IsGalois ℚ F] in
theorem ψχ_toGalK (g : F ≃ₐ[ℚ] F) (hg : g ∈ H) : ψχ H χ (toGalK H g hg) = χ ⟨g, hg⟩ :=
  ArtinL.Abelian.ofSubgroup_fixingSubgroupEquiv H χ ⟨g, hg⟩

omit [IsGalois ℚ F] in

theorem restrictScalars_eq_of_isConj {φ : F →+* ℂ} {σ : F ≃ₐ[ℚ] F}
    (hσ : ComplexEmbedding.IsConj φ σ) (y : F ≃ₐ[ℚ] F) (τ : F ≃ₐ[fixK H] F)
    (hτ : ComplexEmbedding.IsConj (φ.comp (y : F →+* F)) τ) :
    τ.restrictScalars ℚ = y⁻¹ * σ * y := by
  have h1 : ComplexEmbedding.IsConj (φ.comp (y : F →+* F)) (τ.restrictScalars ℚ) := by
    unfold ComplexEmbedding.IsConj at hτ ⊢
    rw [hτ]
    rfl
  exact h1.ext (hσ.comp y)

theorem isPlusAt_iff {φ : F →+* ℂ} {σ : F ≃ₐ[ℚ] F} (hσ : ComplexEmbedding.IsConj φ σ)
    (x : F ≃ₐ[ℚ] F) (hx : x⁻¹ * σ * x ∈ H) :
    ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk (emb H φ x)) ↔ χ ⟨x⁻¹ * σ * x, hx⟩ = 1 := by
  constructor
  · intro hplus
    have hw : (mk (φ.comp (x : F →+* F))).comap (algebraMap (fixK H) F) = mk (emb H φ x) :=
      comap_mk _ _
    have hτ : toGalK H (x⁻¹ * σ * x) hx ∈
        MulAction.stabilizer (F ≃ₐ[fixK H] F) (mk (φ.comp (x : F →+* F))) := by
      rw [mem_stabilizer_mk_iff]
      right
      unfold ComplexEmbedding.IsConj
      rw [coe_toGalK]
      exact hσ.comp x
    have := hplus _ hw _ hτ
    rwa [ψχ_toGalK] at this
  · intro hχ w hw τ hτ
    obtain ⟨y, hy⟩ := exists_eq_comp φ w.embedding
    rw [← mk_embedding w, hy] at hτ hw
    rw [mem_stabilizer_mk_iff] at hτ
    rcases hτ with hτ | hτ
    · rw [hτ, map_one]
    ·
      have hreal : ComplexEmbedding.IsReal (emb H φ y) := hτ.isReal_comp
      rw [comap_mk] at hw
      change mk (emb H φ y) = mk (emb H φ x) at hw
      rw [mk_eq_iff] at hw
      have hxy : emb H φ y = emb H φ x := by
        rcases hw with hw | hw
        · exact hw
        · rw [← hw]
          exact hreal.symm
      have hh' : x⁻¹ * y ∈ H := (emb_eq_iff H φ x y).mp hxy.symm
      have hτeq : τ.restrictScalars ℚ = y⁻¹ * σ * y := restrictScalars_eq_of_isConj H hσ y τ hτ
      rw [ArtinL.Abelian.ofSubgroup_apply]
      have key : ∀ (g : F ≃ₐ[ℚ] F) (hg : g ∈ H), (∀ z, g z = (y⁻¹ * σ * y) z) → χ ⟨g, hg⟩ = 1 := by
        intro g hg hgz
        have hgeq : g = y⁻¹ * σ * y := AlgEquiv.ext hgz
        have hsub : (⟨g, hg⟩ : H) = ⟨x⁻¹ * y, hh'⟩⁻¹ * ⟨x⁻¹ * σ * x, hx⟩ * ⟨x⁻¹ * y, hh'⟩ := by
          apply Subtype.ext
          simp only [Subgroup.coe_mul, Subgroup.coe_inv, hgeq]
          group
        rw [hsub, map_mul, map_mul, map_inv, hχ, mul_one, inv_mul_cancel]
      refine key _ _ fun z => ?_
      rw [← hτeq]
      rfl

omit [IsGalois ℚ F] in
theorem coe_apply_eq_one_or {φ : F →+* ℂ} {σ : F ≃ₐ[ℚ] F} (hσ : ComplexEmbedding.IsConj φ σ)
    (x : F ≃ₐ[ℚ] F) (hx : x⁻¹ * σ * x ∈ H) :
    ((χ ⟨x⁻¹ * σ * x, hx⟩ : ℂˣ) : ℂ) = 1 ∨ ((χ ⟨x⁻¹ * σ * x, hx⟩ : ℂˣ) : ℂ) = -1 := by
  have hsq : (⟨x⁻¹ * σ * x, hx⟩ : H) * ⟨x⁻¹ * σ * x, hx⟩ = 1 := by
    apply Subtype.ext
    simp only [Subgroup.coe_mul]
    calc x⁻¹ * σ * x * (x⁻¹ * σ * x) = x⁻¹ * (σ * σ) * x := by group
      _ = 1 := by rw [mul_self_eq_one_of_isConj hσ]; group
  have h : ((χ ⟨x⁻¹ * σ * x, hx⟩ : ℂˣ) : ℂ) * ((χ ⟨x⁻¹ * σ * x, hx⟩ : ℂˣ) : ℂ) = 1 := by
    rw [← Units.val_mul, ← map_mul, hsq, map_one, Units.val_one]
  exact mul_self_eq_one_iff.mp h

def gAux (ρ : fixK H →+* ℂ) : ℂ :=
  if ComplexEmbedding.IsReal ρ then
    (if ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk ρ) then 1 else -1)
  else 0

theorem summand_eq {φ : F →+* ℂ} {σ : F ≃ₐ[ℚ] F} (hσ : ComplexEmbedding.IsConj φ σ)
    (x : F ≃ₐ[ℚ] F) :
    (if hx : x⁻¹ * σ * x ∈ H then (((χ ⟨x⁻¹ * σ * x, hx⟩ : ℂˣ) : ℂ)) else 0) =
      gAux H χ (emb H φ x) := by
  unfold gAux
  by_cases hx : x⁻¹ * σ * x ∈ H
  · rw [dif_pos hx, if_pos ((isReal_emb_iff H hσ x).mpr hx)]
    by_cases hplus : ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk (emb H φ x))
    · rw [if_pos hplus, (isPlusAt_iff H χ hσ x hx).mp hplus, Units.val_one]
    · rw [if_neg hplus]
      have hne : χ ⟨x⁻¹ * σ * x, hx⟩ ≠ 1 := fun h => hplus ((isPlusAt_iff H χ hσ x hx).mpr h)
      rcases coe_apply_eq_one_or H χ hσ x hx with h | h
      · exact absurd (Units.val_eq_one.mp h) hne
      · exact h
  · rw [dif_neg hx, if_neg (fun h => hx ((isReal_emb_iff H hσ x).mp h))]

omit [IsGalois ℚ F] in

theorem natCard_real_and (P : InfinitePlace (fixK H) → Prop) :
    Nat.card {v : InfinitePlace (fixK H) // v.IsReal ∧ P v} =
      (Finset.univ.filter fun ρ : fixK H →+* ℂ => ComplexEmbedding.IsReal ρ ∧ P (mk ρ)).card := by
  let e₁ : {ρ : fixK H →+* ℂ // ComplexEmbedding.IsReal ρ ∧ P (mk ρ)} ≃
      {a : {ρ : fixK H →+* ℂ // ComplexEmbedding.IsReal ρ} // P (mk a.1)} :=
    (Equiv.subtypeSubtypeEquivSubtypeInter (fun ρ : fixK H →+* ℂ => ComplexEmbedding.IsReal ρ)
      (fun ρ => P (mk ρ))).symm
  let e₂ : {a : {ρ : fixK H →+* ℂ // ComplexEmbedding.IsReal ρ} // P (mk a.1)} ≃
      {b : {v : InfinitePlace (fixK H) // v.IsReal} // P b.1} :=
    Equiv.subtypeEquiv mkReal fun a => by rw [mkReal_coe]
  let e₃ : {b : {v : InfinitePlace (fixK H) // v.IsReal} // P b.1} ≃
      {v : InfinitePlace (fixK H) // v.IsReal ∧ P v} :=
    Equiv.subtypeSubtypeEquivSubtypeInter (fun v : InfinitePlace (fixK H) => v.IsReal) P
  rw [← Nat.card_congr (e₁.trans (e₂.trans e₃)), Nat.card_eq_fintype_card, Fintype.card_subtype]

omit [IsGalois ℚ F] in
theorem nPlus_eq :
    ArtinL.Abelian.nPlus (ψχ H χ) = (Finset.univ.filter fun ρ : fixK H →+* ℂ =>
      ComplexEmbedding.IsReal ρ ∧ ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk ρ)).card :=
  natCard_real_and H _

omit [IsGalois ℚ F] in
theorem nMinus_eq :
    ArtinL.Abelian.nMinus (ψχ H χ) = (Finset.univ.filter fun ρ : fixK H →+* ℂ =>
      ComplexEmbedding.IsReal ρ ∧ ¬ ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk ρ)).card := by
  rw [ArtinL.Abelian.nMinus, nPlus_eq, ← card_real_embeddings, Fintype.card_subtype]
  have h := Finset.card_filter_add_card_filter_not
    (s := Finset.univ.filter fun ρ : fixK H →+* ℂ => ComplexEmbedding.IsReal ρ)
    (fun ρ : fixK H →+* ℂ => ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk ρ))
  rw [Finset.filter_filter, Finset.filter_filter] at h
  omega

omit [IsGalois ℚ F] in
theorem sum_gAux :
    ∑ ρ : fixK H →+* ℂ, gAux H χ ρ =
      (ArtinL.Abelian.nPlus (ψχ H χ) : ℂ) - ArtinL.Abelian.nMinus (ψχ H χ) := by
  have h : ∀ ρ : fixK H →+* ℂ, gAux H χ ρ =
      (if ComplexEmbedding.IsReal ρ ∧ ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk ρ) then (1 : ℂ) else 0) -
      (if ComplexEmbedding.IsReal ρ ∧ ¬ ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk ρ) then (1 : ℂ)
        else 0) := by
    intro ρ
    unfold gAux
    by_cases h1 : ComplexEmbedding.IsReal ρ
    · by_cases h2 : ArtinL.Abelian.IsPlusAt (ψχ H χ) (mk ρ)
      · simp [h1, h2]
      · simp [h1, h2]
    · simp [h1]
  simp_rw [h]
  rw [Finset.sum_sub_distrib, Finset.sum_boole, Finset.sum_boole, nPlus_eq, nMinus_eq]

theorem main {φ : F →+* ℂ} {σ : F ≃ₐ[ℚ] F} (hσ : ComplexEmbedding.IsConj φ σ) :
    (Nat.card H : ℂ)⁻¹ *
        ∑ x : F ≃ₐ[ℚ] F, (if hx : x⁻¹ * σ * x ∈ H then (((χ ⟨x⁻¹ * σ * x, hx⟩ : ℂˣ) : ℂ)) else 0) =
      (ArtinL.Abelian.nPlus (ArtinL.Abelian.ofSubgroup H χ) : ℂ) -
        ArtinL.Abelian.nMinus (ArtinL.Abelian.ofSubgroup H χ) := by
  simp_rw [summand_eq H χ hσ]
  rw [sum_comp_emb H φ (gAux H χ), ← mul_assoc, inv_mul_cancel₀, one_mul, sum_gAux]
  have : 0 < Nat.card H := Nat.card_pos
  exact_mod_cast this.ne'

end ArtinArchProof

open scoped Classical in

theorem solution
    {F : Type u} [Field F] [NumberField F] [IsGalois ℚ F]
    (φ : F →+* ℂ) (σ : F ≃ₐ[ℚ] F) (hσ : ComplexEmbedding.IsConj φ σ)
    (H : Subgroup (F ≃ₐ[ℚ] F)) (χ : H →* ℂˣ) :
    (Nat.card H : ℂ)⁻¹ *
        ∑ x : F ≃ₐ[ℚ] F, (if hx : x⁻¹ * σ * x ∈ H then (((χ ⟨x⁻¹ * σ * x, hx⟩ : ℂˣ) : ℂ)) else 0) =
      (ArtinL.Abelian.nPlus (ArtinL.Abelian.ofSubgroup H χ) : ℂ) -
        ArtinL.Abelian.nMinus (ArtinL.Abelian.ofSubgroup H χ) :=
  ArtinArchProof.main H χ hσ

end
