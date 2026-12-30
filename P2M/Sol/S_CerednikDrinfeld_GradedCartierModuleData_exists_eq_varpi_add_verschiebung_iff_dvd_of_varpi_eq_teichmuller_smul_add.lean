module
import Batteries.Data.ByteArray
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Bicategory.LocallyDiscrete
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Limits.Shapes.WideEqualizers
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.TwoPointing
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
import Mathlib.Tactic.ITauto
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Async.Process
import Std.Async.Signal
import Std.Async.System
import Std.Http.Data.Chunk
import Std.Http.Data.Method
import Std.Sync.Broadcast
import Std.Sync.Channel
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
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
import Lean.Linter.EnvLinter.Frontend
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
import Lean.Linter.EnvLinter.Basic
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
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_exists_eq_varpi_add_verschiebung_iff_dvd_of_varpi_eq_teichmuller_smul_add

set_option autoImplicit false

open CerednikDrinfeld

namespace PiRangeDigit

open CerednikDrinfeld.GradedCartierModuleData

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}
  (D : GradedCartierModuleData p B j)

theorem exists_eq_teichmuller_smul_add_verschiebung {γ : Fin 2 → D.M} (hγ : D.IsHomogeneousVBasis γ)
    (i : Fin 2) (x : D.M) (hx : x ∈ D.piece i) :
    ∃ (c : B) (m : D.M), x = WittVector.teichmuller p c • γ i + D.verschiebung m := by
  classical
  obtain ⟨⟨c, y⟩, hcy, -⟩ := hγ.2 x
  have hsup : D.piece 0 ⊔ D.piece 1 = ⊤ := D.isCompl_piece.sup_eq_top
  have hy : y ∈ D.piece 0 ⊔ D.piece 1 := by rw [hsup]; exact Submodule.mem_top
  obtain ⟨y0, hy0, y1, hy1, rfl⟩ := Submodule.mem_sup.1 hy
  fin_cases i
  · have hdec : x = (WittVector.teichmuller p (c 0) • γ 0 + D.verschiebung y1) +
        (WittVector.teichmuller p (c 1) • γ 1 + D.verschiebung y0) := by
      rw [hcy, Fin.sum_univ_two, map_add]; abel
    have h0 : WittVector.teichmuller p (c 0) • γ 0 + D.verschiebung y1 ∈ D.piece 0 :=
      Submodule.add_mem _ (Submodule.smul_mem _ _ (hγ.1 0)) (D.verschiebung_mem 1 y1 hy1)
    have h1 : WittVector.teichmuller p (c 1) • γ 1 + D.verschiebung y0 ∈ D.piece 1 :=
      Submodule.add_mem _ (Submodule.smul_mem _ _ (hγ.1 1)) (by simpa using D.verschiebung_mem 0 y0 hy0)
    have hz : WittVector.teichmuller p (c 1) • γ 1 + D.verschiebung y0 ∈ D.piece 0 := by
      have : x - (WittVector.teichmuller p (c 0) • γ 0 + D.verschiebung y1) ∈ D.piece 0 := Submodule.sub_mem _ hx h0
      rwa [hdec, add_sub_cancel_left] at this
    have hzero : WittVector.teichmuller p (c 1) • γ 1 + D.verschiebung y0 = 0 := by
      have := D.isCompl_piece.disjoint
      rw [Submodule.disjoint_def] at this
      exact this _ hz h1
    refine ⟨c 0, y1, ?_⟩
    rw [hdec, hzero, add_zero]
    rfl
  · have hdec : x = (WittVector.teichmuller p (c 1) • γ 1 + D.verschiebung y0) +
        (WittVector.teichmuller p (c 0) • γ 0 + D.verschiebung y1) := by
      rw [hcy, Fin.sum_univ_two, map_add]; abel
    have h1 : WittVector.teichmuller p (c 1) • γ 1 + D.verschiebung y0 ∈ D.piece 1 :=
      Submodule.add_mem _ (Submodule.smul_mem _ _ (hγ.1 1)) (D.verschiebung_mem 0 y0 hy0)
    have h0 : WittVector.teichmuller p (c 0) • γ 0 + D.verschiebung y1 ∈ D.piece 0 :=
      Submodule.add_mem _ (Submodule.smul_mem _ _ (hγ.1 0)) (D.verschiebung_mem 1 y1 hy1)
    have hz : WittVector.teichmuller p (c 0) • γ 0 + D.verschiebung y1 ∈ D.piece 1 := by
      have : x - (WittVector.teichmuller p (c 1) • γ 1 + D.verschiebung y0) ∈ D.piece 1 := Submodule.sub_mem _ hx h1
      rwa [hdec, add_sub_cancel_left] at this
    have hzero : WittVector.teichmuller p (c 0) • γ 0 + D.verschiebung y1 = 0 := by
      have := D.isCompl_piece.disjoint
      rw [Submodule.disjoint_def] at this
      exact this _ h0 hz
    refine ⟨c 1, y0, ?_⟩
    rw [hdec, hzero, add_zero]
    rfl

theorem teichmuller_coeff_unique {γ : Fin 2 → D.M} (hγ : D.IsHomogeneousVBasis γ)
    (c c' : Fin 2 → B) (y y' : D.M)
    (h : (∑ i : Fin 2, WittVector.teichmuller p (c i) • γ i) + D.verschiebung y =
      (∑ i : Fin 2, WittVector.teichmuller p (c' i) • γ i) + D.verschiebung y') :
    c = c' ∧ y = y' := by
  obtain ⟨cy, -, huniq⟩ := hγ.2 ((∑ i : Fin 2, WittVector.teichmuller p (c i) • γ i) + D.verschiebung y)
  have h1 : (c, y) = cy := huniq (c, y) rfl
  have h2 : (c', y') = cy := huniq (c', y') h
  have := h1.trans h2.symm
  exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

theorem sum_single (γ : Fin 2 → D.M) (i : Fin 2) (c : B) :
    (∑ k : Fin 2, WittVector.teichmuller p ((Pi.single i c : Fin 2 → B) k) • γ k) =
      WittVector.teichmuller p c • γ i := by
  classical
  rw [Fintype.sum_eq_single i]
  · rw [Pi.single_eq_same]
  · intro k hk
    rw [Pi.single_eq_of_ne hk, WittVector.teichmuller_zero, zero_smul]

end PiRangeDigit

open PiRangeDigit in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : Zp2 p →+* B)
    (D : GradedCartierModuleData p B j) (γ : Fin 2 → D.M) (hγ : D.IsHomogeneousVBasis γ)
    (i : Fin 2) (xnext : D.M) (a : B)
    (hnext : D.varpi (γ (i + 1)) = WittVector.teichmuller p a • γ i + D.verschiebung xnext)
    (c : B) (n : D.M) :
    (∃ x ∈ D.piece (i + 1), ∃ x' : D.M,
        WittVector.teichmuller p c • γ i + D.verschiebung n = D.varpi x + D.verschiebung x') ↔ a ∣ c := by
  classical

  have hPi : ∀ (s : B) (y : D.M),
      D.varpi (WittVector.teichmuller p s • γ (i + 1) + D.verschiebung y) =
        WittVector.teichmuller p (s * a) • γ i +
          D.verschiebung (WittVector.frobenius (WittVector.teichmuller p s) • xnext + D.varpi y) := by
    intro s y
    rw [map_add, map_smul, hnext, D.varpi_verschiebung, smul_add, smul_smul, ← map_mul,
      D.smul_verschiebung, add_assoc, ← map_add]
  constructor
  · rintro ⟨x, hx, x', hxe⟩
    obtain ⟨s, y, rfl⟩ := exists_eq_teichmuller_smul_add_verschiebung D hγ (i + 1) x hx
    rw [hPi, add_assoc, ← map_add, ← sum_single D γ i c, ← sum_single D γ i (s * a)] at hxe
    obtain ⟨hc, -⟩ := teichmuller_coeff_unique D hγ _ _ _ _ hxe
    have hci := congrFun hc i
    simp only [Pi.single_eq_same] at hci
    exact ⟨s, hci.trans (mul_comm s a)⟩
  · rintro ⟨s, rfl⟩
    refine ⟨WittVector.teichmuller p s • γ (i + 1), Submodule.smul_mem _ _ (hγ.1 (i + 1)),
      n - WittVector.frobenius (WittVector.teichmuller p s) • xnext, ?_⟩
    have h := hPi s 0
    rw [map_zero, add_zero, map_zero, add_zero] at h
    rw [h, add_assoc, ← map_add, add_sub_cancel, mul_comm]
