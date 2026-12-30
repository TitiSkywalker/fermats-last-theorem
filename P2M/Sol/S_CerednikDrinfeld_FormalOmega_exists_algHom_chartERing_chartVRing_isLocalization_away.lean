module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Sigma.Order
import Mathlib.Data.UInt
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
public import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Lex
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
import Lean.Compiler.LCNF.Main
import Lean.Compiler.LCNF.PassManager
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
import Definitions.Def_CerednikDrinfeld_Ribbon
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalOmega_exists_algHom_chartERing_chartVRing_isLocalization_away

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace VertexInEdgeAux

noncomputable section

variable (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r : ℕ) (n : ℕ)

theorem ringHom_ext_E {T : Type} [CommRing T] {g₁ g₂ : chartERing 𝒪 π r →+* T}
    (h : g₁.comp (algebraMap 𝒪 (chartERing 𝒪 π r)) = g₂.comp (algebraMap 𝒪 (chartERing 𝒪 π r)))
    (hξ : g₁ (chartERing.ξ 𝒪 π r) = g₂ (chartERing.ξ 𝒪 π r))
    (hη : g₁ (chartERing.η 𝒪 π r) = g₂ (chartERing.η 𝒪 π r)) : g₁ = g₂ := by
  letI : Algebra 𝒪 T := (g₁.comp (algebraMap 𝒪 (chartERing 𝒪 π r))).toAlgebra
  let a₁ : chartERing 𝒪 π r →ₐ[𝒪] T := ⟨g₁, fun _ => rfl⟩
  let a₂ : chartERing 𝒪 π r →ₐ[𝒪] T := ⟨g₂, fun x => (RingHom.congr_fun h x).symm⟩
  have h12 : a₁ = a₂ :=
    (chartERing.corepEquiv 𝒪 π r T).injective (Subtype.ext (Prod.ext (by exact hξ) (hη)))
  exact RingHom.ext fun z => AlgHom.congr_fun h12 z

theorem ringHom_ext_V {T : Type} [CommRing T] {g₁ g₂ : chartVRing 𝒪 r →+* T}
    (h : g₁.comp (algebraMap 𝒪 (chartVRing 𝒪 r)) = g₂.comp (algebraMap 𝒪 (chartVRing 𝒪 r)))
    (hζ : g₁ (chartVRing.ζ 𝒪 r) = g₂ (chartVRing.ζ 𝒪 r)) : g₁ = g₂ := by
  letI : Algebra 𝒪 T := (g₁.comp (algebraMap 𝒪 (chartVRing 𝒪 r))).toAlgebra
  let a₁ : chartVRing 𝒪 r →ₐ[𝒪] T := ⟨g₁, fun _ => rfl⟩
  let a₂ : chartVRing 𝒪 r →ₐ[𝒪] T := ⟨g₂, fun x => (RingHom.congr_fun h x).symm⟩
  have h12 : a₁ = a₂ :=
    (chartVRing.corepEquiv 𝒪 r T).injective (Subtype.ext (hζ))
  exact RingHom.ext fun z => AlgHom.congr_fun h12 z

abbrev IE : Ideal (chartERing 𝒪 π r) := Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}

abbrev IV : Ideal (chartVRing 𝒪 r) := Ideal.span {(algebraMap 𝒪 (chartVRing 𝒪 r) π) ^ (n + 1)}

abbrev An : Type := chartERing 𝒪 π r ⧸ IE 𝒪 π r n

abbrev Pn : Type := chartVRing 𝒪 r ⧸ IV 𝒪 π r n

abbrev ξb : An 𝒪 π r n := Ideal.Quotient.mk _ (chartERing.ξ 𝒪 π r)

abbrev ηb : An 𝒪 π r n := Ideal.Quotient.mk _ (chartERing.η 𝒪 π r)

abbrev ζb : Pn 𝒪 π r n := Ideal.Quotient.mk _ (chartVRing.ζ 𝒪 r)

theorem algebraMap_An_pow_eq_zero : (algebraMap 𝒪 (An 𝒪 π r n) π) ^ (n + 1) = 0 := by
  rw [← Ideal.Quotient.mk_algebraMap, ← map_pow]
  exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton _))

theorem algebraMap_Pn_pow_eq_zero : (algebraMap 𝒪 (Pn 𝒪 π r n) π) ^ (n + 1) = 0 := by
  rw [← Ideal.Quotient.mk_algebraMap, ← map_pow]
  exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton _))

theorem isNilpotent_algebraMap_Pn : IsNilpotent (algebraMap 𝒪 (Pn 𝒪 π r n) π) :=
  ⟨n + 1, algebraMap_Pn_pow_eq_zero 𝒪 π r n⟩

theorem isUnit_ζ (hr : 1 ≤ r) : IsUnit (chartVRing.ζ 𝒪 r) := by
  have h := chartVRing.isUnit_ζ_pow_sub 𝒪 r
  have hpow : chartVRing.ζ 𝒪 r ^ r = chartVRing.ζ 𝒪 r * chartVRing.ζ 𝒪 r ^ (r - 1) := by
    rw [← pow_succ', Nat.sub_add_cancel hr]
  have hfac : chartVRing.ζ 𝒪 r ^ r - chartVRing.ζ 𝒪 r =
      chartVRing.ζ 𝒪 r * (chartVRing.ζ 𝒪 r ^ (r - 1) - 1) := by
    rw [hpow]; ring
  rw [hfac] at h
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_ξ_pow_sub_one : IsUnit (chartERing.ξ 𝒪 π r ^ (r - 1) - 1) :=
  isUnit_of_mul_isUnit_left (chartERing.isUnit_discr 𝒪 π r)

theorem isUnit_ζb (hr : 1 ≤ r) : IsUnit (ζb 𝒪 π r n) := (isUnit_ζ 𝒪 r hr).map _

theorem isUnit_ζb_pow_sub : IsUnit (ζb 𝒪 π r n ^ r - ζb 𝒪 π r n) := by
  have h := (chartVRing.isUnit_ζ_pow_sub 𝒪 r).map (Ideal.Quotient.mk (IV 𝒪 π r n))
  rwa [map_sub, map_pow] at h

def xV (hr : 1 ≤ r) : (chartVUnit 𝒪 r).obj (Pn 𝒪 π r n) :=
  ⟨ζb 𝒪 π r n, isUnit_ζb_pow_sub 𝒪 π r n, isUnit_ζb 𝒪 π r n hr⟩

def xE (hr : 2 ≤ r) : (chartE 𝒪 π r).obj (Pn 𝒪 π r n) :=
  vertexToEdge π hr (Pn 𝒪 π r n) (isNilpotent_algebraMap_Pn 𝒪 π r n) (xV 𝒪 π r n (le_trans one_le_two hr))

def ι₀ (hr : 2 ≤ r) : chartERing 𝒪 π r →ₐ[𝒪] Pn 𝒪 π r n := chartERing.lift (xE 𝒪 π r n hr)

theorem ι₀_ξ (hr : 2 ≤ r) : ι₀ 𝒪 π r n hr (chartERing.ξ 𝒪 π r) = ζb 𝒪 π r n := chartERing.lift_ξ _

theorem ι₀_η (hr : 2 ≤ r) : ι₀ 𝒪 π r n hr (chartERing.η 𝒪 π r) =
    algebraMap 𝒪 (Pn 𝒪 π r n) π * ↑((isUnit_ζb 𝒪 π r n (le_trans one_le_two hr)).unit⁻¹) :=
  chartERing.lift_η _

theorem ι₀_η_mul_ζb (hr : 2 ≤ r) : ι₀ 𝒪 π r n hr (chartERing.η 𝒪 π r) * ζb 𝒪 π r n =
    algebraMap 𝒪 (Pn 𝒪 π r n) π := by
  rw [ι₀_η, mul_assoc]
  have : (↑((isUnit_ζb 𝒪 π r n (le_trans one_le_two hr)).unit⁻¹) : Pn 𝒪 π r n) * ζb 𝒪 π r n = 1 :=
    (isUnit_ζb 𝒪 π r n (le_trans one_le_two hr)).val_inv_mul
  rw [this, mul_one]

theorem ι₀_vanishes (hr : 2 ≤ r) : ∀ a ∈ IE 𝒪 π r n, ι₀ 𝒪 π r n hr a = 0 := by
  intro a ha
  obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp ha
  rw [map_mul, map_pow, AlgHom.commutes, algebraMap_Pn_pow_eq_zero, mul_zero]

def ι (hr : 2 ≤ r) : An 𝒪 π r n →ₐ[𝒪] Pn 𝒪 π r n :=
  Ideal.Quotient.liftₐ (IE 𝒪 π r n) (ι₀ 𝒪 π r n hr) (ι₀_vanishes 𝒪 π r n hr)

theorem ι_mk (hr : 2 ≤ r) (a : chartERing 𝒪 π r) :
    ι 𝒪 π r n hr (Ideal.Quotient.mk _ a) = ι₀ 𝒪 π r n hr a := by
  rw [ι, Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk]
  rfl

theorem ι_ξb (hr : 2 ≤ r) : ι 𝒪 π r n hr (ξb 𝒪 π r n) = ζb 𝒪 π r n := by
  rw [ξb, ι_mk, ι₀_ξ]

theorem ι_ηb_mul_ζb (hr : 2 ≤ r) : ι 𝒪 π r n hr (ηb 𝒪 π r n) * ζb 𝒪 π r n = algebraMap 𝒪 (Pn 𝒪 π r n) π := by
  rw [ηb, ι_mk, ι₀_η_mul_ζb]

abbrev L : Type := Localization.Away (ξb 𝒪 π r n)

theorem isUnit_pow_sub_algebraMap_ξb (hr : 1 ≤ r) :
    IsUnit ((algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ξb 𝒪 π r n)) ^ r -
      algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ξb 𝒪 π r n)) := by
  set z := algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ξb 𝒪 π r n) with hz
  have hzU : IsUnit z := IsLocalization.Away.algebraMap_isUnit (ξb 𝒪 π r n)
  have h2 : IsUnit (z ^ (r - 1) - 1) := by
    have h := ((isUnit_ξ_pow_sub_one 𝒪 π r).map (Ideal.Quotient.mk (IE 𝒪 π r n))).map
      (algebraMap (An 𝒪 π r n) (L 𝒪 π r n))
    rwa [map_sub, map_pow, map_one, map_sub, map_pow, map_one] at h
  have hpow : z ^ r = z * z ^ (r - 1) := by
    rw [← pow_succ', Nat.sub_add_cancel hr]
  have hfac : z ^ r - z = z * (z ^ (r - 1) - 1) := by
    rw [hpow]; ring
  rw [hfac]
  exact hzU.mul h2

def g₀ (hr : 1 ≤ r) : chartVRing 𝒪 r →ₐ[𝒪] L 𝒪 π r n :=
  chartVRing.lift ⟨algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ξb 𝒪 π r n), isUnit_pow_sub_algebraMap_ξb 𝒪 π r n hr⟩

theorem g₀_ζ (hr : 1 ≤ r) :
    g₀ 𝒪 π r n hr (chartVRing.ζ 𝒪 r) = algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ξb 𝒪 π r n) :=
  chartVRing.lift_ζ _

theorem g₀_vanishes (hr : 1 ≤ r) : ∀ a ∈ IV 𝒪 π r n, g₀ 𝒪 π r n hr a = 0 := by
  intro a ha
  obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp ha
  rw [map_mul, map_pow, AlgHom.commutes, IsScalarTower.algebraMap_apply 𝒪 (An 𝒪 π r n) (L 𝒪 π r n),
    ← map_pow, algebraMap_An_pow_eq_zero, map_zero, mul_zero]

def g (hr : 1 ≤ r) : Pn 𝒪 π r n →ₐ[𝒪] L 𝒪 π r n :=
  Ideal.Quotient.liftₐ (IV 𝒪 π r n) (g₀ 𝒪 π r n hr) (g₀_vanishes 𝒪 π r n hr)

theorem g_mk (hr : 1 ≤ r) (a : chartVRing 𝒪 r) :
    g 𝒪 π r n hr (Ideal.Quotient.mk _ a) = g₀ 𝒪 π r n hr a := by
  rw [g, Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk]
  rfl

theorem g_ζb (hr : 1 ≤ r) :
    g 𝒪 π r n hr (ζb 𝒪 π r n) = algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ξb 𝒪 π r n) := by
  rw [ζb, g_mk, g₀_ζ]

theorem isUnit_ι_ξb (hr : 2 ≤ r) : IsUnit ((ι 𝒪 π r n hr).toRingHom (ξb 𝒪 π r n)) := by
  show IsUnit (ι 𝒪 π r n hr (ξb 𝒪 π r n))
  rw [ι_ξb]
  exact isUnit_ζb 𝒪 π r n (le_trans one_le_two hr)

def f (hr : 2 ≤ r) : L 𝒪 π r n →+* Pn 𝒪 π r n :=
  IsLocalization.Away.lift (ξb 𝒪 π r n) (isUnit_ι_ξb 𝒪 π r n hr)

theorem f_algebraMap (hr : 2 ≤ r) (a : An 𝒪 π r n) :
    f 𝒪 π r n hr (algebraMap (An 𝒪 π r n) (L 𝒪 π r n) a) = ι 𝒪 π r n hr a :=
  IsLocalization.Away.lift_eq _ _ a

theorem g_comp_ι (hr : 2 ≤ r) :
    (g 𝒪 π r n (le_trans one_le_two hr)).toRingHom.comp (ι 𝒪 π r n hr).toRingHom =
      algebraMap (An 𝒪 π r n) (L 𝒪 π r n) := by
  apply Ideal.Quotient.ringHom_ext
  apply ringHom_ext_E 𝒪 π r
  · ext x
    show g 𝒪 π r n _ (ι 𝒪 π r n hr (Ideal.Quotient.mk _ (algebraMap 𝒪 (chartERing 𝒪 π r) x))) =
      algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (Ideal.Quotient.mk _ (algebraMap 𝒪 (chartERing 𝒪 π r) x))
    rw [Ideal.Quotient.mk_algebraMap, AlgHom.commutes, AlgHom.commutes,
      IsScalarTower.algebraMap_apply 𝒪 (An 𝒪 π r n) (L 𝒪 π r n)]
  · show g 𝒪 π r n _ (ι 𝒪 π r n hr (ξb 𝒪 π r n)) = algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ξb 𝒪 π r n)
    rw [ι_ξb, g_ζb]
  · show g 𝒪 π r n _ (ι 𝒪 π r n hr (ηb 𝒪 π r n)) = algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ηb 𝒪 π r n)

    have hU : IsUnit (g 𝒪 π r n (le_trans one_le_two hr) (ζb 𝒪 π r n)) :=
      (isUnit_ζb 𝒪 π r n (le_trans one_le_two hr)).map _
    have h1 : g 𝒪 π r n (le_trans one_le_two hr) (ι 𝒪 π r n hr (ηb 𝒪 π r n)) *
        g 𝒪 π r n (le_trans one_le_two hr) (ζb 𝒪 π r n) = algebraMap 𝒪 (L 𝒪 π r n) π := by
      rw [← map_mul, ι_ηb_mul_ζb, AlgHom.commutes]
    have h2 : algebraMap (An 𝒪 π r n) (L 𝒪 π r n) (ηb 𝒪 π r n) *
        g 𝒪 π r n (le_trans one_le_two hr) (ζb 𝒪 π r n) = algebraMap 𝒪 (L 𝒪 π r n) π := by
      rw [g_ζb, ← map_mul]
      have : ηb 𝒪 π r n * ξb 𝒪 π r n = algebraMap 𝒪 (An 𝒪 π r n) π := by
        rw [ηb, ξb, ← map_mul, mul_comm, chartERing.ξ_mul_η, Ideal.Quotient.mk_algebraMap]
      rw [this, ← IsScalarTower.algebraMap_apply]
    exact (IsUnit.mul_left_injective hU) (h1.trans h2.symm)

theorem g_comp_f (hr : 2 ≤ r) :
    (g 𝒪 π r n (le_trans one_le_two hr)).toRingHom.comp (f 𝒪 π r n hr) = RingHom.id (L 𝒪 π r n) := by
  apply IsLocalization.ringHom_ext (Submonoid.powers (ξb 𝒪 π r n))
  rw [RingHom.comp_assoc, f, IsLocalization.Away.lift_comp, RingHom.id_comp]
  exact g_comp_ι 𝒪 π r n hr

theorem f_comp_g (hr : 2 ≤ r) :
    (f 𝒪 π r n hr).comp (g 𝒪 π r n (le_trans one_le_two hr)).toRingHom = RingHom.id (Pn 𝒪 π r n) := by
  apply Ideal.Quotient.ringHom_ext
  apply ringHom_ext_V 𝒪 r
  · ext x
    show f 𝒪 π r n hr (g 𝒪 π r n _ (Ideal.Quotient.mk _ (algebraMap 𝒪 (chartVRing 𝒪 r) x))) =
      Ideal.Quotient.mk _ (algebraMap 𝒪 (chartVRing 𝒪 r) x)
    rw [Ideal.Quotient.mk_algebraMap, AlgHom.commutes,
      IsScalarTower.algebraMap_apply 𝒪 (An 𝒪 π r n) (L 𝒪 π r n), f_algebraMap, AlgHom.commutes]
  · show f 𝒪 π r n hr (g 𝒪 π r n _ (ζb 𝒪 π r n)) = ζb 𝒪 π r n
    rw [g_ζb, f_algebraMap, ι_ξb]

def e (hr : 2 ≤ r) : L 𝒪 π r n ≃+* Pn 𝒪 π r n :=
  RingEquiv.ofRingHom (f 𝒪 π r n hr) (g 𝒪 π r n (le_trans one_le_two hr)).toRingHom
    (f_comp_g 𝒪 π r n hr) (g_comp_f 𝒪 π r n hr)

theorem isLocalization_away (hr : 2 ≤ r) :
    @IsLocalization.Away (An 𝒪 π r n) _ (ξb 𝒪 π r n) (Pn 𝒪 π r n) _ (ι 𝒪 π r n hr).toRingHom.toAlgebra := by
  letI : Algebra (An 𝒪 π r n) (Pn 𝒪 π r n) := (ι 𝒪 π r n hr).toRingHom.toAlgebra
  let e' : L 𝒪 π r n ≃ₐ[An 𝒪 π r n] Pn 𝒪 π r n :=
    AlgEquiv.ofRingEquiv (f := e 𝒪 π r n hr) (fun a => f_algebraMap 𝒪 π r n hr a)
  exact IsLocalization.isLocalization_of_algEquiv (Submonoid.powers (ξb 𝒪 π r n)) e'

end

end VertexInEdgeAux

open VertexInEdgeAux in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) {r : ℕ} [Fact r.Prime] (n : ℕ) :
    ∃ ι : ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)})) →ₐ[𝒪] (chartVRing 𝒪 r ⧸ Ideal.span {(algebraMap 𝒪 (chartVRing 𝒪 r) π) ^ (n + 1)}),
      ι (Ideal.Quotient.mk _ (chartERing.ξ 𝒪 π r)) = Ideal.Quotient.mk _ (chartVRing.ζ 𝒪 r) ∧
      ι (Ideal.Quotient.mk _ (chartERing.η 𝒪 π r)) * Ideal.Quotient.mk _ (chartVRing.ζ 𝒪 r) = algebraMap 𝒪 (chartVRing 𝒪 r ⧸ Ideal.span {(algebraMap 𝒪 (chartVRing 𝒪 r) π) ^ (n + 1)}) π ∧
      @IsLocalization.Away ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)})) _ (Ideal.Quotient.mk _ (chartERing.ξ 𝒪 π r)) (chartVRing 𝒪 r ⧸ Ideal.span {(algebraMap 𝒪 (chartVRing 𝒪 r) π) ^ (n + 1)}) _ ι.toRingHom.toAlgebra := by
  have hr : 2 ≤ r := (Fact.out : r.Prime).two_le
  exact ⟨VertexInEdgeAux.ι 𝒪 π r n hr, ι_ξb 𝒪 π r n hr, ι_ηb_mul_ζb 𝒪 π r n hr, isLocalization_away 𝒪 π r n hr⟩
