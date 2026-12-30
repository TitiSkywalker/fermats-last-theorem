module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Modules.Sheaf
public import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.KleisliCat
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.Substructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
public import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Mathlib
public import Definitions.Def_AlgebraicGeometry_TwoChartCechLaurentChart
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCoverSectional
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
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
namespace P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_exists_ringHom_functionField_laurentSeries_of_isCompletionAlong

universe u v

open CategoryTheory
open AlgebraicGeometry

set_option autoImplicit false

theorem solution {k : Type u} [Field k] {X : AlgebraicGeometry.Scheme.{u}} [AlgebraicGeometry.IsIntegral X]
    (𝒱 : X.TwoAffineOpenCover) (c : X ⟶ AlgebraicGeometry.Spec (.of k))
    [AlgebraicGeometry.SmoothOfRelativeDimension 1 c] [Nonempty (↑(𝒱.U0 ⊓ 𝒱.U1) : AlgebraicGeometry.Scheme.{u})]
    (σ : AlgebraicGeometry.Spec (.of k) ⟶ X) (hσ : σ ≫ c = 𝟙 _) (hU : Set.range σ.base ⊆ (𝒱.U0 : Set X))
    (Λ : (𝒱.cover c).LaurentChart)
    (hΛ : Λ.IsCompletionAlong (𝒱.cover c).ρ0 (AlgebraicGeometry.Scheme.TwoAffineOpenCover.sectionAlgHom σ hσ hU))
    [Algebra k X.functionField] (v : AlgebraicCurve.Place k X.functionField)
    (hv : (algebraMap (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) X.functionField).range =
      v.toValuationSubring.toSubring) :
    ∃ Λ' : X.functionField →+* LaurentSeries k,
      (∀ y : (𝒱.cover c).A01, Λ' ((X.germToFunctionField (𝒱.U0 ⊓ 𝒱.U1)).hom y) = Λ.expand y) ∧
        (∀ f : X.functionField, f ∈ v.toValuationSubring ↔ Λ' f ∈ (HahnSeries.ofPowerSeries ℤ k).range) := by
  classical

  have hx0 : σ.base (IsLocalRing.closedPoint k) ∈ 𝒱.U0 := hU ⟨_, rfl⟩
  have hU0 : IsAffineOpen 𝒱.U0 := 𝒱.isAffineOpen_U0
  have hU01 : IsAffineOpen (𝒱.U0 ⊓ 𝒱.U1) := 𝒱.isAffineOpen_inf
  haveI : Nonempty (𝒱.U0 : X.Opens) := ⟨⟨_, hx0⟩⟩
  haveI hne01 : Nonempty ((𝒱.U0 ⊓ 𝒱.U1 : X.Opens)) := ‹Nonempty (↑(𝒱.U0 ⊓ 𝒱.U1) : Scheme.{u})›
  haveI hF0 : IsFractionRing Γ(X, 𝒱.U0) X.functionField :=
    functionField_isFractionRing_of_isAffineOpen X 𝒱.U0 hU0
  haveI hF01 : IsFractionRing Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField :=
    functionField_isFractionRing_of_isAffineOpen X _ hU01

  have hres : ∀ a : Γ(X, 𝒱.U0),
      algebraMap Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField ((𝒱.cover c).ρ0 a) =
        algebraMap Γ(X, 𝒱.U0) X.functionField a := fun a => by
    rw [Scheme.TwoAffineOpenCover.cover_ρ0_apply]
    simp only [RingHom.algebraMap_toAlgebra]
    change (X.presheaf.map (homOfLE _).op ≫ X.germToFunctionField (𝒱.U0 ⊓ 𝒱.U1)).hom a = _
    rw [Scheme.germToFunctionField, X.presheaf.germ_res]

  set e : (𝒱.cover c).A0 →ₐ[k] k := Scheme.TwoAffineOpenCover.sectionAlgHom σ hσ hU with hedef
  have hI : RingHom.ker e.toRingHom ≠ ⊤ := RingHom.ker_ne_top _

  haveI : IsDomain (𝒱.cover c).A0 := inferInstanceAs (IsDomain Γ(X, 𝒱.U0))
  haveI : LocallyOfFiniteType c := by
    haveI : Smooth c := SmoothOfRelativeDimension.smooth 1 c
    infer_instance
  haveI : IsNoetherianRing (𝒱.cover c).A0 := by
    have hft : (c.appLE ⊤ 𝒱.U0 le_top).hom.FiniteType :=
      HasRingHomProperty.appLE (P := @LocallyOfFiniteType) c inferInstance ⟨⊤, isAffineOpen_top _⟩ ⟨𝒱.U0, hU0⟩
        le_top
    have hft' : (algebraMap k (𝒱.cover c).A0).FiniteType := by
      change ((Scheme.ΓSpecIso (.of k)).inv ≫ c.appLE ⊤ 𝒱.U0 le_top).hom.FiniteType
      rw [CommRingCat.hom_comp]
      exact RingHom.FiniteType.comp hft
        (RingHom.FiniteType.of_surjective _ (Scheme.ΓSpecIso (.of k)).commRingCatIsoToRingEquiv.symm.surjective)
    rw [RingHom.finiteType_algebraMap] at hft'
    exact Algebra.FiniteType.isNoetherianRing k _
  have hθ : ∀ b : (𝒱.cover c).A0, Λ.expand ((𝒱.cover c).ρ0 b) = 0 → b = 0 := by
    intro b hb
    have hmem : b ∈ ⨅ n : ℕ, RingHom.ker e.toRingHom ^ n := by
      refine Ideal.mem_iInf.mpr fun n => (hΛ.forall_coeff_eq_zero_iff n b).mp fun j _ => ?_
      rw [hb, HahnSeries.coeff_zero]
    rwa [Ideal.iInf_pow_eq_bot_of_isDomain _ hI, Ideal.mem_bot] at hmem

  have hinj : Function.Injective (Λ.expand : Γ(X, 𝒱.U0 ⊓ 𝒱.U1) →+* LaurentSeries k) := by
    rw [injective_iff_map_eq_zero]
    intro y hy
    obtain ⟨a, b, hb, hab⟩ := IsFractionRing.div_surjective (A := Γ(X, 𝒱.U0))
      (algebraMap Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField y)
    have hb' : algebraMap Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField ((𝒱.cover c).ρ0 b) ≠ 0 := by
      rw [hres]
      exact IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors hb
    rw [← hres a, ← hres b, div_eq_iff hb', ← map_mul] at hab
    have hab' := IsFractionRing.injective Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField hab
    have h0 : Λ.expand ((𝒱.cover c).ρ0 a) = 0 := by
      rw [hab']
      exact (map_mul Λ.expand y _).trans (by rw [hy, zero_mul])
    have ha : a = 0 := hθ a h0
    have hy0 : algebraMap Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField y = 0 := by
      have : algebraMap Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField ((𝒱.cover c).ρ0 a) = 0 := by
        rw [hres, ha, map_zero]
      rw [hab', map_mul] at this
      exact (mul_eq_zero.mp this).resolve_right hb'
    exact (map_eq_zero_iff _ (IsFractionRing.injective Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField)).mp hy0

  let Λ' : X.functionField →+* LaurentSeries k :=
    IsFractionRing.lift (A := Γ(X, 𝒱.U0 ⊓ 𝒱.U1)) (K := X.functionField) hinj
  have hΛ'01 : ∀ y : Γ(X, 𝒱.U0 ⊓ 𝒱.U1),
      Λ' (algebraMap Γ(X, 𝒱.U0 ⊓ 𝒱.U1) X.functionField y) = Λ.expand y :=
    fun y => IsFractionRing.lift_algebraMap (A := Γ(X, 𝒱.U0 ⊓ 𝒱.U1)) (K := X.functionField) hinj y
  have hΛ'0 : ∀ a : Γ(X, 𝒱.U0),
      Λ' (algebraMap Γ(X, 𝒱.U0) X.functionField a) = Λ.expand ((𝒱.cover c).ρ0 a) := fun a => by
    rw [← hres, hΛ'01]
  refine ⟨Λ', fun y => hΛ'01 y, ?_⟩

  letI := X.presheaf.algebra_section_stalk (⟨_, hx0⟩ : 𝒱.U0)
  haveI hloc : IsLocalization.AtPrime (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k)))
      (hU0.primeIdealOf ⟨_, hx0⟩).asIdeal := hU0.isLocalization_stalk ⟨_, hx0⟩
  haveI : IsScalarTower Γ(X, 𝒱.U0) (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) X.functionField :=
    functionField_isScalarTower X 𝒱.U0 ⟨_, hx0⟩
  set 𝔭 : Ideal Γ(X, 𝒱.U0) := (hU0.primeIdealOf ⟨_, hx0⟩).asIdeal with h𝔭
  set φ := algebraMap (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) X.functionField with hφ

  have hreg : ∀ b : Γ(X, 𝒱.U0), ∃ p : PowerSeries k,
      HahnSeries.ofPowerSeries ℤ k p = Λ.expand ((𝒱.cover c).ρ0 b) := fun b => hΛ.isRegular b
  choose p hp using hreg

  have hcoeff : ∀ b : Γ(X, 𝒱.U0), PowerSeries.constantCoeff (p b) = 0 ↔ e b = 0 := fun b => by
    have h1 := hΛ.forall_coeff_eq_zero_iff 1 b
    rw [pow_one, RingHom.mem_ker] at h1
    rw [show (e b = 0 ↔ e.toRingHom b = 0) from Iff.rfl, ← h1]
    constructor
    · intro h j hj
      obtain rfl : j = 0 := by omega
      rw [← hp b, Nat.cast_zero, show ((0 : ℤ)) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff]
      simpa using h
    · intro h
      have := h 0 (by omega)
      rw [← hp b, HahnSeries.ofPowerSeries_apply_coeff] at this
      simpa using this

  have hle : (⊤ : (Spec (CommRingCat.of k)).Opens) ≤ σ ⁻¹ᵁ 𝒱.U0 := fun y _ => hU ⟨y, rfl⟩
  have hgerm : σ.appLE 𝒱.U0 ⊤ hle ≫ (Spec (.of k)).presheaf.germ ⊤ (IsLocalRing.closedPoint k) trivial
      = X.presheaf.germ 𝒱.U0 (σ.base (IsLocalRing.closedPoint k)) hx0 ≫ σ.stalkMap (IsLocalRing.closedPoint k) := by
    rw [Scheme.Hom.appLE, Category.assoc, TopCat.Presheaf.germ_res, Scheme.Hom.germ_stalkMap]
  have hunit : ∀ b : Γ(X, 𝒱.U0), e b ≠ 0 ↔ b ∈ 𝔭.primeCompl := fun b => by
    rw [← IsLocalization.AtPrime.isUnit_to_map_iff (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) 𝔭 b,
      ← isUnit_iff_ne_zero]
    have halg : algebraMap Γ(X, 𝒱.U0) (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) b =
        X.presheaf.germ 𝒱.U0 (σ.base (IsLocalRing.closedPoint k)) hx0 b := rfl
    have h1 : (σ.stalkMap (IsLocalRing.closedPoint k)).hom
          (X.presheaf.germ 𝒱.U0 (σ.base (IsLocalRing.closedPoint k)) hx0 b) =
        ((Spec (.of k)).presheaf.germ ⊤ (IsLocalRing.closedPoint k) trivial).hom (σ.appLE 𝒱.U0 ⊤ hle b) := by
      have := congrArg (fun f : Γ(X, 𝒱.U0) ⟶ _ => f.hom b) hgerm
      simpa only [CommRingCat.hom_comp, RingHom.comp_apply] using this.symm
    have h2 : ((Spec (.of k)).presheaf.germ ⊤ (IsLocalRing.closedPoint k) trivial).hom (σ.appLE 𝒱.U0 ⊤ hle b) =
        (stalkClosedPointIso (.of k)).inv.hom ((Scheme.ΓSpecIso (.of k)).hom.hom (σ.appLE 𝒱.U0 ⊤ hle b)) := by
      have := congrArg (fun f : Γ(Spec (CommRingCat.of k), ⊤) ⟶ _ => f.hom (σ.appLE 𝒱.U0 ⊤ hle b))
        (ΓSpecIso_hom_stalkClosedPointIso_inv (CommRingCat.of k))
      simpa only [CommRingCat.hom_comp, RingHom.comp_apply] using this.symm
    have he : e b = (Scheme.ΓSpecIso (.of k)).hom.hom (σ.appLE 𝒱.U0 ⊤ hle b) := rfl
    rw [he, halg, ← isUnit_map_iff (σ.stalkMap (IsLocalRing.closedPoint k)).hom, h1, h2]
    constructor
    · intro h
      exact h.map _
    · intro h
      simpa using h.map (stalkClosedPointIso (CommRingCat.of k)).hom.hom

  have hsc : ∀ z : Γ(X, 𝒱.U0),
      φ (algebraMap Γ(X, 𝒱.U0) (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) z) =
        algebraMap Γ(X, 𝒱.U0) X.functionField z := fun z => by
    rw [hφ]
    exact (IsScalarTower.algebraMap_apply _ _ _ z).symm
  have hkey : ∀ (a : Γ(X, 𝒱.U0)) (b : 𝔭.primeCompl), ∃ q : PowerSeries k,
      Λ' (φ (IsLocalization.mk' _ a b)) = HahnSeries.ofPowerSeries ℤ k q ∧
        (PowerSeries.constantCoeff q = 0 ↔ a ∈ 𝔭) := fun a b => by
    have hbu : IsUnit (p b) := by
      rw [PowerSeries.isUnit_iff_constantCoeff, isUnit_iff_ne_zero, Ne, hcoeff]
      exact (hunit b).mpr b.2
    obtain ⟨ub, hub⟩ := hbu
    refine ⟨p a * ↑ub⁻¹, ?_, ?_⟩
    · have h2 := congrArg (fun s => Λ' (φ s))
        (IsLocalization.mk'_spec (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) a b)
      simp only [map_mul] at h2
      rw [hsc, hsc, hΛ'0, hΛ'0, ← hp, ← hp, ← hub] at h2
      have hne : HahnSeries.ofPowerSeries ℤ k (↑ub : PowerSeries k) ≠ 0 := (ub.isUnit.map _).ne_zero
      rw [map_mul, map_units_inv, ← h2, mul_assoc, mul_inv_cancel₀ hne, mul_one]
    · have hu : PowerSeries.constantCoeff (↑ub⁻¹ : PowerSeries k) ≠ 0 := ((ub⁻¹).isUnit.map _).ne_zero
      rw [map_mul, mul_eq_zero, or_iff_left hu, hcoeff]
      have := hunit a
      tauto

  have hmemv : ∀ f : X.functionField, f ∈ v.toValuationSubring ↔ f ∈ φ.range := fun f => by
    rw [hv]; rfl
  intro f
  constructor
  · intro hf
    obtain ⟨s, rfl⟩ := (hmemv f).mp hf
    obtain ⟨⟨a, b⟩, rfl⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl s
    obtain ⟨q, hq, -⟩ := hkey a b
    exact ⟨q, hq.symm⟩
  · rintro ⟨r, hr⟩
    by_contra hfv
    have hf0 : f ≠ 0 := by
      rintro rfl
      exact hfv (zero_mem _)
    have hinv : f⁻¹ ∈ v.toValuationSubring := (v.toValuationSubring.mem_or_inv_mem f).resolve_left hfv
    obtain ⟨s, hs⟩ := (hmemv _).mp hinv
    obtain ⟨⟨a, b⟩, rfl⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl s
    by_cases ha : a ∈ 𝔭
    · obtain ⟨q, hq, hq0⟩ := hkey a b
      have h1 : HahnSeries.ofPowerSeries ℤ k (r * q) = HahnSeries.ofPowerSeries ℤ k 1 := by
        rw [map_mul, hr, ← hq, hs, ← map_mul, mul_inv_cancel₀ hf0, map_one, map_one]
      have h3 := congrArg PowerSeries.constantCoeff (HahnSeries.ofPowerSeries_injective h1)
      rw [map_mul, hq0.mpr ha, mul_zero, map_one] at h3
      exact zero_ne_one h3
    · apply hfv
      obtain ⟨u, hu⟩ := (IsLocalization.AtPrime.isUnit_mk'_iff
        (X.presheaf.stalk (σ.base (IsLocalRing.closedPoint k))) 𝔭 a b).mpr ha
      refine (hmemv f).mpr ⟨↑u⁻¹, ?_⟩
      rw [map_units_inv, hu, hs, inv_inv]
