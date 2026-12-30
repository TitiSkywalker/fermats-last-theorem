module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subgroup
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FP.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Bordism
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.GroupAction.SubMulAction.Combination
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Topology.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Maximal.Topology
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.Ordinal.Topology
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Constructions.DomMulAct
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.Convenient.HomSpace
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.Filter
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.List
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.MetricSpace.Snowflaking
import Mathlib.Topology.Order.Category.FrameAdjunction
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.Sheaves.EtaleSpace
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.UniformSpace.Path
import Mathlib.Topology.VectorBundle.ContinuousAlternatingMap
import Mathlib.Topology.VectorBundle.Hom
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_DedekindDomain_Completion_BaseChange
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
import Lean.Elab.Tactic.Do.LetElim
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
import Lean.Util.Profiler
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
namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_Extension_inertia_eq_bot_of_forall_pow_eq

set_option autoImplicit false

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum NumberField
open scoped Pointwise

namespace P2mS26K2M

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L))

abbrev Dec : Subgroup (L ≃ₐ[K] L) := MulAction.stabilizer (L ≃ₐ[K] L) w.1.asIdeal

section Stab

variable {K L v w}

omit [NumberField K] [NumberField L] in
theorem algebraMap_smul (τ : L ≃ₐ[K] L) (x : 𝓞 L) :
    algebraMap (𝓞 L) L (τ • x) = τ (algebraMap (𝓞 L) L x) := rfl

theorem smul_mem_pow_iff {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : 𝓞 L) (n : ℕ) :
    τ • x ∈ w.1.asIdeal ^ n ↔ x ∈ w.1.asIdeal ^ n := by
  have h : τ • w.1.asIdeal ^ n = w.1.asIdeal ^ n := by
    rw [smul_pow', MulAction.mem_stabilizer_iff.mp hτ]
  conv_lhs => rw [← h]
  exact Ideal.smul_mem_pointwise_smul_iff

theorem intValuation_smul {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : 𝓞 L) :
    w.1.intValuation (τ • x) = w.1.intValuation x := by
  by_cases hx : x = 0
  · subst hx
    rw [smul_zero]
  have hτx : τ • x ≠ 0 := (smul_ne_zero_iff_ne τ).mpr hx
  have key : ∀ n : ℕ, w.1.intValuation (τ • x) ≤ WithZero.exp (-(n : ℤ)) ↔
      w.1.intValuation x ≤ WithZero.exp (-(n : ℤ)) := fun n => by
    rw [intValuation_le_pow_iff_mem, intValuation_le_pow_iff_mem, smul_mem_pow_iff hτ]
  rw [intValuation_if_neg _ hτx, intValuation_if_neg _ hx] at key ⊢
  exact le_antisymm ((key _).mpr le_rfl) ((key _).mp le_rfl)

theorem valuation_smul {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (l : L) :
    w.1.valuation L (τ l) = w.1.valuation L l := by
  obtain ⟨a, b, _, rfl⟩ := IsFractionRing.div_surjective (A := 𝓞 L) l
  rw [map_div₀ τ, ← algebraMap_smul τ a, ← algebraMap_smul τ b, map_div₀, map_div₀,
    valuation_of_algebraMap, valuation_of_algebraMap, valuation_of_algebraMap, valuation_of_algebraMap,
    intValuation_smul hτ, intValuation_smul hτ]

end Stab

section Ext

variable {K L v w}

noncomputable def galW (τ : L ≃ₐ[K] L) : WithVal (w.1.valuation L) ≃+* WithVal (w.1.valuation L) :=
  (WithVal.equiv (w.1.valuation L)).trans (τ.toRingEquiv.trans (WithVal.equiv (w.1.valuation L)).symm)

theorem galW_apply (τ : L ≃ₐ[K] L) (x : WithVal (w.1.valuation L)) :
    galW (w := w) τ x = WithVal.toVal (w.1.valuation L) (τ x.ofVal) := rfl

theorem v_galW {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : WithVal (w.1.valuation L)) :
    Valued.v (galW (w := w) τ x) = Valued.v x := by
  rw [galW_apply, WithVal.valued_toVal, ← WithVal.apply_ofVal]
  exact valuation_smul hτ _

theorem v_galW_symm {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : WithVal (w.1.valuation L)) :
    Valued.v ((galW (w := w) τ).symm x) = Valued.v x := by
  conv_rhs => rw [← (galW (w := w) τ).apply_symm_apply x]
  rw [v_galW hτ]

theorem uniformContinuous_galW {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) :
    UniformContinuous (galW (w := w) τ) := by
  refine uniformContinuous_of_continuousAt_zero (galW (w := w) τ) ?_
  simp_rw [ContinuousAt, map_zero, (Valued.hasBasis_nhds_zero _ _).tendsto_iff (Valued.hasBasis_nhds_zero _ _),
    true_and, forall_const]
  intro γ
  refine ⟨γ, fun x hx => ?_⟩
  simp only [Set.mem_setOf_eq] at hx ⊢
  rw [Valuation.restrict_lt_iff_lt_embedding] at hx ⊢
  rwa [v_galW hτ]

theorem uniformContinuous_galW_symm {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) :
    UniformContinuous (galW (w := w) τ).symm := by
  refine uniformContinuous_of_continuousAt_zero (galW (w := w) τ).symm ?_
  simp_rw [ContinuousAt, map_zero, (Valued.hasBasis_nhds_zero _ _).tendsto_iff (Valued.hasBasis_nhds_zero _ _),
    true_and, forall_const]
  intro γ
  refine ⟨γ, fun x hx => ?_⟩
  simp only [Set.mem_setOf_eq] at hx ⊢
  rw [Valuation.restrict_lt_iff_lt_embedding] at hx ⊢
  rwa [v_galW_symm hτ]

@[elab_as_elim]
theorem adicCompletion_induction_on {R : Type*} [CommRing R] [IsDedekindDomain R] {F : Type*} [Field F]
    [Algebra R F] [IsFractionRing R F] {u : HeightOneSpectrum R} {p : u.adicCompletion F → Prop}
    (x : u.adicCompletion F) (hp : IsClosed {x | p x})
    (ih : ∀ k : WithVal (u.valuation F), p (k : u.adicCompletion F)) : p x := by
  obtain ⟨y, rfl⟩ := adicCompletion.ofCompletion_surjective F u x
  exact UniformSpace.Completion.induction_on (p := fun y => p (adicCompletion.ofCompletion y)) y
    (hp.preimage (adicCompletion.continuous_ofCompletion F u)) ih

noncomputable def extAut {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) :
    w.1.adicCompletion L ≃+* w.1.adicCompletion L :=
  (adicCompletion.equiv L w.1).trans
    ((UniformSpace.Completion.mapRingEquiv (galW (w := w) τ) (uniformContinuous_galW hτ).continuous
      (uniformContinuous_galW_symm hτ).continuous).trans (adicCompletion.equiv L w.1).symm)

theorem extAut_apply {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : w.1.adicCompletion L) :
    extAut hτ x =
      adicCompletion.ofCompletion (UniformSpace.Completion.map (galW (w := w) τ) x.toCompletion) := rfl

theorem continuous_extAut {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) : Continuous (extAut hτ) := by
  show Continuous fun x => extAut hτ x
  simp_rw [extAut_apply]
  exact (adicCompletion.continuous_ofCompletion L w.1).comp
    (UniformSpace.Completion.continuous_map.comp (adicCompletion.continuous_toCompletion L w.1))

theorem extAut_coe {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : WithVal (w.1.valuation L)) :
    extAut hτ (x : w.1.adicCompletion L) = ((galW (w := w) τ x : WithVal (w.1.valuation L)) : w.1.adicCompletion L) := by
  rw [extAut_apply, adicCompletion.toCompletion_ofCompletion,
    UniformSpace.Completion.map_coe (uniformContinuous_galW hτ)]

theorem extAut_coe_field {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (l : L) :
    extAut hτ (l : w.1.adicCompletion L) = ((τ l : L) : w.1.adicCompletion L) :=
  extAut_coe hτ _

theorem coe_sub_adicCompletion (a b : L) :
    ((a - b : L) : w.1.adicCompletion L) = (a : w.1.adicCompletion L) - (b : w.1.adicCompletion L) :=
  map_sub (algebraMap L (w.1.adicCompletion L)) a b

variable (K L v w)

variable {K L v w}

end Ext

end P2mS26K2M

namespace P2mS26K2M

section Inertia

variable {K L : Type*} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable {v : HeightOneSpectrum (𝓞 K)} {w : v.Extension (𝓞 L)}

theorem eq_one_of_pow_eq_one_of_sub_one_mem {R : Type*} [CommRing R] [IsDomain R] (P : Ideal R) [P.IsPrime]
    {n : ℕ} (hnP : (n : R) ∉ P) {ζ : R} (hζ : ζ ^ n = 1) (h1 : ζ - 1 ∈ P) : ζ = 1 := by
  by_contra hne
  have hsum : (∑ i ∈ Finset.range n, ζ ^ i) = 0 := by
    have h := geom_sum_mul ζ n
    rw [hζ, sub_self] at h
    exact (mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr hne)
  have hi : ∀ i : ℕ, ζ ^ i - 1 ∈ P := fun i => by
    have h := Ideal.mul_mem_left P (∑ j ∈ Finset.range i, ζ ^ j) h1
    rwa [geom_sum_mul] at h
  have hs : (∑ i ∈ Finset.range n, (ζ ^ i - 1)) ∈ P := P.sum_mem fun i _ => hi i
  rw [Finset.sum_sub_distrib, hsum, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one,
    zero_sub, Ideal.neg_mem_iff] at hs
  exact hnP hs

theorem under_eq : w.1.under (𝓞 K) = v := w.2

theorem valuation_algebraMap (x : K) :
    w.1.valuation L (algebraMap K L x) = v.valuation K x ^ Ideal.ramificationIdx' v.asIdeal w.1.asIdeal := by
  rw [← valuation_comap (𝓞 K) K L (𝓞 L) w.1 x]
  obtain ⟨w', hw'⟩ := w
  subst hw'
  rfl

open WithZeroTopology in

theorem v_extAut_sub_lt_one {τ : L ≃ₐ[K] L} (hτ : τ ∈ w.1.asIdeal.inertia (L ≃ₐ[K] L))
    (y : w.1.adicCompletion L) (hy : Valued.v y ≤ 1) :
    Valued.v (extAut (Ideal.inertia_le_stabilizer _ hτ : τ ∈ Dec K L v w) y - y) < 1 := by
  have hst : τ ∈ Dec K L v w := Ideal.inertia_le_stabilizer _ hτ

  let S : Set (w.1.adicCompletion L) := {y | Valued.v (extAut hst y - y) < 1}
  have hS : IsClosed S := by
    have hc : Continuous fun y : w.1.adicCompletion L => extAut hst y - y :=
      (continuous_extAut hst).sub continuous_id
    have hclo : IsClosed {z : w.1.adicCompletion L | Valued.v z < 1} := by
      have h1 : IsClosed (Set.Iio (1 : WithZero (Multiplicative ℤ))) :=
        WithZeroTopology.isClosed_iff.mpr (Or.inl (Set.mem_Iio.mpr zero_lt_one))
      exact h1.preimage (Valued.continuous_valuation_of_surjective (w.1.valuedAdicCompletion_surjective L))
    exact hclo.preimage hc
  have hsub : ((algebraMap (𝓞 L) (w.1.adicCompletion L)).range : Set (w.1.adicCompletion L)) ⊆ S := by
    rintro _ ⟨x, rfl⟩
    show Valued.v (extAut hst (((algebraMap (𝓞 L) L x : L) : w.1.adicCompletion L)) -
      ((algebraMap (𝓞 L) L x : L) : w.1.adicCompletion L)) < 1
    rw [extAut_coe_field hst, ← algebraMap_smul, ← coe_sub_adicCompletion, ← map_sub,
      valuedAdicCompletion_eq_valuation', valuation_lt_one_iff_mem]
    exact hτ x
  have hmem : y ∈ (w.1.adicCompletionIntegers L : Set (w.1.adicCompletion L)) := by
    rw [SetLike.mem_coe, mem_adicCompletionIntegers]
    exact hy
  rw [← closureAlgebraMapIntegers_eq_integers L w.1] at hmem
  exact (hS.closure_subset_iff.mpr hsub) hmem

end Inertia

end P2mS26K2M

theorem P2mS26K2M.apply_eq_of_mem_inertia
    {E M : Type*} [Field E] [NumberField E] [Field M] [NumberField M] [Algebra E M]
    {n : ℕ} (u : E) (α : M) (hα : α ^ n = algebraMap E M u)
    (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers E))
    (hu : v.valuation E u = 1)
    (hnv : ((n : ℕ) : NumberField.RingOfIntegers E) ∉ v.asIdeal)
    (w : v.Extension (NumberField.RingOfIntegers M)) {σ : M ≃ₐ[E] M}
    (hσ : σ ∈ w.1.asIdeal.inertia (M ≃ₐ[E] M)) :
    σ α = α := by
  classical
  have hst : σ ∈ P2mS26K2M.Dec E M v w := Ideal.inertia_le_stabilizer _ hσ

  have hu0 : u ≠ 0 := by
    rintro rfl
    rw [map_zero] at hu
    exact zero_ne_one hu
  have hn0 : n ≠ 0 := by
    rintro rfl
    exact hnv (by rw [Nat.cast_zero]; exact zero_mem _)
  have hα0 : α ≠ 0 := by
    intro h
    rw [h, zero_pow hn0, eq_comm, map_eq_zero] at hα
    exact hu0 hα

  set ζ : M := σ α / α with hζdef
  have hσα : σ α = ζ * α := by rw [hζdef, div_mul_cancel₀ _ hα0]
  have hζn : ζ ^ n = 1 := by
    rw [hζdef, div_pow, ← map_pow, hα, AlgEquiv.commutes, div_self]
    rw [map_ne_zero_iff _ (algebraMap E M).injective]
    exact hu0

  have hζint : IsIntegral ℤ ζ := by
    refine ⟨Polynomial.X ^ n - 1, Polynomial.monic_X_pow_sub_C 1 hn0, ?_⟩
    simp [hζn]
  obtain ⟨z, hz⟩ : ∃ z : NumberField.RingOfIntegers M, (z : M) = ζ := ⟨⟨ζ, hζint⟩, rfl⟩

  have hwu : w.1.valuation M (algebraMap E M u) = 1 := by
    rw [P2mS26K2M.valuation_algebraMap, hu, one_pow]
  have hwα : w.1.valuation M α = 1 := by
    have h : w.1.valuation M α ^ n = 1 := by rw [← map_pow, hα, hwu]
    rcases lt_trichotomy (w.1.valuation M α) 1 with hlt | heq | hgt
    · exact absurd h (pow_lt_one₀ zero_le' hlt hn0).ne
    · exact heq
    · exact absurd h (one_lt_pow₀ hgt hn0).ne'

  have hlt := P2mS26K2M.v_extAut_sub_lt_one (K := E) (L := M) (v := v) (w := w) hσ (α : w.1.adicCompletion M)
    (by rw [valuedAdicCompletion_eq_valuation', hwα])
  rw [P2mS26K2M.extAut_coe_field, ← P2mS26K2M.coe_sub_adicCompletion,
    IsDedekindDomain.HeightOneSpectrum.valuedAdicCompletion_eq_valuation', hσα, ← sub_one_mul, map_mul, hwα,
    mul_one, ← hz, show ((z : M) - 1) = algebraMap (NumberField.RingOfIntegers M) M (z - 1) by simp,
    IsDedekindDomain.HeightOneSpectrum.valuation_lt_one_iff_mem] at hlt

  have hz1 : z - 1 ∈ w.1.asIdeal := hlt

  have hnw : ((n : ℕ) : NumberField.RingOfIntegers M) ∉ w.1.asIdeal := by
    intro h
    apply hnv
    have h' : algebraMap (NumberField.RingOfIntegers E) (NumberField.RingOfIntegers M) n ∈ w.1.asIdeal := by
      rwa [map_natCast]
    rw [← Ideal.mem_comap] at h'
    have hunder : w.1.asIdeal.comap (algebraMap (NumberField.RingOfIntegers E) (NumberField.RingOfIntegers M))
        = v.asIdeal := by
      rw [← Ideal.under_def, ← IsDedekindDomain.HeightOneSpectrum.under_asIdeal, P2mS26K2M.under_eq]
    rwa [hunder] at h'
  haveI : w.1.asIdeal.IsPrime := w.1.isPrime
  have hz' : z = 1 := P2mS26K2M.eq_one_of_pow_eq_one_of_sub_one_mem w.1.asIdeal hnw
    (by
      apply Subtype.ext
      show (z : M) ^ n = ((1 : NumberField.RingOfIntegers M) : M)
      rw [hz, hζn]
      rfl) hz1
  rw [hσα, ← hz, hz']
  simp

theorem solution
    (E M : Type*) [Field E] [NumberField E] [Field M] [NumberField M] [Algebra E M]
    {ι : Type*} {n : ℕ} (u : ι → E) (α : ι → M) (hα : ∀ i, α i ^ n = algebraMap E M (u i))
    (hgen : ∀ σ : M ≃ₐ[E] M, (∀ i, σ (α i) = α i) → σ = 1)
    (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers E))
    (hu : ∀ i, v.valuation E (u i) = 1)
    (hnv : ((n : ℕ) : NumberField.RingOfIntegers E) ∉ v.asIdeal)
    (w : v.Extension (NumberField.RingOfIntegers M)) :
    w.1.asIdeal.inertia (M ≃ₐ[E] M) = ⊥ := by
  rw [eq_bot_iff]
  intro σ hσ
  rw [Subgroup.mem_bot]
  exact hgen σ fun i => P2mS26K2M.apply_eq_of_mem_inertia (u i) (α i) (hα i) v (hu i) hnv w hσ
