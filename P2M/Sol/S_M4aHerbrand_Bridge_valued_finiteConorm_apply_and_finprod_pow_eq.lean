module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.UInt
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Instances.Icc
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.TotallySplit
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_M4aHerbrand_FiniteConorm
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
namespace P2MW.S_M4aHerbrand_Bridge_valued_finiteConorm_apply_and_finprod_pow_eq

set_option autoImplicit false
set_option maxSynthPendingDepth 3
open IsDedekindDomain
open scoped nonZeroDivisors

set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false
set_option Elab.async true

namespace P2mS25F0c

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum WithZero
open scoped nonZeroDivisors

noncomputable section

variable (A K L B : Type*) [CommRing A] [CommRing B] [Algebra A B] [Field K] [Field L]
    [Algebra A K] [IsFractionRing A K] [Algebra B L] [IsDedekindDomain A]
    [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]
    [Algebra.IsIntegral A B] [IsFractionRing B L] [IsDedekindDomain B]

section exponent
variable (R : Type*) [CommRing R] [IsDedekindDomain R] (F : Type*) [Field F] [Algebra R F] [IsFractionRing R F]

def expAt (x : (FiniteAdeleRing R F)ˣ) (v : HeightOneSpectrum R) : ℤ := -log (Valued.v ((x : FiniteAdeleRing R F) v))

lemma expAt_def (x : (FiniteAdeleRing R F)ˣ) (v : HeightOneSpectrum R) :
    expAt R F x v = -log (Valued.v ((x : FiniteAdeleRing R F) v)) := rfl

lemma expAt_eq_zero_of_integral {x : (FiniteAdeleRing R F)ˣ} {v : HeightOneSpectrum R}
    (h1 : (x : FiniteAdeleRing R F) v ∈ v.adicCompletionIntegers F)
    (h2 : ((x⁻¹ : (FiniteAdeleRing R F)ˣ) : FiniteAdeleRing R F) v ∈ v.adicCompletionIntegers F) :
    expAt R F x v = 0 := by
  rw [mem_adicCompletionIntegers] at h1 h2
  have hmul : Valued.v ((x : FiniteAdeleRing R F) v) * Valued.v (((x⁻¹ : (FiniteAdeleRing R F)ˣ) : FiniteAdeleRing R F) v) = 1 := by
    rw [← map_mul, ← show ((x * x⁻¹ : (FiniteAdeleRing R F)ˣ) : FiniteAdeleRing R F) v =
      (x : FiniteAdeleRing R F) v * ((x⁻¹ : (FiniteAdeleRing R F)ˣ) : FiniteAdeleRing R F) v from rfl, mul_inv_cancel,
      Units.val_one]
    exact map_one _
  have h1' : Valued.v ((x : FiniteAdeleRing R F) v) = 1 := by
    apply le_antisymm h1
    calc (1 : WithZero (Multiplicative ℤ)) = Valued.v ((x : FiniteAdeleRing R F) v) *
          Valued.v (((x⁻¹ : (FiniteAdeleRing R F)ˣ) : FiniteAdeleRing R F) v) := hmul.symm
      _ ≤ Valued.v ((x : FiniteAdeleRing R F) v) * 1 := mul_le_mul_right h2 _
      _ = _ := mul_one _
  rw [expAt_def, h1', log_one, neg_zero]

theorem finite_support_expAt (x : (FiniteAdeleRing R F)ˣ) : (Function.support (expAt R F x)).Finite := by
  have hx := (x : FiniteAdeleRing R F).2
  have hx' := ((x⁻¹ : (FiniteAdeleRing R F)ˣ) : FiniteAdeleRing R F).2
  rw [Filter.eventually_cofinite] at hx hx'
  refine (hx.union hx').subset fun v hv => ?_
  by_contra h
  simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_not] at h
  exact hv (expAt_eq_zero_of_integral R F h.1 h.2)

theorem eventually_expAt_eq_zero (x : (FiniteAdeleRing R F)ˣ) : ∀ᶠ v in Filter.cofinite, expAt R F x v = 0 := by
  rw [Filter.eventually_cofinite]
  exact finite_support_expAt R F x

end exponent

abbrev conormUnit (x : (FiniteAdeleRing A K)ˣ) : (FiniteAdeleRing B L)ˣ :=
  Units.map (M4aHerbrand.Bridge.finiteConorm A K L B).toMonoidHom x

abbrev e (w : HeightOneSpectrum B) : ℕ := (w.under A).asIdeal.ramificationIdx' w.asIdeal

theorem valued_conormUnit (x : (FiniteAdeleRing A K)ˣ) (w : HeightOneSpectrum B) :
    Valued.v ((conormUnit A K L B x : FiniteAdeleRing B L) w) = Valued.v ((x : FiniteAdeleRing A K) (w.under A)) ^ e A B w := by
  rw [Units.coe_map]
  change Valued.v (M4aHerbrand.Bridge.finiteConorm A K L B (x : FiniteAdeleRing A K) w) = _
  rw [M4aHerbrand.Bridge.finiteConorm_apply]
  exact HeightOneSpectrum.Extension.valued_adicCompletionSemialgHom K L (⟨w, rfl⟩ : (w.under A).Extension B) ((x : FiniteAdeleRing A K) (w.under A))

theorem expAt_conormUnit (x : (FiniteAdeleRing A K)ˣ) (w : HeightOneSpectrum B) :
    expAt B L (conormUnit A K L B x) w = (e A B w : ℤ) * expAt A K x (w.under A) := by
  rw [expAt_def, valued_conormUnit, log_pow, expAt_def, nsmul_eq_mul, mul_neg]

section counts
variable (R : Type*) [CommRing R] [IsDedekindDomain R] (F : Type*) [Field F] [Algebra R F] [IsFractionRing R F]

def content (x : (FiniteAdeleRing R F)ˣ) : FractionalIdeal R⁰ F :=
  ∏ᶠ v : HeightOneSpectrum R, (v.asIdeal : FractionalIdeal R⁰ F) ^ expAt R F x v

omit [IsDedekindDomain R] in
lemma coeIdeal_asIdeal_ne_zero (v : HeightOneSpectrum R) : (v.asIdeal : FractionalIdeal R⁰ F) ≠ 0 :=
  FractionalIdeal.coeIdeal_ne_zero.mpr v.ne_bot

lemma mulSupport_zpow_subset (ex : HeightOneSpectrum R → ℤ) :
    Function.mulSupport (fun v : HeightOneSpectrum R => (v.asIdeal : FractionalIdeal R⁰ F) ^ ex v) ⊆ Function.support ex := by
  intro v hv
  simp only [Function.mem_mulSupport, ne_eq] at hv ⊢
  intro h0
  exact hv (by rw [h0, zpow_zero])

lemma content_ne_zero (x : (FiniteAdeleRing R F)ˣ) : content R F x ≠ 0 := by
  rw [content, finprod_eq_prod_of_mulSupport_subset _ (s := (finite_support_expAt R F x).toFinset)
    (by simpa using mulSupport_zpow_subset R F _)]
  exact Finset.prod_ne_zero_iff.mpr fun v _ => zpow_ne_zero _ (coeIdeal_asIdeal_ne_zero R F v)

theorem count_content (v : HeightOneSpectrum R) (x : (FiniteAdeleRing R F)ˣ) :
    FractionalIdeal.count F v (content R F x) = expAt R F x v :=
  FractionalIdeal.count_finprod F v _ (eventually_expAt_eq_zero R F x)

theorem eq_of_count_eq {I J : FractionalIdeal R⁰ F} (hI : I ≠ 0) (hJ : J ≠ 0)
    (h : ∀ v : HeightOneSpectrum R, FractionalIdeal.count F v I = FractionalIdeal.count F v J) : I = J := by
  rw [← FractionalIdeal.finprod_heightOneSpectrum_factorization' F hI, ← FractionalIdeal.finprod_heightOneSpectrum_factorization' F hJ]
  exact finprod_congr fun v => by rw [h v]

end counts

include K L in
omit [IsDedekindDomain A] [Algebra.IsIntegral A B] [IsDedekindDomain B] [IsFractionRing B L] in
theorem faithfulSMul_AB : FaithfulSMul A B :=
  (faithfulSMul_iff_algebraMap_injective A B).2 (algebraMap_injective_of_field_isFractionRing A B K L)

include K in

theorem count_coe_map (v : HeightOneSpectrum A) (w : HeightOneSpectrum B) :
    FractionalIdeal.count L w ((v.asIdeal.map (algebraMap A B) : Ideal B) : FractionalIdeal B⁰ L) =
      (v.asIdeal.ramificationIdx' w.asIdeal : ℤ) * (if w.asIdeal.under A = v.asIdeal then 1 else 0) := by
  classical
  haveI : FaithfulSMul A B := faithfulSMul_AB A K L B
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  have hne : ∀ P ∈ (v.asIdeal.primesOver B).toFinset, P ≠ ⊥ := fun P hP =>
    Ideal.ne_bot_of_mem_primesOver v.ne_bot (Set.mem_toFinset.1 hP)
  have hcoe : ((v.asIdeal.map (algebraMap A B) : Ideal B) : FractionalIdeal B⁰ L) =
      ∏ P ∈ (v.asIdeal.primesOver B).toFinset, (P : FractionalIdeal B⁰ L) ^ v.asIdeal.ramificationIdx' P := by
    rw [Ideal.map_algebraMap_eq_finsetProd_pow (R := B) (p := v.asIdeal) v.ne_bot]
    exact (map_prod (FractionalIdeal.coeIdealHom B⁰ L) _ _).trans (Finset.prod_congr rfl fun P hP => by
      haveI := (Set.mem_toFinset.1 hP).1
      haveI := (Set.mem_toFinset.1 hP).2
      rw [map_pow, ← Ideal.ramificationIdx'_eq_ramificationIdx (p := v.asIdeal) (q := P) v.ne_bot]
      rfl)
  rw [hcoe, FractionalIdeal.count_prod]
  ·
    have hterm : ∀ P ∈ (v.asIdeal.primesOver B).toFinset,
        FractionalIdeal.count L w ((P : FractionalIdeal B⁰ L) ^ v.asIdeal.ramificationIdx' P) =
          (v.asIdeal.ramificationIdx' P : ℤ) * (if P = w.asIdeal then 1 else 0) := by
      intro P hP
      have hP' := Set.mem_toFinset.1 hP
      let wP : HeightOneSpectrum B := ⟨P, hP'.1, hne P hP⟩
      rw [FractionalIdeal.count_pow, show (P : FractionalIdeal B⁰ L) = (wP.asIdeal : FractionalIdeal B⁰ L) from rfl]
      by_cases h : P = w.asIdeal
      · have : wP = w := HeightOneSpectrum.ext h
        rw [this, FractionalIdeal.count_self, if_pos h]
      · have : wP ≠ w := fun h' => h (congrArg HeightOneSpectrum.asIdeal h')
        rw [FractionalIdeal.count_maximal_coprime L w this, if_neg h]
    rw [Finset.sum_congr rfl hterm]
    by_cases hw : w.asIdeal.under A = v.asIdeal
    · have hmem : w.asIdeal ∈ (v.asIdeal.primesOver B).toFinset :=
        Set.mem_toFinset.2 ⟨w.isPrime, ⟨hw.symm⟩⟩
      rw [Finset.sum_eq_single_of_mem w.asIdeal hmem (fun P _ hPw => by rw [if_neg hPw, mul_zero]), if_pos rfl, if_pos hw]
    · rw [if_neg hw, mul_zero]
      refine Finset.sum_eq_zero fun P hP => ?_
      have hP' := Set.mem_toFinset.1 hP
      have : P ≠ w.asIdeal := fun h => hw (by rw [← h]; exact hP'.2.over.symm)
      rw [if_neg this, mul_zero]
  · intro P hP
    exact pow_ne_zero _ (FractionalIdeal.coeIdeal_ne_zero.mpr (hne P hP))

include K in
theorem coe_map_ne_zero (v : HeightOneSpectrum A) : ((v.asIdeal.map (algebraMap A B) : Ideal B) : FractionalIdeal B⁰ L) ≠ 0 := by
  haveI : FaithfulSMul A B := faithfulSMul_AB A K L B
  exact FractionalIdeal.coeIdeal_ne_zero.mpr (Ideal.map_ne_bot_of_ne_bot v.ne_bot)

omit [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L] [Algebra.IsIntegral A B] in

theorem rhs_eq_prod (x : (FiniteAdeleRing A K)ˣ) :
    ∏ᶠ v : HeightOneSpectrum A, ((v.asIdeal.map (algebraMap A B) : Ideal B) : FractionalIdeal B⁰ L) ^ expAt A K x v =
      ∏ v ∈ (finite_support_expAt A K x).toFinset, ((v.asIdeal.map (algebraMap A B) : Ideal B) : FractionalIdeal B⁰ L) ^ expAt A K x v := by
  apply finprod_eq_prod_of_mulSupport_subset
  intro v hv
  simp only [Function.mem_mulSupport, Set.Finite.coe_toFinset, Function.mem_support] at hv ⊢
  intro h0
  exact hv (by rw [h0, zpow_zero])

theorem content_conormUnit (x : (FiniteAdeleRing A K)ˣ) :
    content B L (conormUnit A K L B x) =
      ∏ᶠ v : HeightOneSpectrum A, ((v.asIdeal.map (algebraMap A B) : Ideal B) : FractionalIdeal B⁰ L) ^ expAt A K x v := by
  classical
  rw [rhs_eq_prod]
  apply eq_of_count_eq B L (content_ne_zero B L _)
    (Finset.prod_ne_zero_iff.mpr fun v _ => zpow_ne_zero _ (coe_map_ne_zero A K L B v))
  intro w
  rw [count_content, expAt_conormUnit, FractionalIdeal.count_prod L w _ _
    (fun v _ => zpow_ne_zero _ (coe_map_ne_zero A K L B v))]
  simp_rw [FractionalIdeal.count_zpow, count_coe_map A K L B]

  have key : ∀ v : HeightOneSpectrum A, (w.asIdeal.under A = v.asIdeal) ↔ w.under A = v := fun v =>
    ⟨fun h => HeightOneSpectrum.ext h, fun h => by rw [← h]; rfl⟩
  by_cases hmem : w.under A ∈ (finite_support_expAt A K x).toFinset
  · rw [Finset.sum_eq_single_of_mem (w.under A) hmem]
    · rw [if_pos (show w.asIdeal.under A = (w.under A).asIdeal from rfl), mul_one, mul_comm]
    · intro v _ hv
      rw [if_neg (fun h => hv ((key v).1 h).symm), mul_zero, mul_zero]
  · have h0 : expAt A K x (w.under A) = 0 := by
      simpa [Function.mem_support] using hmem
    rw [h0, mul_zero]
    refine (Finset.sum_eq_zero fun v hv => ?_).symm
    by_cases hvw : w.asIdeal.under A = v.asIdeal
    · exact absurd (((key v).1 hvw) ▸ hv) hmem
    · rw [if_neg hvw, mul_zero, mul_zero]

end
end P2mS25F0c

open IsDedekindDomain in
open scoped nonZeroDivisors in
theorem solution
    (A K L B : Type*) [CommRing A] [CommRing B] [Algebra A B] [Field K] [Field L]
    [Algebra A K] [IsFractionRing A K] [Algebra B L] [IsDedekindDomain A]
    [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]
    [Algebra.IsIntegral A B] [IsFractionRing B L] [IsDedekindDomain B]
    (x : (FiniteAdeleRing A K)ˣ) :
    (∀ w : HeightOneSpectrum B,
      Valued.v (((Units.map (M4aHerbrand.Bridge.finiteConorm A K L B).toMonoidHom x : (FiniteAdeleRing B L)ˣ) :
        FiniteAdeleRing B L) w) =
        Valued.v ((x : FiniteAdeleRing A K) (w.under A)) ^ (w.under A).asIdeal.ramificationIdx' w.asIdeal) ∧
    ∏ᶠ w : HeightOneSpectrum B, (w.asIdeal : FractionalIdeal B⁰ L) ^
        (-(WithZero.log (Valued.v (((Units.map (M4aHerbrand.Bridge.finiteConorm A K L B).toMonoidHom x :
          (FiniteAdeleRing B L)ˣ) : FiniteAdeleRing B L) w)))) =
      ∏ᶠ v : HeightOneSpectrum A, ((v.asIdeal.map (algebraMap A B) : Ideal B) : FractionalIdeal B⁰ L) ^
        (-(WithZero.log (Valued.v ((x : FiniteAdeleRing A K) v)))) :=
  ⟨P2mS25F0c.valued_conormUnit A K L B x, P2mS25F0c.content_conormUnit A K L B x⟩
