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
import Mathlib.Algebra.Quandle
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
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
import Mathlib.GroupTheory.IsPerfect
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
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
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
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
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
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_isHomogeneousVBasis_map_of_baseChange

set_option autoImplicit false

noncomputable section

namespace P2mVbt

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData

variable {p : ℕ} [Fact p.Prime] {R : Type} [CommRing R] {jR : Zp2 p →+* R}
  (E : GradedCartierModuleData p R jR)

theorem fin2_add_two (i : Fin 2) : i + 1 + 1 = i := by
  fin_cases i <;> rfl

theorem sum_two (i : Fin 2) (t : Fin 2 → E.M) : (∑ k : Fin 2, t k) = t i + t (i + 1) := by
  fin_cases i
  · simp
  · simp [add_comm]

theorem sum_single (i : Fin 2) (a : R) (δ : Fin 2 → E.M) :
    (∑ k : Fin 2, WittVector.teichmuller p ((Pi.single i a : Fin 2 → R) k) • δ k) =
      WittVector.teichmuller p a • δ i := by
  fin_cases i <;> simp

theorem mem_other_eq_zero (i : Fin 2) {x : E.M} (h1 : x ∈ E.piece i) (h2 : x ∈ E.piece (i + 1)) :
    x = 0 := by
  have d := Submodule.disjoint_def.1 E.isCompl_piece.disjoint
  fin_cases i
  · exact d x h1 h2
  · exact d x (h2) h1

theorem exists_piece_decomp (i : Fin 2) (y : E.M) :
    ∃ u u' : E.M, u ∈ E.piece i ∧ u' ∈ E.piece (i + 1) ∧ u + u' = y := by
  have c := Submodule.codisjoint_iff_exists_add_eq.1 E.isCompl_piece.codisjoint y
  fin_cases i
  · exact c
  · obtain ⟨u, u', hu, hu', e⟩ := c
    exact ⟨u', u, hu', hu, by rw [add_comm]; exact e⟩

theorem diag (γ δ : Fin 2 → E.M) (hγ : ∀ i, γ i ∈ E.piece i) (hδ : E.IsHomogeneousVBasis δ)
    (i : Fin 2) :
    ∃ (a : R) (z : E.M), γ i = WittVector.teichmuller p a • δ i + E.verschiebung z := by
  obtain ⟨⟨c, y⟩, h, -⟩ := hδ.2 (γ i)
  change γ i = (∑ k : Fin 2, WittVector.teichmuller p (c k) • δ k) + E.verschiebung y at h
  obtain ⟨u, u', hu, hu', hy⟩ := exists_piece_decomp E i y
  rw [sum_two E i] at h
  have hA : γ i - WittVector.teichmuller p (c i) • δ i - E.verschiebung u' ∈ E.piece i := by
    refine Submodule.sub_mem _ (Submodule.sub_mem _ (hγ i) (Submodule.smul_mem _ _ (hδ.1 i))) ?_
    have := E.verschiebung_mem (i + 1) u' hu'
    rwa [fin2_add_two] at this
  have hB : WittVector.teichmuller p (c (i + 1)) • δ (i + 1) + E.verschiebung u ∈ E.piece (i + 1) :=
    Submodule.add_mem _ (Submodule.smul_mem _ _ (hδ.1 (i + 1))) (E.verschiebung_mem i u hu)
  have hAB : γ i - WittVector.teichmuller p (c i) • δ i - E.verschiebung u' =
      WittVector.teichmuller p (c (i + 1)) • δ (i + 1) + E.verschiebung u := by
    rw [h, ← hy, map_add]; abel
  have hB0 : WittVector.teichmuller p (c (i + 1)) • δ (i + 1) + E.verschiebung u = 0 :=
    mem_other_eq_zero E i (hAB ▸ hA) hB
  have z1 : (0 : E.M) = (∑ k : Fin 2, WittVector.teichmuller p ((Pi.single (i + 1) (c (i + 1)) : Fin 2 → R) k) • δ k) +
      E.verschiebung u := by
    rw [sum_single E]; exact hB0.symm
  have z2 : (0 : E.M) = (∑ k : Fin 2, WittVector.teichmuller p ((0 : Fin 2 → R) k) • δ k) +
      E.verschiebung 0 := by simp
  have hu0 := (hδ.2 0).unique (y₁ := ((Pi.single (i + 1) (c (i + 1)) : Fin 2 → R), u)) (y₂ := (0, 0)) z1 z2
  have hc : c (i + 1) = 0 := by
    have := congrFun (congrArg Prod.fst hu0) (i + 1)
    simpa using this
  refine ⟨c i, y, ?_⟩
  rw [h, hc]; simp

theorem unit_of_diag (γ δ : Fin 2 → E.M) (hδ : E.IsHomogeneousVBasis δ) (i : Fin 2) (a b : R)
    (z t : E.M) (h1 : γ i = WittVector.teichmuller p a • δ i + E.verschiebung z)
    (h2 : δ i = WittVector.teichmuller p b • γ i + E.verschiebung t) : b * a = 1 := by
  have e : WittVector.teichmuller p b • γ i + E.verschiebung t =
      WittVector.teichmuller p (b * a) • δ i +
        E.verschiebung (WittVector.frobenius (WittVector.teichmuller p b) • z + t) := by
    rw [h1, smul_add, smul_smul, ← map_mul, E.smul_verschiebung, map_add, add_assoc]
  have z1 : δ i = (∑ k : Fin 2, WittVector.teichmuller p ((Pi.single i (b * a) : Fin 2 → R) k) • δ k) +
      E.verschiebung (WittVector.frobenius (WittVector.teichmuller p b) • z + t) := by
    rw [sum_single E]; exact h2.trans e
  have z2 : δ i = (∑ k : Fin 2, WittVector.teichmuller p ((Pi.single i (1 : R) : Fin 2 → R) k) • δ k) +
      E.verschiebung 0 := by
    rw [sum_single E]; simp
  have := congrFun (congrArg Prod.fst ((hδ.2 _).unique (y₁ := ((Pi.single i (b * a) : Fin 2 → R), _))
    (y₂ := ((Pi.single i (1 : R) : Fin 2 → R), (0 : E.M))) z1 z2)) i
  simpa using this

theorem recombine (c v : Fin 2 → R) (η w : Fin 2 → E.M) (y : E.M) :
    (∑ k : Fin 2, WittVector.teichmuller p (c k) •
        (WittVector.teichmuller p (v k) • η k + E.verschiebung (w k))) + E.verschiebung y =
      (∑ k : Fin 2, WittVector.teichmuller p (c k * v k) • η k) +
        E.verschiebung (y + ∑ k : Fin 2, WittVector.frobenius (WittVector.teichmuller p (c k)) • w k) := by
  simp only [Fin.sum_univ_two, smul_add, smul_smul, map_mul, E.smul_verschiebung, map_add]
  abel

theorem expand_exists {ε η : Fin 2 → E.M} (hε : E.IsHomogeneousVBasis ε) {v : Fin 2 → R}
    {w : Fin 2 → E.M} (K' : ∀ k, ε k = WittVector.teichmuller p (v k) • η k + E.verschiebung (w k))
    (x : E.M) :
    ∃ (c : Fin 2 → R) (y : E.M), x = (∑ k : Fin 2, WittVector.teichmuller p (c k) • η k) +
      E.verschiebung y := by
  obtain ⟨⟨c, y⟩, h, -⟩ := hε.2 x
  change x = (∑ k : Fin 2, WittVector.teichmuller p (c k) • ε k) + E.verschiebung y at h
  refine ⟨fun k => c k * v k, y + ∑ k : Fin 2, WittVector.frobenius (WittVector.teichmuller p (c k)) • w k, ?_⟩
  rw [h, show (∑ k : Fin 2, WittVector.teichmuller p (c k) • ε k) =
      ∑ k : Fin 2, WittVector.teichmuller p (c k) •
        (WittVector.teichmuller p (v k) • η k + E.verschiebung (w k)) from
    Finset.sum_congr rfl (fun k _ => by rw [K' k])]
  exact recombine E c v η w y

theorem expand_unique {ε η : Fin 2 → E.M} (hε : E.IsHomogeneousVBasis ε) {u v : Fin 2 → R}
    {w : Fin 2 → E.M} (K : ∀ k, η k = WittVector.teichmuller p (u k) • ε k + E.verschiebung (w k))
    (hvu : ∀ k, v k * u k = 1) (c : Fin 2 → R) (y : E.M) (c' : Fin 2 → R) (y' : E.M)
    (h : (∑ k : Fin 2, WittVector.teichmuller p (c k) • η k) + E.verschiebung y =
      (∑ k : Fin 2, WittVector.teichmuller p (c' k) • η k) + E.verschiebung y') :
    c = c' ∧ y = y' := by
  have H : ∀ (d : Fin 2 → R) (s : E.M),
      (∑ k : Fin 2, WittVector.teichmuller p (d k) • η k) + E.verschiebung s =
        (∑ k : Fin 2, WittVector.teichmuller p (d k * u k) • ε k) +
          E.verschiebung (s + ∑ k : Fin 2, WittVector.frobenius (WittVector.teichmuller p (d k)) • w k) := by
    intro d s
    rw [show (∑ k : Fin 2, WittVector.teichmuller p (d k) • η k) =
        ∑ k : Fin 2, WittVector.teichmuller p (d k) •
          (WittVector.teichmuller p (u k) • ε k + E.verschiebung (w k)) from
      Finset.sum_congr rfl (fun k _ => by rw [K k])]
    exact recombine E d u ε w s
  have hu0 := (hε.2 _).unique (y₁ := (fun k => c k * u k, _)) (y₂ := (fun k => c' k * u k, _))
    (H c y) (h.trans (H c' y'))
  have hcu : ∀ k, c k * u k = c' k * u k := fun k => congrFun (congrArg Prod.fst hu0) k
  have hc : c = c' := funext fun k => by
    have := congrArg (fun r => r * v k) (hcu k)
    simp only [mul_assoc, mul_comm (u k) (v k), hvu k, mul_one] at this
    exact this
  subst hc
  exact ⟨rfl, add_right_cancel (congrArg Prod.snd hu0)⟩

end P2mVbt

end

open P2mVbt in
theorem solution
    (p : ℕ) [Fact p.Prime] {S B : Type} [CommRing S] [CommRing B]
    {jS : CerednikDrinfeld.Zp2 p →+* S} {j : CerednikDrinfeld.Zp2 p →+* B} (φ : S →+* B)
    (DS : CerednikDrinfeld.GradedCartierModuleData p S jS) (hDS : DS.IsSpecialCartierModule)
    (D : CerednikDrinfeld.GradedCartierModuleData p B j) (hD : D.IsSpecialCartierModule)
    (f : DS.M →+ D.M) (hf : CerednikDrinfeld.GradedCartierModuleData.IsBaseChangeAlong' φ DS D f)
    (γ : Fin 2 → DS.M) (hγ : DS.IsHomogeneousVBasis γ) :
    D.IsHomogeneousVBasis (fun i => f (γ i)) := by
  obtain ⟨δ, hδS, hδ⟩ := hf.2.2.2.2.2
  have hfs := hf.1
  have hfV := hf.2.2.1
  have hfp := hf.2.2.2.2.1
  choose a z ha using fun i => diag DS γ δ hγ.1 hδS i
  choose b t hb using fun i => diag DS δ γ hδS.1 hγ i
  have hba : ∀ i, b i * a i = 1 := fun i =>
    unit_of_diag DS γ δ hδS i (a i) (b i) (z i) (t i) (ha i) (hb i)
  have K : ∀ i, f (γ i) = WittVector.teichmuller p (φ (a i)) • f (δ i) + D.verschiebung (f (z i)) :=
    fun i => by rw [ha i, map_add, hfs, WittVector.map_teichmuller, hfV]
  have K' : ∀ i, f (δ i) = WittVector.teichmuller p (φ (b i)) • f (γ i) + D.verschiebung (f (t i)) :=
    fun i => by rw [hb i, map_add, hfs, WittVector.map_teichmuller, hfV]
  have hvu : ∀ i, φ (b i) * φ (a i) = 1 := fun i => by rw [← map_mul, hba i, map_one]
  refine ⟨fun i => hfp i _ (hγ.1 i), fun x => ?_⟩
  obtain ⟨c, y, hx⟩ := expand_exists D (ε := fun i => f (δ i)) (η := fun i => f (γ i)) hδ
    (v := fun i => φ (b i)) (w := fun i => f (t i)) K' x
  refine ⟨(c, y), hx, ?_⟩
  rintro ⟨c', y'⟩ hx'
  obtain ⟨hc, hy⟩ := expand_unique D (ε := fun i => f (δ i)) (η := fun i => f (γ i)) hδ
    (u := fun i => φ (a i)) (v := fun i => φ (b i)) (w := fun i => f (z i)) K hvu c' y' c y
    (hx'.symm.trans hx)
  exact Prod.ext hc hy
