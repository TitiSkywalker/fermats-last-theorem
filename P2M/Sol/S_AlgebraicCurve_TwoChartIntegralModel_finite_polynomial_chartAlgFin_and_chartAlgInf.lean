module
import Batteries.Data.NameSet
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.HeckeRing.Defs
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CofilteredSystem
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SMul
import Mathlib.Geometry.Manifold.Algebra.Structures
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commensurable
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.SetSemiring
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CompleteLattice.SetLike
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Congruence.Hom
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.PSet
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Util.AliasIn
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_finite_polynomial_chartAlgFin_and_chartAlgInf

set_option autoImplicit false
open AlgebraicGeometry AlgebraicCurve.TwoChartIntegralModel

noncomputable section

universe u

set_option maxHeartbeats 32000000 in
set_option synthInstance.maxHeartbeats 1600000 in

theorem solution
    (R : Type u) [CommRing R] [IsDomain R] [IsNoetherianRing R] [UniqueFactorizationMonoid R]
    (K₀ : Type u) [Field K₀] [Algebra R K₀] [IsFractionRing R K₀]
    (F : Type u) [Field F] [Algebra R F] [Algebra K₀ F] [IsScalarTower R K₀ F]
    (j : F) [Fact (j ≠ 0)] (htj : Transcendental R j)
    (hFD : FiniteDimensional ↥(IntermediateField.adjoin K₀ ({j} : Set F)) F)
    (hsep : Algebra.IsSeparable ↥(IntermediateField.adjoin K₀ ({j} : Set F)) F) :
    (letI := (polynomialToChartFin R F j).toRingHom.toAlgebra
     Module.Finite (Polynomial R) ↥(chartAlgFin R F j)) ∧
    (letI := (polynomialToChartInf R F j).toRingHom.toAlgebra
     Module.Finite (Polynomial R) ↥(chartAlgInf R F j)) := by
  classical
  have hZlFinj : Function.Injective (algebraMap R F) := by
    rw [IsScalarTower.algebraMap_eq R K₀ F]
    exact (algebraMap K₀ F).injective.comp (IsFractionRing.injective R K₀)

  set K := IntermediateField.adjoin K₀ ({j} : Set F) with hK
  haveI : FiniteDimensional ↥K F := hFD
  have htji : Transcendental R (j⁻¹ : F) := fun halg => by
    have := halg.inv; rw [inv_inv] at this; exact htj this

  have hKinv : IntermediateField.adjoin K₀ ({j⁻¹} : Set F) = K := by
    apply le_antisymm
    · rw [IntermediateField.adjoin_le_iff]
      exact Set.singleton_subset_iff.mpr
        (K.inv_mem (IntermediateField.mem_adjoin_simple_self K₀ j))
    · rw [hK, IntermediateField.adjoin_le_iff]
      intro x hx
      rw [Set.mem_singleton_iff] at hx
      rw [hx]
      have h1 := (IntermediateField.adjoin K₀ {j⁻¹}).inv_mem
        (IntermediateField.mem_adjoin_simple_self K₀ j⁻¹)
      rwa [inv_inv] at h1

  suffices h : ∀ (s : F) (hs : Transcendental R s)
      (hFD_s : FiniteDimensional ↥(IntermediateField.adjoin K₀ ({s} : Set F)) F)
      (hsep_s : Algebra.IsSeparable ↥(IntermediateField.adjoin K₀ ({s} : Set F)) F)
      (sC : ↥(chartAlg R F {s})) (hsC : (sC : F) = s),
      letI := (Polynomial.aeval (R := R) sC).toRingHom.toAlgebra
      Module.Finite (Polynomial R) ↥(chartAlg R F {s}) by
    exact ⟨h j htj hFD hsep (jChartFin R F j) rfl, h j⁻¹ htji (hKinv ▸ hFD) (hKinv ▸ hsep) (jInvChartInf R F j) rfl⟩
  intro s hs hFD_s hsep_s sC hsC
  set A := Algebra.adjoin R ({s} : Set F) with hA
  set K' := IntermediateField.adjoin K₀ ({s} : Set F) with hK'def
  haveI hFD' : FiniteDimensional ↥K' F := hFD_s
  haveI hK'sep : Algebra.IsSeparable ↥K' F := hsep_s
  have hsℚ : Transcendental K₀ s :=
    fun h => hs ((IsFractionRing.isAlgebraic_iff R K₀ F).mpr h)

  letI algAC : Algebra ↥A ↥(chartAlg R F {s}) :=
    (Subalgebra.inclusion (adjoin_le_chartAlg R F {s})).toRingHom.toAlgebra
  haveI stAC : IsScalarTower R ↥A ↥(chartAlg R F {s}) :=
    IsScalarTower.of_algebraMap_eq fun a => Subtype.ext rfl
  have hAFT : Algebra.FiniteType R ↥A :=
    (Subalgebra.fg_iff_finiteType A).mp ⟨{s}, by rw [Finset.coe_singleton]⟩

  haveI stACF : IsScalarTower ↥A ↥(chartAlg R F {s}) F :=
    IsScalarTower.of_algebraMap_eq fun a => rfl
  haveI hIIC : IsIntegralClosure ↥(chartAlg R F {s}) ↥A F := {
    algebraMap_injective := Subtype.val_injective
    isIntegral_iff := fun {x} => ⟨fun hx => ⟨⟨x, (mem_chartAlg_iff R F).mpr hx⟩, rfl⟩,
      fun ⟨y, hy⟩ => hy ▸ (mem_chartAlg_iff R F).mp y.2⟩ }

  have haevInj : Function.Injective (Polynomial.aeval (R := R) s) :=
    transcendental_iff_injective.mp hs
  have hmemA : ∀ p : Polynomial R, (Polynomial.aeval (R := R) s) p ∈ A := fun p => by
    rw [hA, Algebra.adjoin_singleton_eq_range_aeval]; exact AlgHom.mem_range_self _ p
  let eA : Polynomial R ≃ₐ[R] ↥A :=
    AlgEquiv.ofBijective ((Polynomial.aeval (R := R) s).codRestrict A hmemA)
      ⟨fun p q h => haevInj (Subtype.ext_iff.mp h),
       fun a => by
         have ha : (a : F) ∈ (Polynomial.aeval (R := R) s).range := by
           rw [← Algebra.adjoin_singleton_eq_range_aeval, ← hA]; exact a.2
         obtain ⟨p, hp⟩ := ha; exact ⟨p, Subtype.ext hp⟩⟩
  haveI hANoeth : IsNoetherianRing ↥A :=
    isNoetherianRing_of_ringEquiv (Polynomial R) eA.toRingEquiv
  haveI hADom : IsDomain ↥A := inferInstance
  haveI hAUfm : UniqueFactorizationMonoid ↥A :=
    MulEquiv.uniqueFactorizationMonoid eA.toRingEquiv.toMulEquiv inferInstance
  haveI hAIIC : IsIntegrallyClosed ↥A := UniqueFactorizationMonoid.instIsIntegrallyClosed

  have hAK' : ∀ a : ↥A, (a : F) ∈ K' := fun a =>
    Algebra.adjoin_induction
      (fun y hy => Set.mem_singleton_iff.mp hy ▸ IntermediateField.mem_adjoin_simple_self K₀ s)
      (fun r => by
        rw [IsScalarTower.algebraMap_apply R K₀ F]
        exact K'.algebraMap_mem (algebraMap R K₀ r))
      (fun _ _ _ _ ha hb => add_mem ha hb)
      (fun _ _ _ _ ha hb => mul_mem ha hb)
      a.2
  let ιAK : ↥A →+* ↥K' := (Subalgebra.val A).toRingHom.codRestrict K'.toSubring (fun a => hAK' a)
  letI algAK : Algebra ↥A ↥K' := ιAK.toAlgebra
  haveI stAKF : IsScalarTower ↥A ↥K' F := IsScalarTower.of_algebraMap_eq fun a => rfl
  haveI stZlAK : IsScalarTower R ↥A ↥K' :=
    IsScalarTower.of_algebraMap_eq fun a => Subtype.ext rfl

  have hιAKinj : Function.Injective (algebraMap ↥A ↥K') := fun a b h =>
    Subtype.ext (congrArg (Subtype.val : ↥K' → F) h)
  have haevNorm : ∀ p : Polynomial K₀, ∃ b ∈ nonZeroDivisors R,
      (Polynomial.aeval (R := R) s)
        (IsLocalization.integerNormalization (nonZeroDivisors R) p) =
      (algebraMap R F b) * (Polynomial.aeval (R := K₀) s) p := by
    intro p
    obtain ⟨b, hb, hbp⟩ := IsLocalization.integerNormalization_spec (nonZeroDivisors R) p
    refine ⟨b, hb, ?_⟩
    rw [← Polynomial.aeval_map_algebraMap K₀ s
        (IsLocalization.integerNormalization (nonZeroDivisors R) p), hbp,
      Algebra.smul_def, map_mul, IsScalarTower.algebraMap_apply R K₀ (Polynomial K₀) b,
      AlgHom.commutes, ← IsScalarTower.algebraMap_apply R K₀ F]
  haveI hAFR : IsFractionRing ↥A ↥K' := by
    refine { map_units := ?_, surj := ?_, exists_of_eq := ?_ }
    · rintro ⟨a, ha⟩
      exact isUnit_iff_ne_zero.mpr fun h0 => (mem_nonZeroDivisors_iff_ne_zero.mp ha)
        (hιAKinj (h0.trans (map_zero _).symm))
    · intro k
      obtain ⟨r, t, hrt⟩ :=
        (IntermediateField.mem_adjoin_simple_iff K₀ (α := s) (k : F)).mp (hK'def ▸ k.2)
      obtain ⟨br, hbr, hbrr⟩ := haevNorm r
      obtain ⟨bt, hbt, hbtt⟩ := haevNorm t
      set r' := IsLocalization.integerNormalization (nonZeroDivisors R) r
      set t' := IsLocalization.integerNormalization (nonZeroDivisors R) t
      by_cases ht0 : (Polynomial.aeval (R := K₀) s) t = 0
      · refine ⟨⟨0, 1⟩, ?_⟩
        have hk0 : k = 0 := Subtype.ext (by
          show (k : F) = 0; rw [hrt, ht0, div_zero])
        simp [hk0]
      · set ar : ↥A := ⟨(Polynomial.aeval (R := R) s) r', hmemA r'⟩
        set at' : ↥A := ⟨(Polynomial.aeval (R := R) s) t', hmemA t'⟩
        set abr : ↥A := algebraMap R ↥A br with habr
        set abt : ↥A := algebraMap R ↥A bt with habt
        have hat'nz : at' ≠ 0 := fun h0 => by
          have h0F : (Polynomial.aeval (R := R) s) t' = 0 :=
            congrArg (Subtype.val : ↥A → F) h0
          rw [hbtt] at h0F
          rcases mul_eq_zero.mp h0F with hc | hc
          · exact (mem_nonZeroDivisors_iff_ne_zero.mp hbt) (hZlFinj (by rw [hc, map_zero]))
          · exact ht0 hc
        have hZlAinj : Function.Injective (algebraMap R ↥A) := fun a b h =>
          hZlFinj (congrArg (Subtype.val : ↥A → F) h)
        have habrnz : abr ≠ 0 := fun h0 =>
          (mem_nonZeroDivisors_iff_ne_zero.mp hbr) (hZlAinj (by rw [← habr, h0, map_zero]))
        refine ⟨⟨abt * ar, ⟨abr * at',
          mem_nonZeroDivisors_iff_ne_zero.mpr (mul_ne_zero habrnz hat'nz)⟩⟩, ?_⟩
        apply Subtype.ext
        show (k : F) * ((Subtype.val : ↥A → F) (abr * at')) =
             (Subtype.val : ↥A → F) (abt * ar)
        have hc1 : ((abr : ↥A) : F) = algebraMap R F br :=
          (IsScalarTower.algebraMap_apply R ↥A F br).symm
        have hc2 : ((abt : ↥A) : F) = algebraMap R F bt :=
          (IsScalarTower.algebraMap_apply R ↥A F bt).symm
        simp only [Subalgebra.coe_mul, hc1, hc2,
          show ((ar : ↥A) : F) = (Polynomial.aeval (R := R) s) r' from rfl,
          show ((at' : ↥A) : F) = (Polynomial.aeval (R := R) s) t' from rfl,
          hbrr, hbtt, hrt]
        rw [div_mul_eq_mul_div, div_eq_iff ht0]
        ring
    · intro a b hab
      exact ⟨1, by simp only [OneMemClass.coe_one, one_mul]; exact hιAKinj hab⟩

  haveI hMF : Module.Finite ↥A ↥(chartAlg R F {s}) :=
    IsIntegralClosure.finite ↥A ↥K' F ↥(chartAlg R F {s})

  letI algPC : Algebra (Polynomial R) ↥(chartAlg R F {s}) := (Polynomial.aeval (R := R) sC).toRingHom.toAlgebra
  letI algPA : Algebra (Polynomial R) ↥A := eA.toAlgHom.toRingHom.toAlgebra
  haveI : IsScalarTower (Polynomial R) ↥A ↥(chartAlg R F {s}) := by
    refine IsScalarTower.of_algebraMap_eq fun p => ?_
    change (Polynomial.aeval (R := R) sC) p =
      (Subalgebra.inclusion (adjoin_le_chartAlg R F {s})) (eA p)
    have hext : (Polynomial.aeval (R := R) sC : Polynomial R →ₐ[R] ↥(chartAlg R F {s})) =
        (Subalgebra.inclusion (adjoin_le_chartAlg R F {s})).comp (eA : Polynomial R →ₐ[R] ↥A) := by
      apply Polynomial.algHom_ext
      apply Subtype.ext
      rw [Polynomial.aeval_X, AlgHom.comp_apply, hsC]
      change s = ((eA Polynomial.X : ↥A) : F)
      show s = (Polynomial.aeval (R := R) s) Polynomial.X
      rw [Polynomial.aeval_X]
    exact congrArg (fun f : Polynomial R →ₐ[R] ↥(chartAlg R F {s}) => f p) hext
  haveI : Module.Finite (Polynomial R) ↥A :=
    Module.Finite.of_surjective (Algebra.linearMap (Polynomial R) ↥A) eA.surjective
  exact Module.Finite.trans ↥A ↥(chartAlg R F {s})

end
