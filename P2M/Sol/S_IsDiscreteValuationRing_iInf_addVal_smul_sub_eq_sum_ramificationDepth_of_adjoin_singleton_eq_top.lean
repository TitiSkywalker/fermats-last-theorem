module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Lattice
import Mathlib.AlgebraicGeometry.Cover.Open
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.Fin.Fin2
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.UInt
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
public import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompleteLattice.PiLex
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_Mathlib_RingTheory_Valuation_LowerRamificationGroupGenerator
import Definitions.Def_Mathlib_RingTheory_Invariant_FixedSubringLocal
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
namespace P2MW.S_IsDiscreteValuationRing_iInf_addVal_smul_sub_eq_sum_ramificationDepth_of_adjoin_singleton_eq_top

set_option autoImplicit false

namespace HerbrandPort

open IsLocalRing IsDiscreteValuationRing Polynomial

namespace FixedPoints

variable {R : Type*} [CommRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]
variable {H : Subgroup G} [H.Normal]

theorem coe_quotientMk_smul_sub_subring (g : G) (x : FixedPoints.subring R H) :
    (((QuotientGroup.mk g : G ⧸ H) • x - x : FixedPoints.subring R H) : R) =
      g • (x : R) - (x : R) :=
  rfl

end FixedPoints

namespace IsDiscreteValuationRing

variable {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

variable (R G) in

noncomputable def fixedSubringRamificationDepth (H : Subgroup G) [H.Normal] (σ : G ⧸ H) :
    ℕ∞ :=
  ⨅ x : FixedPoints.subring R H,
    addVal R ((σ • x - x : FixedPoints.subring R H) : R)

theorem fixedSubringRamificationDepth_def (H : Subgroup G) [H.Normal] (σ : G ⧸ H) :
    fixedSubringRamificationDepth R G H σ =
      ⨅ x : FixedPoints.subring R H,
        addVal R ((σ • x - x : FixedPoints.subring R H) : R) :=
  rfl

variable (R G) in

noncomputable def cosetRamificationDepthSum (H : Subgroup G) [Fintype H] (τ₀ : G) : ℕ∞ :=
  ∑ h : H, ramificationDepth R G (τ₀ * (h : G))

theorem cosetRamificationDepthSum_def (H : Subgroup G) [Fintype H] (τ₀ : G) :
    cosetRamificationDepthSum R G H τ₀ =
      ∑ h : H, ramificationDepth R G (τ₀ * (h : G)) :=
  rfl

variable (R G) in

def RamificationDepthCosetLemma (H : Subgroup G) [H.Normal] [Fintype H] : Prop :=
  ∀ τ₀ : G,
    fixedSubringRamificationDepth R G H (QuotientGroup.mk τ₀) =
      cosetRamificationDepthSum R G H τ₀

end IsDiscreteValuationRing

namespace MulSemiringAction

section VanishingPoly

variable {R : Type*} [CommRing R] {G : Type*} [Group G] [MulSemiringAction G R]

variable (R) in

noncomputable def prodXSubSMulSubgroup (H : Subgroup G) [Fintype H] (x : R) : R[X] :=
  ∏ h : H, (X - C ((h : G) • x))

theorem prodXSubSMulSubgroup_def (H : Subgroup G) [Fintype H] (x : R) :
    prodXSubSMulSubgroup R H x = ∏ h : H, (X - C ((h : G) • x)) :=
  rfl

theorem eval_prodXSubSMulSubgroup_self (H : Subgroup G) [Fintype H] (x : R) :
    (prodXSubSMulSubgroup R H x).eval x = 0 := by
  rw [prodXSubSMulSubgroup_def, Polynomial.eval_prod]
  refine Finset.prod_eq_zero (Finset.mem_univ (1 : H)) ?_
  simp

theorem smul_prodXSubSMulSubgroup (H : Subgroup G) [Fintype H] (x : R) (g : G) :
    g • prodXSubSMulSubgroup R H x = ∏ h : H, (X - C ((g * (h : G)) • x)) := by
  rw [prodXSubSMulSubgroup_def, Finset.smul_prod']
  refine Finset.prod_congr rfl fun h _ => ?_
  rw [smul_sub, Polynomial.smul_X, Polynomial.smul_C, smul_smul]

theorem smul_coe_prodXSubSMulSubgroup (H : Subgroup G) [Fintype H] (x : R) (g : H) :
    (g : G) • prodXSubSMulSubgroup R H x = prodXSubSMulSubgroup R H x := by
  rw [smul_prodXSubSMulSubgroup, prodXSubSMulSubgroup_def]
  exact Fintype.prod_bijective (fun h : H => g * h) (Group.mulLeft_bijective g) _ _
    fun h => by rw [Subgroup.coe_mul]

theorem coeff_prodXSubSMulSubgroup_mem (H : Subgroup G) [Fintype H] (x : R) (n : ℕ) :
    (prodXSubSMulSubgroup R H x).coeff n ∈ FixedPoints.subring R H := by
  refine FixedPoints.mem_subring_iff.mpr fun m => ?_
  show (m : G) • (prodXSubSMulSubgroup R H x).coeff n = (prodXSubSMulSubgroup R H x).coeff n
  rw [← Polynomial.coeff_smul, smul_coe_prodXSubSMulSubgroup]

theorem eval_smul_prodXSubSMulSubgroup (H : Subgroup G) [Fintype H] (x : R) (g : G) :
    (g • prodXSubSMulSubgroup R H x).eval x = ∏ h : H, (x - (g * (h : G)) • x) := by
  rw [smul_prodXSubSMulSubgroup, Polynomial.eval_prod]
  refine Finset.prod_congr rfl fun h _ => ?_
  rw [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]

theorem prodXSubSMulSubgroup_dvd_of_isRoot {R : Type*} [CommRing R] [IsDomain R]
    {G : Type*} [Group G] [MulSemiringAction G R] {H : Subgroup G} [Fintype H] {x : R}
    (hinj : Function.Injective (fun h : H => (h : G) • x))
    {F : R[X]} (hF : ∀ h : H, F.IsRoot ((h : G) • x)) :
    prodXSubSMulSubgroup R H x ∣ F := by
  classical
  rcases eq_or_ne F 0 with rfl | hF0
  · exact dvd_zero _
  · have hle : (Finset.univ.val.map fun h : H => (h : G) • x) ≤ F.roots := by
      rw [Multiset.le_iff_subset (Finset.univ.nodup.map hinj)]
      intro a ha
      obtain ⟨h, -, rfl⟩ := Multiset.mem_map.mp ha
      exact (Polynomial.mem_roots hF0).mpr (hF h)
    have hkey := (Multiset.prod_X_sub_C_dvd_iff_le_roots hF0
      (Finset.univ.val.map fun h : H => (h : G) • x)).mpr hle
    rw [Multiset.map_map] at hkey
    rw [prodXSubSMulSubgroup_def, Finset.prod_eq_multiset_prod]
    exact hkey

end VanishingPoly

section FixedBase

variable {A R : Type*} [CommSemiring A] [CommRing R] [Algebra A R]
variable {M : Type*} [Monoid M] [MulSemiringAction M R]

theorem smul_map_algebraMap {σ : M}
    (hfix : ∀ a : A, σ • algebraMap A R a = algebraMap A R a) (f : A[X]) :
    σ • f.map (algebraMap A R) = f.map (algebraMap A R) := by
  ext n
  rw [Polynomial.coeff_smul, Polynomial.coeff_map]
  exact hfix _

theorem smul_aeval {σ : M}
    (hfix : ∀ a : A, σ • algebraMap A R a = algebraMap A R a) (f : A[X]) (x : R) :
    σ • (Polynomial.aeval x f : R) = Polynomial.aeval (σ • x) f := by
  rw [Polynomial.aeval_def, Polynomial.aeval_def, ← Polynomial.eval_map, ← Polynomial.eval_map]
  conv_rhs => rw [← smul_map_algebraMap hfix f]
  rw [Polynomial.smul_eval_smul]

end FixedBase

section Injective

variable {A R : Type*} [CommSemiring A] [CommRing R] [Algebra A R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

theorem injective_subgroup_smul_of_adjoin_singleton_eq_top [FaithfulSMul G R]
    (hGfix : ∀ (σ : G) (a : A), σ • algebraMap A R a = algebraMap A R a)
    {x : R} (hx : Algebra.adjoin A {x} = ⊤) (H : Subgroup G) :
    Function.Injective (fun h : H => (h : G) • x) := by
  intro h h' heq
  have heq' : (h : G) • x = (h' : G) • x := heq
  have hfixx : ((h' : G)⁻¹ * (h : G)) • x = x := by
    rw [mul_smul, heq', inv_smul_smul]
  have hone : (h' : G)⁻¹ * (h : G) = 1 := by
    refine FaithfulSMul.eq_of_smul_eq_smul (α := R) fun r => ?_
    rw [one_smul]
    have hdvd := MulSemiringAction.smul_sub_dvd_smul_sub_of_adjoin_singleton_eq_top
      (σ := (h' : G)⁻¹ * (h : G)) (fun a => hGfix _ a) hx r
    rw [hfixx, sub_self, zero_dvd_iff, sub_eq_zero] at hdvd
    exact hdvd
  exact Subtype.ext (inv_mul_eq_one.mp hone).symm

end Injective

section Divisibility

variable {A R : Type*} [CommSemiring A] [CommRing R] [Algebra A R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

theorem smul_sub_dvd_prod_sub_smul {H : Subgroup G} [Fintype H] {y₀ : R}
    (hy : ∀ z ∈ FixedPoints.subring R H, z ∈ Algebra.adjoin A {y₀})
    {τ₀ : G} (hfix : ∀ a : A, τ₀ • algebraMap A R a = algebraMap A R a) (x : R) :
    τ₀ • y₀ - y₀ ∣ ∏ h : H, (x - (τ₀ * (h : G)) • x) := by
  classical
  have hcoeff : ∀ n : ℕ, τ₀ • y₀ - y₀ ∣
      (τ₀ • prodXSubSMulSubgroup R H x - prodXSubSMulSubgroup R H x).coeff n := by
    intro n
    rw [Polynomial.coeff_sub, Polynomial.coeff_smul]
    exact MulSemiringAction.smul_sub_dvd_smul_sub_of_mem_adjoin_singleton hfix
      (hy _ (coeff_prodXSubSMulSubgroup_mem H x n))
  have heval : τ₀ • y₀ - y₀ ∣
      (τ₀ • prodXSubSMulSubgroup R H x - prodXSubSMulSubgroup R H x).eval x := by
    rw [Polynomial.eval_eq_sum, Polynomial.sum_def]
    exact Finset.dvd_sum fun n _ => (hcoeff n).mul_right _
  rwa [Polynomial.eval_sub, eval_prodXSubSMulSubgroup_self, sub_zero,
    eval_smul_prodXSubSMulSubgroup] at heval

theorem prod_sub_smul_dvd_smul_sub [IsDomain R] [FaithfulSMul G R]
    (hGfix : ∀ (σ : G) (a : A), σ • algebraMap A R a = algebraMap A R a)
    {H : Subgroup G} [Fintype H] {x : R} (hx : Algebra.adjoin A {x} = ⊤)
    {y₀ : R} (hy₀ : y₀ ∈ FixedPoints.subring R H) (τ₀ : G) :
    (∏ h : H, (x - (τ₀ * (h : G)) • x)) ∣ τ₀ • y₀ - y₀ := by
  classical

  have hy₀adj : y₀ ∈ Algebra.adjoin A {x} := hx ▸ Algebra.mem_top
  rw [Algebra.adjoin_singleton_eq_range_aeval, AlgHom.mem_range] at hy₀adj
  obtain ⟨f, hf⟩ := hy₀adj

  have hroot : ∀ h : H,
      (f.map (algebraMap A R) - Polynomial.C y₀).IsRoot ((h : G) • x) := by
    intro h
    have h1 : (f.map (algebraMap A R)).eval ((h : G) • x) = (h : G) • y₀ := by
      rw [← hf, smul_aeval (hGfix (h : G)) f x, Polynomial.aeval_def, ← Polynomial.eval_map]
    have h2 : (h : G) • y₀ = y₀ := hy₀ h
    show (f.map (algebraMap A R) - Polynomial.C y₀).eval ((h : G) • x) = 0
    rw [Polynomial.eval_sub, Polynomial.eval_C, h1, h2, sub_self]

  obtain ⟨q, hq⟩ := prodXSubSMulSubgroup_dvd_of_isRoot
    (injective_subgroup_smul_of_adjoin_singleton_eq_top hGfix hx H) hroot

  have heval : (τ₀ • prodXSubSMulSubgroup R H x).eval x ∣
      (τ₀ • (f.map (algebraMap A R) - Polynomial.C y₀)).eval x :=
    Polynomial.eval_dvd ⟨τ₀ • q, by rw [hq, smul_mul']⟩
  rw [eval_smul_prodXSubSMulSubgroup, smul_sub, Polynomial.smul_C,
    smul_map_algebraMap (hGfix τ₀), Polynomial.eval_sub, Polynomial.eval_C,
    Polynomial.eval_map, ← Polynomial.aeval_def, hf,
    show y₀ - τ₀ • y₀ = -(τ₀ • y₀ - y₀) by rw [neg_sub]] at heval
  exact dvd_neg.mp heval

end Divisibility

end MulSemiringAction

namespace IsDiscreteValuationRing

variable {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]
variable {A : Type*} [CommSemiring A] [Algebra A R]

theorem addVal_finset_prod {ι : Type*} (s : Finset ι) (f : ι → R) :
    addVal R (∏ i ∈ s, f i) = ∑ i ∈ s, addVal R (f i) := by
  induction s using Finset.cons_induction_on with
  | empty => simp only [Finset.prod_empty, Finset.sum_empty, addVal_one]
  | cons a s ha ih => rw [Finset.prod_cons, Finset.sum_cons, addVal_mul, ih]

theorem fixedSubringRamificationDepth_eq_addVal {H : Subgroup G} [H.Normal]
    {τ₀ : G} (hfix : ∀ a : A, τ₀ • algebraMap A R a = algebraMap A R a)
    {y₀ : R} (hy₀ : y₀ ∈ FixedPoints.subring R H)
    (hy : ∀ z ∈ FixedPoints.subring R H, z ∈ Algebra.adjoin A {y₀}) :
    fixedSubringRamificationDepth R G H (QuotientGroup.mk τ₀) =
      addVal R (τ₀ • y₀ - y₀) := by
  rw [fixedSubringRamificationDepth_def]
  refine le_antisymm (le_trans (iInf_le _ ⟨y₀, hy₀⟩) (le_of_eq ?_)) (le_iInf fun z => ?_)
  · rw [FixedPoints.coe_quotientMk_smul_sub_subring]
  · rw [FixedPoints.coe_quotientMk_smul_sub_subring]
    exact addVal_le_iff_dvd.mpr
      (MulSemiringAction.smul_sub_dvd_smul_sub_of_mem_adjoin_singleton hfix (hy _ z.2))

theorem cosetRamificationDepthSum_eq_addVal {H : Subgroup G} [Fintype H]
    (hGfix : ∀ (σ : G) (a : A), σ • algebraMap A R a = algebraMap A R a)
    {x : R} (hx : Algebra.adjoin A {x} = ⊤) (τ₀ : G) :
    cosetRamificationDepthSum R G H τ₀ =
      addVal R (∏ h : H, (x - (τ₀ * (h : G)) • x)) := by
  rw [cosetRamificationDepthSum_def, addVal_finset_prod]
  refine Finset.sum_congr rfl fun h _ => ?_
  rw [ramificationDepth_eq_addVal_of_adjoin_singleton_eq_top
    (fun a => hGfix (τ₀ * (h : G)) a) hx]
  exact (addVal R).map_sub_swap _ _

theorem ramificationDepthCosetLemma_of_monogenic [FaithfulSMul G R]
    {H : Subgroup G} [H.Normal] [Fintype H]
    (hGfix : ∀ (σ : G) (a : A), σ • algebraMap A R a = algebraMap A R a)
    {x : R} (hx : Algebra.adjoin A {x} = ⊤)
    {y₀ : R} (hy₀ : y₀ ∈ FixedPoints.subring R H)
    (hy : ∀ z ∈ FixedPoints.subring R H, z ∈ Algebra.adjoin A {y₀}) :
    RamificationDepthCosetLemma R G H := by
  intro τ₀
  rw [fixedSubringRamificationDepth_eq_addVal (hGfix τ₀) hy₀ hy,
    cosetRamificationDepthSum_eq_addVal hGfix hx τ₀]
  exact le_antisymm
    (addVal_le_iff_dvd.mpr (MulSemiringAction.smul_sub_dvd_prod_sub_smul hy (hGfix τ₀) x))
    (addVal_le_iff_dvd.mpr (MulSemiringAction.prod_sub_smul_dvd_smul_sub hGfix hx hy₀ τ₀))

end IsDiscreteValuationRing

end HerbrandPort

theorem solution
    {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {G : Type*} [Group G] [MulSemiringAction G R] [FaithfulSMul G R]
    {A : Type*} [CommSemiring A] [Algebra A R]
    (hA : ∀ (σ : G) (a : A), σ • algebraMap A R a = algebraMap A R a)
    {H : Subgroup G} [H.Normal] [Fintype H]
    {x : R} (hx : Algebra.adjoin A {x} = ⊤)
    {y : R} (hy : y ∈ FixedPoints.subring R H)
    (hy' : ∀ z ∈ FixedPoints.subring R H, z ∈ Algebra.adjoin A {y}) (τ : G) :
    (⨅ z : FixedPoints.subring R H,
        IsDiscreteValuationRing.addVal R
          (((QuotientGroup.mk τ : G ⧸ H) • z - z : FixedPoints.subring R H) : R)) =
      ∑ h : H, IsDiscreteValuationRing.ramificationDepth R G (τ * (h : G)) :=
  HerbrandPort.IsDiscreteValuationRing.ramificationDepthCosetLemma_of_monogenic hA hx hy hy' τ
