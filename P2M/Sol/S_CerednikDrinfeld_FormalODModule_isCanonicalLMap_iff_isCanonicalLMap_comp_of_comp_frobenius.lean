module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.Reduce
import Mathlib.Computability.TuringDegree
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupAction.Blocks
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Irreducible
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
import Definitions.Def_CerednikDrinfeld_ODModuleFrobeniusTwist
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isCanonicalLMap_iff_isCanonicalLMap_comp_of_comp_frobenius

set_option autoImplicit false

open CerednikDrinfeld

namespace SShift
open CerednikDrinfeld
variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}

def relabel (D : GradedCartierModuleData p B j) (j' : Zp2 p →+* B)
    (piece' : Fin 2 → Submodule (WittVector p B) D.M)
    (hc' : IsCompl (piece' 0) (piece' 1))
    (hVm : ∀ (i : Fin 2) (x : D.M), x ∈ piece' i → D.verschiebung x ∈ piece' (i + 1))
    (hFm : ∀ (i : Fin 2) (x : D.M), x ∈ piece' i → D.frobenius x ∈ piece' (i + 1))
    (hPm : ∀ (i : Fin 2) (x : D.M), x ∈ piece' i → D.varpi x ∈ piece' (i + 1)) :
    GradedCartierModuleData p B j' where
  M := D.M
  frobenius := D.frobenius
  verschiebung := D.verschiebung
  varpi := D.varpi
  piece := piece'
  frobenius_smul := D.frobenius_smul
  smul_verschiebung := D.smul_verschiebung
  verschiebung_smul_frobenius := D.verschiebung_smul_frobenius
  frobenius_verschiebung := D.frobenius_verschiebung
  varpi_verschiebung := D.varpi_verschiebung
  varpi_frobenius := D.varpi_frobenius
  varpi_varpi := D.varpi_varpi
  isCompl_piece := hc'
  verschiebung_mem := hVm
  frobenius_mem := hFm
  varpi_mem := hPm

theorem fin2_add_one_add_one (i : Fin 2) : i + 1 + 1 = i := by
  fin_cases i <;> rfl

theorem sum_swap {M : Type} [AddCommMonoid M] (g : Fin 2 → M) :
    (∑ i : Fin 2, g (i + 1)) = ∑ i : Fin 2, g i := by
  rw [Fin.sum_univ_two, Fin.sum_univ_two]
  show g (0 + 1) + g (1 + 1) = g 0 + g 1
  rw [show ((1 : Fin 2) + 1) = 0 from rfl, show ((0 : Fin 2) + 1) = 1 from rfl, add_comm]

theorem vbasis_relabel {S : Type} [CommRing S] {jS : Zp2 p →+* S} (E : GradedCartierModuleData p S jS) (jS' : Zp2 p →+* S)
    (piece' : Fin 2 → Submodule (WittVector p S) E.M) (hc' : IsCompl (piece' 0) (piece' 1))
    (hVm : ∀ (i : Fin 2) (x : E.M), x ∈ piece' i → E.verschiebung x ∈ piece' (i + 1))
    (hFm : ∀ (i : Fin 2) (x : E.M), x ∈ piece' i → E.frobenius x ∈ piece' (i + 1))
    (hPm : ∀ (i : Fin 2) (x : E.M), x ∈ piece' i → E.varpi x ∈ piece' (i + 1))
    (hPiece : ∀ (i : Fin 2) (x : E.M), x ∈ piece' (i + 1) ↔ x ∈ E.piece i)
    (γ : Fin 2 → E.M) (hγ : E.IsHomogeneousVBasis γ) :
    (relabel E jS' piece' hc' hVm hFm hPm).IsHomogeneousVBasis (fun i => γ (i + 1)) := by
  refine ⟨fun i => ?_, fun x => ?_⟩
  · show γ (i + 1) ∈ piece' i
    have := (hPiece (i + 1) (γ (i + 1))).2 (hγ.1 (i + 1))
    rwa [fin2_add_one_add_one] at this
  · obtain ⟨⟨c, y⟩, hcy, huniq⟩ := hγ.2 x
    refine ⟨⟨fun i => c (i + 1), y⟩, ?_, ?_⟩
    · show x = (∑ i : Fin 2, WittVector.teichmuller p (c (i + 1)) • γ (i + 1)) + E.verschiebung y
      rw [sum_swap (fun i => WittVector.teichmuller p (c i) • γ i)]
      exact hcy
    · rintro ⟨c', y'⟩ h'
      change x = (∑ i : Fin 2, WittVector.teichmuller p (c' i) • γ (i + 1)) + E.verschiebung y' at h'
      have h'' : x = (∑ i : Fin 2, WittVector.teichmuller p ((fun i => c' (i + 1)) i) • γ i) + E.verschiebung y' := by
        rw [← sum_swap (fun i => WittVector.teichmuller p ((fun i => c' (i + 1)) i) • γ i)]
        simp only [fin2_add_one_add_one]
        exact h'
      have := huniq ⟨fun i => c' (i + 1), y'⟩ h''
      simp only [Prod.mk.injEq] at this
      obtain ⟨hc, hy⟩ := this
      refine Prod.ext ?_ hy
      funext i
      show c' i = c (i + 1)
      have := congrFun hc (i + 1)
      simp only [fin2_add_one_add_one] at this
      exact this

theorem vbasis_unrelabel {S : Type} [CommRing S] {jS : Zp2 p →+* S} (E : GradedCartierModuleData p S jS) (jS' : Zp2 p →+* S)
    (piece' : Fin 2 → Submodule (WittVector p S) E.M) (hc' : IsCompl (piece' 0) (piece' 1))
    (hVm : ∀ (i : Fin 2) (x : E.M), x ∈ piece' i → E.verschiebung x ∈ piece' (i + 1))
    (hFm : ∀ (i : Fin 2) (x : E.M), x ∈ piece' i → E.frobenius x ∈ piece' (i + 1))
    (hPm : ∀ (i : Fin 2) (x : E.M), x ∈ piece' i → E.varpi x ∈ piece' (i + 1))
    (hPiece : ∀ (i : Fin 2) (x : E.M), x ∈ piece' (i + 1) ↔ x ∈ E.piece i)
    (γ : Fin 2 → E.M) (hγ : (relabel E jS' piece' hc' hVm hFm hPm).IsHomogeneousVBasis γ) :
    E.IsHomogeneousVBasis (fun i => γ (i + 1)) := by
  refine ⟨fun i => ?_, fun x => ?_⟩
  · exact (hPiece i (γ (i + 1))).1 (hγ.1 (i + 1))
  · obtain ⟨⟨c, y⟩, hcy, huniq⟩ := hγ.2 x
    refine ⟨⟨fun i => c (i + 1), y⟩, ?_, ?_⟩
    · show x = (∑ i : Fin 2, WittVector.teichmuller p (c (i + 1)) • γ (i + 1)) + E.verschiebung y
      rw [sum_swap (fun i => WittVector.teichmuller p (c i) • γ i)]
      exact hcy
    · rintro ⟨c', y'⟩ h'
      change x = (∑ i : Fin 2, WittVector.teichmuller p (c' i) • γ (i + 1)) + E.verschiebung y' at h'
      have h'' : x = (∑ i : Fin 2, WittVector.teichmuller p ((fun i => c' (i + 1)) i) • γ i) + E.verschiebung y' := by
        rw [← sum_swap (fun i => WittVector.teichmuller p ((fun i => c' (i + 1)) i) • γ i)]
        simp only [fin2_add_one_add_one]
        exact h'
      have := huniq ⟨fun i => c' (i + 1), y'⟩ h''
      simp only [Prod.mk.injEq] at this
      obtain ⟨hc, hy⟩ := this
      refine Prod.ext ?_ hy
      funext i
      show c' i = c (i + 1)
      have := congrFun hc (i + 1)
      simp only [fin2_add_one_add_one] at this
      exact this

def shift {S : Type} [CommRing S] {jS : Zp2 p →+* S} (E : GradedCartierModuleData p S jS) (jS' : Zp2 p →+* S) :
    GradedCartierModuleData p S jS' :=
  relabel E jS' (fun i => E.piece (i + 1))
    (by
      have h := E.isCompl_piece.symm
      exact h)
    (fun i x hx => by
      show E.verschiebung x ∈ E.piece (i + 1 + 1)
      exact E.verschiebung_mem (i + 1) x hx)
    (fun i x hx => by
      show E.frobenius x ∈ E.piece (i + 1 + 1)
      exact E.frobenius_mem (i + 1) x hx)
    (fun i x hx => by
      show E.varpi x ∈ E.piece (i + 1 + 1)
      exact E.varpi_mem (i + 1) x hx)

theorem special_shift {S : Type} [CommRing S] {jS : Zp2 p →+* S} (E : GradedCartierModuleData p S jS)
    (jS' : Zp2 p →+* S) (hE : E.IsSpecialCartierModule) : (shift E jS').IsSpecialCartierModule := by
  obtain ⟨⟨γ, hγ⟩, hcomp⟩ := hE
  exact ⟨⟨fun i => γ (i + 1), vbasis_relabel E jS' _ _ _ _ _ (fun i x => by show x ∈ E.piece (i + 1 + 1) ↔ _; rw [fin2_add_one_add_one]) γ hγ⟩, hcomp⟩

theorem canon (D : GradedCartierModuleData p B j) (j' : Zp2 p →+* B)
    (piece' : Fin 2 → Submodule (WittVector p B) D.M)
    (hc' : IsCompl (piece' 0) (piece' 1))
    (hVm : ∀ (i : Fin 2) (x : D.M), x ∈ piece' i → D.verschiebung x ∈ piece' (i + 1))
    (hFm : ∀ (i : Fin 2) (x : D.M), x ∈ piece' i → D.frobenius x ∈ piece' (i + 1))
    (hPm : ∀ (i : Fin 2) (x : D.M), x ∈ piece' i → D.varpi x ∈ piece' (i + 1))
    (hPiece : ∀ (i : Fin 2) (x : D.M), x ∈ piece' (i + 1) ↔ x ∈ D.piece i)
    (I : D.NMod →+ (SShift.relabel D j' piece' hc' hVm hFm hPm).NMod)
    (hI : ∀ x y : D.M, I (D.nMk (x, y)) = (SShift.relabel D j' piece' hc' hVm hFm hPm).nMk (x, y))
    (L : D.M →+ D.NMod) (hL : D.IsCartierLMap L) (hL' : (SShift.relabel D j' piece' hc' hVm hFm hPm).IsCartierLMap (I.comp L)) :
    D.IsCanonicalLMap L ↔ (SShift.relabel D j' piece' hc' hVm hFm hPm).IsCanonicalLMap (I.comp L) := by
  classical
  have hinj : Function.Injective I := by
    intro z₁ z₂ h12
    obtain ⟨⟨a₁, b₁⟩, rfl⟩ := D.nMk_surjective z₁
    obtain ⟨⟨a₂, b₂⟩, rfl⟩ := D.nMk_surjective z₂
    rw [hI, hI] at h12
    rw [← sub_eq_zero, ← map_sub] at h12 ⊢
    rw [Prod.mk_sub_mk] at h12 ⊢
    rw [GradedCartierModuleData.nMk_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at h12 ⊢
    exact h12

  have hnMap : ∀ {S : Type} [CommRing S] {jS : Zp2 p →+* S} (E : GradedCartierModuleData p S jS) (f : E.M →+ D.M)
      (hV : ∀ x, f (E.verschiebung x) = D.verschiebung (f x)) (hPi : ∀ x, f (E.varpi x) = D.varpi (f x))
      (jS' : Zp2 p →+* S) (y : E.NMod),
      I (E.nMap D f hV hPi y) = (shift E jS').nMap (SShift.relabel D j' piece' hc' hVm hFm hPm) f hV hPi y := by
    intro S _ jS E f hV hPi jS' y
    obtain ⟨⟨a, b⟩, rfl⟩ := E.nMk_surjective y
    rw [GradedCartierModuleData.nMap_nMk, hI]
    rfl
  constructor
  · intro hcan
    refine ⟨hL', ?_⟩
    obtain ⟨S, instS, jS, φ, hφ, htf, Dl, hDl, f, hf, Ll, hLl, heq⟩ := hcan.exists_lift
    have hf' : GradedCartierModuleData.IsBaseChangeAlong' φ (shift Dl jS) (SShift.relabel D j' piece' hc' hVm hFm hPm) f := by
      refine ⟨hf.1, hf.2.1, hf.2.2.1, hf.2.2.2.1, ?_, ?_⟩
      · intro i x hx
        have h1 := hf.2.2.2.2.1 (i + 1) x hx
        have h2 := (hPiece (i + 1) (f x)).2 h1
        rwa [fin2_add_one_add_one] at h2
      · obtain ⟨γ, hγ, hfγ⟩ := hf.2.2.2.2.2
        exact ⟨fun i => γ (i + 1), vbasis_relabel Dl jS _ _ _ _ _ (fun i x => by show x ∈ Dl.piece (i + 1 + 1) ↔ _; rw [fin2_add_one_add_one]) γ hγ,
          vbasis_relabel D j' piece' hc' hVm hFm hPm hPiece (fun i => f (γ i)) hfγ⟩
    refine ⟨S, instS, jS, φ, hφ, htf, shift Dl jS, special_shift Dl jS hDl, f, hf', Ll,
      ⟨hLl.map_smul, hLl.map_verschiebung, hLl.lambda_comp⟩, fun x => ?_⟩
    show I (L (f x)) = _
    rw [heq x]
    exact hnMap Dl f _ _ jS (Ll x)
  · intro hcan'
    refine ⟨hL, ?_⟩
    obtain ⟨S, instS, jS, φ, hφ, htf, Dl', hDl', f, hf', Ll', hLl', heq'⟩ := hcan'.exists_lift
    have hf : GradedCartierModuleData.IsBaseChangeAlong' φ (shift Dl' jS) D f := by
      refine ⟨hf'.1, hf'.2.1, hf'.2.2.1, hf'.2.2.2.1, ?_, ?_⟩
      · intro i x hx
        exact (hPiece i (f x)).1 (hf'.2.2.2.2.1 (i + 1) x hx)
      · obtain ⟨γ, hγ, hfγ⟩ := hf'.2.2.2.2.2
        exact ⟨fun i => γ (i + 1), vbasis_relabel Dl' jS _ _ _ _ _ (fun i x => by show x ∈ Dl'.piece (i + 1 + 1) ↔ _; rw [fin2_add_one_add_one]) γ hγ,
          vbasis_unrelabel D j' piece' hc' hVm hFm hPm hPiece (fun i => f (γ i)) hfγ⟩
    refine ⟨S, instS, jS, φ, hφ, htf, shift Dl' jS, special_shift Dl' jS hDl', f, hf, Ll',
      ⟨hLl'.map_smul, hLl'.map_verschiebung, hLl'.lambda_comp⟩, fun x => ?_⟩
    apply hinj
    refine (heq' x).trans ?_
    obtain ⟨⟨a, b⟩, hab⟩ := Dl'.nMk_surjective (Ll' x)
    have e1 := congrArg (Dl'.nMap (SShift.relabel D j' piece' hc' hVm hFm hPm) f hf'.2.2.1 hf'.2.2.2.1) hab
    have e2 := congrArg ((shift Dl' jS).nMap D f hf.2.2.1 hf.2.2.2.1) hab
    have e2' := congrArg I e2
    have e3 : (Dl'.nMap (SShift.relabel D j' piece' hc' hVm hFm hPm) f hf'.2.2.1 hf'.2.2.2.1) (Dl'.nMk (a, b)) =
        I (((shift Dl' jS).nMap D f hf.2.2.1 hf.2.2.2.1) (Dl'.nMk (a, b))) := (hI (f a) (f b)).symm
    exact e1.symm.trans (e3.trans e2')

end SShift

theorem solution
    (p : ℕ) [Fact p.Prime] {C : Type} [CommRing C] (X : FormalODModule p C) (j : Zp2 p →+* C)
    (hc : IsCompl (X.gradedPiece j 0) (X.gradedPiece j 1))
    (hc' : IsCompl (X.gradedPiece (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) 0)
      (X.gradedPiece (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) 1))
    (I : (X.toGradedCartierModuleData j hc).NMod →+ (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').NMod)
    (hI : ∀ x y : MvFormalGroup.CartierModule p X.F, I ((X.toGradedCartierModuleData j hc).nMk (x, y)) = (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').nMk (x, y))
    (L : (X.toGradedCartierModuleData j hc).M →+ (X.toGradedCartierModuleData j hc).NMod) (hL : (X.toGradedCartierModuleData j hc).IsCartierLMap L) (hL' : (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').IsCartierLMap (I.comp L)) :
    (X.toGradedCartierModuleData j hc).IsCanonicalLMap L ↔ (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').IsCanonicalLMap (I.comp L) := by
  exact SShift.canon (X.toGradedCartierModuleData j hc) (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p))
    (fun i => X.gradedSubmodule (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) (i : ℕ))
    (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').isCompl_piece (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').verschiebung_mem (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').frobenius_mem (X.toGradedCartierModuleData (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) hc').varpi_mem
    (by
      intro i x
      show x ∈ X.gradedPiece (j.comp (WittVector.frobenius : Zp2 p →+* Zp2 p)) ((i + 1 : Fin 2) : ℕ) ↔
        x ∈ X.gradedPiece j (i : ℕ)
      rw [FormalODModule.gradedPiece_fin_add_one, FormalODModule.gradedPiece_comp_frobenius, add_assoc,
        show (1 : ℕ) + 1 = 2 from rfl, FormalODModule.gradedPiece_add_two])
    I hI L hL hL'
