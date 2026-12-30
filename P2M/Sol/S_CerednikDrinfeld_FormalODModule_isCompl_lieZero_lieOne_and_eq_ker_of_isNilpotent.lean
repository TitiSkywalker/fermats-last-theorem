module
import Batteries.Data.NameSet
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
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
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringDegree
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Sigma.Order
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Irreducible
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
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
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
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
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isCompl_lieZero_lieOne_and_eq_ker_of_isNilpotent

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace SpecialClopenSol

section MatrixAlg

variable {S : Type} [CommRing S]

theorem sub_smul_one_mul_sub_smul_one_eq_zero {m : Type} [Fintype m] [DecidableEq m]
    (T : Matrix m m S) (a b t n : S) (hT : T * T = t • T - n • (1 : Matrix m m S))
    (hab : a + b = t) (habn : a * b = n) :
    (T - a • (1 : Matrix m m S)) * (T - b • (1 : Matrix m m S)) = 0 := by
  have h1 : (T - a • (1 : Matrix m m S)) * (T - b • (1 : Matrix m m S)) =
      T * T - (a + b) • T + (a * b) • (1 : Matrix m m S) := by
    rw [sub_mul, mul_sub, mul_sub]
    simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  rw [h1, hT, hab, habn]
  module

theorem smul_one_mulVec {m : Type} [Fintype m] [DecidableEq m] (s : S) (v : m → S) :
    (s • (1 : Matrix m m S)).mulVec v = s • v := by
  rw [Matrix.smul_mulVec, Matrix.one_mulVec]

theorem sub_smul_one_mulVec {m : Type} [Fintype m] [DecidableEq m] (T : Matrix m m S) (s : S) (v : m → S) :
    (T - s • (1 : Matrix m m S)).mulVec v = T.mulVec v - s • v := by
  rw [Matrix.sub_mulVec, smul_one_mulVec]

theorem isCompl_ker_of_mul_eq_zero {m : Type} [Fintype m] [DecidableEq m]
    (T : Matrix m m S) (a b : S)
    (h₁ : (T - a • (1 : Matrix m m S)) * (T - b • (1 : Matrix m m S)) = 0)
    (h₂ : (T - b • (1 : Matrix m m S)) * (T - a • (1 : Matrix m m S)) = 0)
    (hu : IsUnit (a - b)) :
    IsCompl (LinearMap.ker (Matrix.mulVecLin (T - a • (1 : Matrix m m S))))
      (LinearMap.ker (Matrix.mulVecLin (T - b • (1 : Matrix m m S)))) := by
  obtain ⟨w, hw⟩ : ∃ w : S, w * (a - b) = 1 := hu.exists_left_inv
  refine IsCompl.of_eq ?_ ?_
  · rw [Submodule.eq_bot_iff]
    intro v hv
    rw [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.mem_ker, Matrix.mulVecLin_apply, Matrix.mulVecLin_apply,
      sub_smul_one_mulVec, sub_smul_one_mulVec, sub_eq_zero, sub_eq_zero] at hv
    have h3 : (a - b) • v = 0 := by rw [sub_smul, ← hv.1, ← hv.2, sub_self]
    calc v = (w * (a - b)) • v := by rw [hw, one_smul]
      _ = 0 := by rw [← smul_smul, h3, smul_zero]
  · rw [Submodule.eq_top_iff']
    intro v
    rw [Submodule.mem_sup]
    refine ⟨w • (T - b • (1 : Matrix m m S)).mulVec v, ?_, w • (a • (1 : Matrix m m S) - T).mulVec v, ?_, ?_⟩
    · rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, Matrix.mulVec_smul, Matrix.mulVec_mulVec, h₁,
        Matrix.zero_mulVec, smul_zero]
    · rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, Matrix.mulVec_smul, Matrix.mulVec_mulVec]
      have : (T - b • (1 : Matrix m m S)) * (a • (1 : Matrix m m S) - T) =
          -((T - b • (1 : Matrix m m S)) * (T - a • (1 : Matrix m m S))) := by
        rw [← mul_neg, neg_sub]
      rw [this, h₂, neg_zero, Matrix.zero_mulVec, smul_zero]
    · rw [← smul_add, ← Matrix.add_mulVec, sub_add_sub_cancel', Matrix.sub_mulVec, smul_one_mulVec,
        smul_one_mulVec, ← sub_smul, smul_smul, hw, one_smul]

end MatrixAlg

section Disc

theorem zmod_two_disc_ne_zero :
    ∀ τ ν : ZMod 2, (∀ x : ZMod 2, x ^ 2 - τ * x + ν ≠ 0) → τ ^ 2 - 4 * ν ≠ 0 := by decide

theorem isUnit_intCast_disc (p : ℕ) [hp : Fact p.Prime] (t n : ℤ)
    (hirr : ∀ x : ZMod p, x ^ 2 - (t : ZMod p) * x + (n : ZMod p) ≠ 0)
    {S : Type} [CommRing S] (hS : IsNilpotent (p : S)) :
    IsUnit ((t ^ 2 - 4 * n : ℤ) : S) := by

  have hΔ : ((t ^ 2 - 4 * n : ℤ) : ZMod p) ≠ 0 := by
    intro h0
    have h0' : (t : ZMod p) ^ 2 - 4 * (n : ZMod p) = 0 := by push_cast at h0; exact h0
    by_cases h2 : p = 2
    · subst h2
      exact zmod_two_disc_ne_zero _ _ hirr h0'
    · have h2u : (2 : ZMod p) ≠ 0 := by
        intro h
        have hd : (p : ℤ) ∣ 2 := (ZMod.intCast_zmod_eq_zero_iff_dvd 2 p).mp (by exact_mod_cast h)
        have hp2 : (p : ℤ) ≤ 2 := Int.le_of_dvd (by norm_num) hd
        have := hp.out.two_le
        exact h2 (by omega)
      obtain ⟨i, hi⟩ : ∃ i : ZMod p, i * 2 = 1 := ⟨(2 : ZMod p)⁻¹, inv_mul_cancel₀ h2u⟩
      have h4 : (4 : ZMod p) ≠ 0 := by
        have : (4 : ZMod p) = 2 * 2 := by norm_num
        rw [this]; exact mul_ne_zero h2u h2u
      have hx : (4 : ZMod p) * (((t : ZMod p) * i) ^ 2 - (t : ZMod p) * ((t : ZMod p) * i) + (n : ZMod p)) = 0 := by
        linear_combination ((t : ZMod p) ^ 2 * (i * 2 - 1)) * hi + (-1 : ZMod p) * h0'
      exact hirr _ ((mul_eq_zero.mp hx).resolve_left h4)

  set Δ : ℤ := t ^ 2 - 4 * n with hΔ_def
  haveI : Fact (1 < p) := ⟨hp.out.one_lt⟩
  obtain ⟨w, hw⟩ : ∃ w : ZMod p, (Δ : ZMod p) * w = 1 := ⟨_, mul_inv_cancel₀ hΔ⟩
  obtain ⟨m, rfl⟩ := ZMod.intCast_surjective w
  have hdvd : (p : ℤ) ∣ Δ * m - 1 := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, Int.cast_sub, Int.cast_mul, Int.cast_one, sub_eq_zero]
    exact hw
  obtain ⟨k, hk⟩ := hdvd
  have hS' : IsNilpotent ((p : S) * (k : S)) := Commute.isNilpotent_mul_right (Commute.all _ _) hS
  have hcast : (Δ : S) * (m : S) = 1 + (p : S) * (k : S) := by
    have h := congrArg (fun z : ℤ => (z : S)) hk
    simp only [Int.cast_sub, Int.cast_mul, Int.cast_one, Int.cast_natCast] at h
    linear_combination h
  have hunit : IsUnit ((Δ : S) * (m : S)) := by rw [hcast]; exact hS'.isUnit_one_add
  exact isUnit_of_mul_isUnit_left hunit

end Disc

section Eigen

variable (p : ℕ) [Fact p.Prime]

theorem intCast_eq_smul_one {S : Type} [CommRing S] {m : Type} [Fintype m] [DecidableEq m] (z : ℤ) :
    ((z : Matrix m m S)) = (z : S) • (1 : Matrix m m S) := by
  rw [← map_intCast (algebraMap S (Matrix m m S)) z, Algebra.algebraMap_eq_smul_one]

theorem natCast_eq_smul_one {S : Type} [CommRing S] {m : Type} [Fintype m] [DecidableEq m] (z : ℕ) :
    ((z : Matrix m m S)) = (z : S) • (1 : Matrix m m S) := by
  rw [← map_natCast (algebraMap S (Matrix m m S)) z, Algebra.algebraMap_eq_smul_one]

theorem eigenSplit (ω : Zp2 p) (t n : ℤ)
    (hirr : ∀ x : ZMod p, x ^ 2 - (t : ZMod p) * x + (n : ZMod p) ≠ 0)
    (hω : ω * ω = (t : Zp2 p) * ω - (n : Zp2 p)) (hσ : WittVector.frobenius ω = (t : Zp2 p) - ω)
    (hdense : ∀ (k : ℕ) (x : Zp2 p), ∃ c d : ℤ, x - ((c : Zp2 p) + (d : Zp2 p) * ω) ∈ Ideal.span {((p : Zp2 p)) ^ k})
    {S : Type} [CommRing S] (hS : IsNilpotent (p : S)) (j : Zp2 p →+* S) (Y : FormalODModule p S) :
    IsUnit (j ω - j (WittVector.frobenius ω)) ∧
    (MvFormalGroup.linearPart (Y.act ω) - j ω • (1 : Matrix (Fin 2) (Fin 2) S)) *
        (MvFormalGroup.linearPart (Y.act ω) - j (WittVector.frobenius ω) • (1 : Matrix (Fin 2) (Fin 2) S)) = 0 ∧
    Y.lieZero j = LinearMap.ker (Matrix.mulVecLin
        (MvFormalGroup.linearPart (Y.act ω) - j ω • (1 : Matrix (Fin 2) (Fin 2) S))) ∧
    Y.lieOne j = LinearMap.ker (Matrix.mulVecLin
        (MvFormalGroup.linearPart (Y.act ω) - j (WittVector.frobenius ω) • (1 : Matrix (Fin 2) (Fin 2) S))) ∧
    IsCompl (Y.lieZero j) (Y.lieOne j) := by

  let ℓ : Zp2 p →+* Matrix (Fin 2) (Fin 2) S := (MvFormalGroup.linearPartHom Y.F).comp Y.actRingHom
  have hℓ : ∀ c, ℓ c = MvFormalGroup.linearPart (Y.act c) := fun c => by
    show MvFormalGroup.linearPartHom Y.F (Y.actRingHom c) = _
    rw [MvFormalGroup.linearPartHom_apply, FormalODModule.actRingHom_apply, FormalODModule.actEnd_toPowerSeries]
  set T : Matrix (Fin 2) (Fin 2) S := MvFormalGroup.linearPart (Y.act ω) with hT_def
  set a : S := j ω with ha_def
  set b : S := j (WittVector.frobenius ω) with hb_def
  have hTℓ : ℓ ω = T := hℓ ω

  have hb : b = (t : S) - a := by rw [hb_def, hσ, map_sub, map_intCast]
  have ha2 : a * a = (t : S) * a - (n : S) := by
    have := congrArg j hω
    rw [map_mul, map_sub, map_mul, map_intCast, map_intCast] at this
    exact this
  have hab : a + b = (t : S) := by rw [hb]; abel
  have habn : a * b = (n : S) := by rw [hb, mul_sub, ha2]; ring
  have hT2 : T * T = (t : S) • T - (n : S) • (1 : Matrix (Fin 2) (Fin 2) S) := by
    have := congrArg ℓ hω
    rw [map_mul, map_sub, map_mul, map_intCast, map_intCast, hTℓ, intCast_eq_smul_one, intCast_eq_smul_one,
      smul_mul_assoc, one_mul] at this
    exact this
  have hprod₁ := sub_smul_one_mul_sub_smul_one_eq_zero T a b (t : S) (n : S) hT2 hab habn
  have hprod₂ := sub_smul_one_mul_sub_smul_one_eq_zero T b a (t : S) (n : S) hT2 (by rw [add_comm, hab])
    (by rw [mul_comm, habn])

  have hu : IsUnit (a - b) := by
    have hsq : (a - b) ^ 2 = ((t ^ 2 - 4 * n : ℤ) : S) := by
      rw [hb]; push_cast; linear_combination (4 : S) * ha2
    have := isUnit_intCast_disc p t n hirr hS
    rw [← hsq] at this
    exact (isUnit_pow_iff two_ne_zero).mp this

  obtain ⟨N, hN⟩ := hS
  have hℓpN : ℓ ((p : Zp2 p) ^ N) = 0 := by
    rw [map_pow, map_natCast, natCast_eq_smul_one, smul_pow, one_pow, hN, zero_smul]
  have hjpN : j ((p : Zp2 p) ^ N) = 0 := by rw [map_pow, map_natCast, hN]

  have key : ∀ c : Zp2 p, ∃ m m' : ℤ,
      ℓ c = (m : S) • (1 : Matrix (Fin 2) (Fin 2) S) + (m' : S) • T ∧
      j c = (m : S) + (m' : S) * a ∧ j (WittVector.frobenius c) = (m : S) + (m' : S) * b := by
    intro c
    obtain ⟨m, m', hmm⟩ := hdense N c
    obtain ⟨y, hy⟩ := Ideal.mem_span_singleton'.mp hmm
    have hc : c = (m : Zp2 p) + (m' : Zp2 p) * ω + y * (p : Zp2 p) ^ N := by rw [hy]; abel
    refine ⟨m, m', ?_, ?_, ?_⟩
    · rw [hc, map_add, map_add, map_mul, map_mul, hℓpN, mul_zero, add_zero, map_intCast, map_intCast, hTℓ,
        intCast_eq_smul_one, intCast_eq_smul_one, smul_mul_assoc, one_mul]
    · rw [hc, map_add, map_add, map_mul, map_mul, hjpN, mul_zero, add_zero, map_intCast, map_intCast]
    · rw [hc, map_add, map_add, map_mul, map_mul, map_add, map_add, map_mul, map_mul, map_pow, map_natCast,
        hjpN, mul_zero, add_zero, map_intCast, map_intCast, map_intCast, map_intCast]

  have hlieAct : ∀ c (v : Fin 2 → S), Y.lieAct c v = (ℓ c).mulVec v := fun c v => by
    rw [hℓ]; rfl

  have hZero : Y.lieZero j = LinearMap.ker (Matrix.mulVecLin (T - a • (1 : Matrix (Fin 2) (Fin 2) S))) := by
    ext v
    rw [FormalODModule.lieZero, Submodule.mem_iInf, LinearMap.mem_ker, Matrix.mulVecLin_apply,
      sub_smul_one_mulVec, sub_eq_zero]
    constructor
    · intro h
      have := h ω
      rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero,
        hlieAct, hTℓ] at this
      exact this
    · intro hv c
      obtain ⟨m, m', h1, h2, -⟩ := key c
      rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero, hlieAct,
        h1, h2, Matrix.add_mulVec, smul_one_mulVec, Matrix.smul_mulVec, hv, smul_smul, ← add_smul]
  have hOne : Y.lieOne j = LinearMap.ker (Matrix.mulVecLin (T - b • (1 : Matrix (Fin 2) (Fin 2) S))) := by
    ext v
    rw [FormalODModule.lieOne, Submodule.mem_iInf, LinearMap.mem_ker, Matrix.mulVecLin_apply,
      sub_smul_one_mulVec, sub_eq_zero]
    constructor
    · intro h
      have := h ω
      rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero,
        hlieAct, hTℓ] at this
      exact this
    · intro hv c
      obtain ⟨m, m', h1, -, h3⟩ := key c
      rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero, hlieAct,
        h1, h3, Matrix.add_mulVec, smul_one_mulVec, Matrix.smul_mulVec, hv, smul_smul, ← add_smul]
  refine ⟨hu, hprod₁, hZero, hOne, ?_⟩
  rw [hZero, hOne]
  exact isCompl_ker_of_mul_eq_zero T a b hprod₁ hprod₂ hu

end Eigen

end SpecialClopenSol

theorem solution
    (p : ℕ) [Fact p.Prime] (ω : Zp2 p) (t n : ℤ)
    (hirr : ∀ x : ZMod p, x ^ 2 - (t : ZMod p) * x + (n : ZMod p) ≠ 0)
    (hω : ω * ω = (t : Zp2 p) * ω - (n : Zp2 p)) (hσ : WittVector.frobenius ω = (t : Zp2 p) - ω)
    (hdense : ∀ (k : ℕ) (x : Zp2 p), ∃ c d : ℤ, x - ((c : Zp2 p) + (d : Zp2 p) * ω) ∈ Ideal.span {((p : Zp2 p)) ^ k})
    {S : Type} [CommRing S] (hS : IsNilpotent (p : S)) (j : Zp2 p →+* S) (Y : FormalODModule p S) :
    IsUnit (j ω - j (WittVector.frobenius ω)) ∧
    (MvFormalGroup.linearPart (Y.act ω) - j ω • (1 : Matrix (Fin 2) (Fin 2) S)) *
        (MvFormalGroup.linearPart (Y.act ω) - j (WittVector.frobenius ω) • (1 : Matrix (Fin 2) (Fin 2) S)) = 0 ∧
    Y.lieZero j = LinearMap.ker (Matrix.mulVecLin
        (MvFormalGroup.linearPart (Y.act ω) - j ω • (1 : Matrix (Fin 2) (Fin 2) S))) ∧
    Y.lieOne j = LinearMap.ker (Matrix.mulVecLin
        (MvFormalGroup.linearPart (Y.act ω) - j (WittVector.frobenius ω) • (1 : Matrix (Fin 2) (Fin 2) S))) ∧
    IsCompl (Y.lieZero j) (Y.lieOne j) :=
  SpecialClopenSol.eigenSplit p ω t n hirr hω hσ hdense hS j Y
