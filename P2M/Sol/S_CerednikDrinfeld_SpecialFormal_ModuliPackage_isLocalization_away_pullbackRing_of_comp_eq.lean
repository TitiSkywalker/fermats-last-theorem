module
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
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
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PEquiv
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_ModuliPackageDescent
public import Definitions.Def_CerednikDrinfeld_ModuliPackageDeformation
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_isLocalization_away_pullbackRing_of_comp_eq

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.SpecialFormal.ModuliPackage

namespace LocCartAux

theorem surjective_loc {R T R₁ T₁ : Type} [CommRing R] [CommRing T] [CommRing R₁] [CommRing T₁]
    [Algebra R R₁] [Algebra T T₁] (φ : R →+* T) (r : R)
    [IsLocalization.Away r R₁] [IsLocalization.Away (φ r) T₁]
    (φ₁ : R₁ →+* T₁) (h : φ₁.comp (algebraMap R R₁) = (algebraMap T T₁).comp φ)
    (hφ : Function.Surjective φ) : Function.Surjective φ₁ := by
  intro y
  obtain ⟨n, a, hy⟩ := IsLocalization.Away.surj (φ r) y
  obtain ⟨b, rfl⟩ := hφ a
  have hu : IsUnit (algebraMap R R₁ r) := IsLocalization.Away.algebraMap_isUnit r
  obtain ⟨u, hu'⟩ := hu
  have hφu : φ₁ (u : R₁) = algebraMap T T₁ (φ r) := by
    rw [hu']; exact RingHom.congr_fun h r
  refine ⟨algebraMap R R₁ b * ((u⁻¹ : R₁ˣ) : R₁) ^ n, ?_⟩
  have hunit : IsUnit (algebraMap T T₁ (φ r) ^ n) := (IsLocalization.Away.algebraMap_isUnit (φ r)).pow n
  rw [← hunit.mul_left_inj, hy, map_mul, map_pow, mul_assoc, ← mul_pow, ← hφu, ← map_mul,
    Units.inv_mul, map_one, one_pow, mul_one]
  exact RingHom.congr_fun h b

theorem ker_loc_le {R T R₁ T₁ : Type} [CommRing R] [CommRing T] [CommRing R₁] [CommRing T₁]
    [Algebra R R₁] [Algebra T T₁] (φ : R →+* T) (r : R)
    [IsLocalization.Away r R₁] [IsLocalization.Away (φ r) T₁]
    (φ₁ : R₁ →+* T₁) (h : φ₁.comp (algebraMap R R₁) = (algebraMap T T₁).comp φ) :
    RingHom.ker φ₁ ≤ Ideal.map (algebraMap R R₁) (RingHom.ker φ) := by
  intro x hx
  rw [RingHom.mem_ker] at hx
  obtain ⟨n, a, hxa⟩ := IsLocalization.Away.surj r x
  have h0 : algebraMap T T₁ (φ a) = algebraMap T T₁ 0 := by
    rw [map_zero, ← RingHom.comp_apply, ← h, RingHom.comp_apply, ← hxa, map_mul, hx, zero_mul]
  obtain ⟨m, hm⟩ := IsLocalization.Away.exists_of_eq (S := T₁) (φ r) h0
  rw [mul_zero, ← map_pow, ← map_mul, ← RingHom.mem_ker] at hm
  have hmem : algebraMap R R₁ (r ^ m * a) ∈ Ideal.map (algebraMap R R₁) (RingHom.ker φ) :=
    Ideal.mem_map_of_mem _ hm
  have hu : IsUnit (algebraMap R R₁ r ^ (m + n)) := (IsLocalization.Away.algebraMap_isUnit r).pow _
  obtain ⟨u, hu'⟩ := hu
  have hx' : x = algebraMap R R₁ (r ^ m * a) * ((u⁻¹ : R₁ˣ) : R₁) := by
    rw [map_mul, map_pow, ← hxa, eq_comm, Units.mul_inv_eq_iff_eq_mul, hu', pow_add]; ring
  rw [hx']
  exact Ideal.mul_mem_right _ _ hmem

theorem isNilpotent_ker_loc {R T R₁ T₁ : Type} [CommRing R] [CommRing T] [CommRing R₁] [CommRing T₁]
    [Algebra R R₁] [Algebra T T₁] (φ : R →+* T) (r : R)
    [IsLocalization.Away r R₁] [IsLocalization.Away (φ r) T₁]
    (φ₁ : R₁ →+* T₁) (h : φ₁.comp (algebraMap R R₁) = (algebraMap T T₁).comp φ)
    (hn : IsNilpotent (RingHom.ker φ)) : IsNilpotent (RingHom.ker φ₁) := by
  obtain ⟨N, hN⟩ := hn
  refine ⟨N, ?_⟩
  rw [Submodule.zero_eq_bot] at hN ⊢
  rw [eq_bot_iff]
  calc RingHom.ker φ₁ ^ N ≤ (Ideal.map (algebraMap R R₁) (RingHom.ker φ)) ^ N :=
        Ideal.pow_right_mono (ker_loc_le φ r φ₁ h) N
    _ = Ideal.map (algebraMap R R₁) (RingHom.ker φ ^ N) := (Ideal.map_pow _ _ N).symm
    _ = ⊥ := by rw [hN, Ideal.map_bot]

end LocCartAux

open LocCartAux in

theorem locCart
    {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
    (φ' : B' →+* B) (φ'' : B'' →+* B) (g : pullbackRing φ' φ'')
    (B₁ B'₁ B''₁ : Type) [CommRing B₁] [CommRing B'₁] [CommRing B''₁]
    [Algebra B B₁] [Algebra B' B'₁] [Algebra B'' B''₁]
    [IsLocalization.Away (φ' g.1.1) B₁] [IsLocalization.Away g.1.1 B'₁] [IsLocalization.Away g.1.2 B''₁]
    (φ'₁ : B'₁ →+* B₁) (φ''₁ : B''₁ →+* B₁)
    (hφ'₁ : φ'₁.comp (algebraMap B' B'₁) = (algebraMap B B₁).comp φ')
    (hφ''₁ : φ''₁.comp (algebraMap B'' B''₁) = (algebraMap B B₁).comp φ'')
    (δ : pullbackRing φ' φ'' →+* pullbackRing φ'₁ φ''₁)
    (hδ₁ : (pullbackFst φ'₁ φ''₁).comp δ = (algebraMap B' B'₁).comp (pullbackFst φ' φ''))
    (hδ₂ : (pullbackSnd φ'₁ φ''₁).comp δ = (algebraMap B'' B''₁).comp (pullbackSnd φ' φ'')) :
    @IsLocalization.Away (pullbackRing φ' φ'') _ g (pullbackRing φ'₁ φ''₁) _ δ.toAlgebra ∧
    (Function.Surjective φ' → Function.Surjective φ'₁) ∧
    (Function.Surjective φ'' → Function.Surjective φ''₁) ∧
    (IsNilpotent (RingHom.ker φ') → IsNilpotent (RingHom.ker φ'₁)) ∧
    (IsNilpotent (RingHom.ker φ'') → IsNilpotent (RingHom.ker φ''₁)) := by
  classical
  have hg : φ' g.1.1 = φ'' g.1.2 := g.2
  haveI : IsLocalization.Away (φ'' g.1.2) B₁ := by rw [← hg]; infer_instance
  refine ⟨?_, surjective_loc φ' g.1.1 φ'₁ hφ'₁, surjective_loc φ'' g.1.2 φ''₁ hφ''₁,
    isNilpotent_ker_loc φ' g.1.1 φ'₁ hφ'₁, isNilpotent_ker_loc φ'' g.1.2 φ''₁ hφ''₁⟩
  letI alg : Algebra (pullbackRing φ' φ'') (pullbackRing φ'₁ φ''₁) := δ.toAlgebra
  have halg : ∀ z, algebraMap (pullbackRing φ' φ'') (pullbackRing φ'₁ φ''₁) z = δ z := fun _ => rfl

  have hδ₁' : ∀ z, pullbackFst φ'₁ φ''₁ (δ z) = algebraMap B' B'₁ (pullbackFst φ' φ'' z) :=
    fun z => RingHom.congr_fun hδ₁ z
  have hδ₂' : ∀ z, pullbackSnd φ'₁ φ''₁ (δ z) = algebraMap B'' B''₁ (pullbackSnd φ' φ'' z) :=
    fun z => RingHom.congr_fun hδ₂ z

  have hext : ∀ w w' : pullbackRing φ'₁ φ''₁, pullbackFst φ'₁ φ''₁ w = pullbackFst φ'₁ φ''₁ w' →
      pullbackSnd φ'₁ φ''₁ w = pullbackSnd φ'₁ φ''₁ w' → w = w' :=
    fun w w' h1 h2 => Subtype.ext (Prod.ext h1 h2)

  obtain ⟨u', hu'⟩ := IsLocalization.Away.algebraMap_isUnit (S := B'₁) g.1.1
  obtain ⟨u'', hu''⟩ := IsLocalization.Away.algebraMap_isUnit (S := B''₁) g.1.2
  refine IsLocalization.Away.mk g ?_ ?_ ?_
  ·
    have hmem : φ'₁ ((u'⁻¹ : B'₁ˣ) : B'₁) = φ''₁ ((u''⁻¹ : B''₁ˣ) : B''₁) := by
      have h1 : φ'₁ ((u'⁻¹ : B'₁ˣ) : B'₁) * algebraMap B B₁ (φ' g.1.1) = 1 := by
        rw [← RingHom.comp_apply, ← hφ'₁, RingHom.comp_apply, ← hu', ← map_mul, Units.inv_mul, map_one]
      have h2 : algebraMap B B₁ (φ' g.1.1) * φ''₁ ((u''⁻¹ : B''₁ˣ) : B''₁) = 1 := by
        rw [hg, mul_comm, ← RingHom.comp_apply, ← hφ''₁, RingHom.comp_apply, ← hu'', ← map_mul,
          Units.inv_mul, map_one]
      exact left_inv_eq_right_inv h1 h2
    refine isUnit_iff_exists_inv.mpr ⟨⟨(((u'⁻¹ : B'₁ˣ) : B'₁), ((u''⁻¹ : B''₁ˣ) : B''₁)), hmem⟩, ?_⟩
    rw [halg]
    apply hext
    · rw [map_mul, map_one, hδ₁']
      show algebraMap B' B'₁ g.1.1 * ((u'⁻¹ : B'₁ˣ) : B'₁) = 1
      rw [← hu', Units.mul_inv]
    · rw [map_mul, map_one, hδ₂']
      show algebraMap B'' B''₁ g.1.2 * ((u''⁻¹ : B''₁ˣ) : B''₁) = 1
      rw [← hu'', Units.mul_inv]
  ·
    intro s
    obtain ⟨n₁, a', h'⟩ := IsLocalization.Away.surj g.1.1 (pullbackFst φ'₁ φ''₁ s)
    obtain ⟨n₂, a'', h''⟩ := IsLocalization.Away.surj g.1.2 (pullbackSnd φ'₁ φ''₁ s)

    have H' : pullbackFst φ'₁ φ''₁ s * algebraMap B' B'₁ g.1.1 ^ (n₁ + n₂) =
        algebraMap B' B'₁ (a' * g.1.1 ^ n₂) := by
      rw [pow_add, ← mul_assoc, h', map_mul, map_pow]
    have H'' : pullbackSnd φ'₁ φ''₁ s * algebraMap B'' B''₁ g.1.2 ^ (n₁ + n₂) =
        algebraMap B'' B''₁ (a'' * g.1.2 ^ n₁) := by
      rw [pow_add, mul_comm (algebraMap B'' B''₁ g.1.2 ^ n₁), ← mul_assoc, h'', map_mul, map_pow]

    have hs : φ'₁ (pullbackFst φ'₁ φ''₁ s) = φ''₁ (pullbackSnd φ'₁ φ''₁ s) := s.2
    have k1 : φ'₁ (algebraMap B' B'₁ g.1.1) = algebraMap B B₁ (φ' g.1.1) := RingHom.congr_fun hφ'₁ g.1.1
    have k2 : φ''₁ (algebraMap B'' B''₁ g.1.2) = algebraMap B B₁ (φ' g.1.1) := by
      rw [hg]; exact RingHom.congr_fun hφ''₁ g.1.2
    have L : algebraMap B B₁ (φ' (a' * g.1.1 ^ n₂)) =
        φ'₁ (pullbackFst φ'₁ φ''₁ s) * algebraMap B B₁ (φ' g.1.1) ^ (n₁ + n₂) := by
      rw [← k1, ← map_pow, ← map_mul, H']; exact (RingHom.congr_fun hφ'₁ _).symm
    have R : algebraMap B B₁ (φ'' (a'' * g.1.2 ^ n₁)) =
        φ''₁ (pullbackSnd φ'₁ φ''₁ s) * algebraMap B B₁ (φ' g.1.1) ^ (n₁ + n₂) := by
      rw [← k2, ← map_pow, ← map_mul, H'']; exact (RingHom.congr_fun hφ''₁ _).symm
    have heq : algebraMap B B₁ (φ' (a' * g.1.1 ^ n₂)) = algebraMap B B₁ (φ'' (a'' * g.1.2 ^ n₁)) := by
      rw [L, R, hs]
    obtain ⟨m, hm⟩ := IsLocalization.Away.exists_of_eq (S := B₁) (φ' g.1.1) heq
    have hmem : φ' (g.1.1 ^ m * (a' * g.1.1 ^ n₂)) = φ'' (g.1.2 ^ m * (a'' * g.1.2 ^ n₁)) := by
      rw [map_mul, map_mul φ'', map_pow, map_pow, ← hg]; exact hm
    refine ⟨n₁ + n₂ + m, ⟨(g.1.1 ^ m * (a' * g.1.1 ^ n₂), g.1.2 ^ m * (a'' * g.1.2 ^ n₁)), hmem⟩, ?_⟩
    rw [halg, halg]
    apply hext
    · rw [map_mul, map_pow, hδ₁', hδ₁']
      show pullbackFst φ'₁ φ''₁ s * algebraMap B' B'₁ g.1.1 ^ (n₁ + n₂ + m) =
        algebraMap B' B'₁ (g.1.1 ^ m * (a' * g.1.1 ^ n₂))
      rw [pow_add, ← mul_assoc, H']; simp only [map_mul, map_pow]; ring
    · rw [map_mul, map_pow, hδ₂', hδ₂']
      show pullbackSnd φ'₁ φ''₁ s * algebraMap B'' B''₁ g.1.2 ^ (n₁ + n₂ + m) =
        algebraMap B'' B''₁ (g.1.2 ^ m * (a'' * g.1.2 ^ n₁))
      rw [pow_add, ← mul_assoc, H'']; simp only [map_mul, map_pow]; ring
  ·
    intro a b hab
    rw [halg, halg] at hab
    have h1 : algebraMap B' B'₁ a.1.1 = algebraMap B' B'₁ b.1.1 := by
      have := congrArg (pullbackFst φ'₁ φ''₁) hab
      rwa [hδ₁', hδ₁'] at this
    have h2 : algebraMap B'' B''₁ a.1.2 = algebraMap B'' B''₁ b.1.2 := by
      have := congrArg (pullbackSnd φ'₁ φ''₁) hab
      rwa [hδ₂', hδ₂'] at this
    obtain ⟨n₁, hn₁⟩ := IsLocalization.Away.exists_of_eq (S := B'₁) g.1.1 h1
    obtain ⟨n₂, hn₂⟩ := IsLocalization.Away.exists_of_eq (S := B''₁) g.1.2 h2
    refine ⟨n₁ + n₂, Subtype.ext (Prod.ext ?_ ?_)⟩
    · show pullbackFst φ' φ'' (g ^ (n₁ + n₂) * a) = pullbackFst φ' φ'' (g ^ (n₁ + n₂) * b)
      simp only [map_mul]
      show g.1.1 ^ (n₁ + n₂) * a.1.1 = g.1.1 ^ (n₁ + n₂) * b.1.1
      rw [pow_add, mul_comm (g.1.1 ^ n₁), mul_assoc, hn₁, ← mul_assoc]
    · show pullbackSnd φ' φ'' (g ^ (n₁ + n₂) * a) = pullbackSnd φ' φ'' (g ^ (n₁ + n₂) * b)
      simp only [map_mul]
      show g.1.2 ^ (n₁ + n₂) * a.1.2 = g.1.2 ^ (n₁ + n₂) * b.1.2
      rw [pow_add, mul_assoc, hn₂, ← mul_assoc]

theorem solution
    {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
    (φ' : B' →+* B) (φ'' : B'' →+* B) (g : ModuliPackage.pullbackRing φ' φ'')
    (B₁ B'₁ B''₁ : Type) [CommRing B₁] [CommRing B'₁] [CommRing B''₁]
    [Algebra B B₁] [Algebra B' B'₁] [Algebra B'' B''₁]
    [IsLocalization.Away (φ' g.1.1) B₁] [IsLocalization.Away g.1.1 B'₁] [IsLocalization.Away g.1.2 B''₁]
    (φ'₁ : B'₁ →+* B₁) (φ''₁ : B''₁ →+* B₁)
    (hφ'₁ : φ'₁.comp (algebraMap B' B'₁) = (algebraMap B B₁).comp φ')
    (hφ''₁ : φ''₁.comp (algebraMap B'' B''₁) = (algebraMap B B₁).comp φ'')
    (δ : ModuliPackage.pullbackRing φ' φ'' →+* ModuliPackage.pullbackRing φ'₁ φ''₁)
    (hδ₁ : (ModuliPackage.pullbackFst φ'₁ φ''₁).comp δ =
      (algebraMap B' B'₁).comp (ModuliPackage.pullbackFst φ' φ''))
    (hδ₂ : (ModuliPackage.pullbackSnd φ'₁ φ''₁).comp δ =
      (algebraMap B'' B''₁).comp (ModuliPackage.pullbackSnd φ' φ'')) :
    @IsLocalization.Away (ModuliPackage.pullbackRing φ' φ'') _ g (ModuliPackage.pullbackRing φ'₁ φ''₁) _
      δ.toAlgebra ∧
    (Function.Surjective φ' → Function.Surjective φ'₁) ∧
    (Function.Surjective φ'' → Function.Surjective φ''₁) ∧
    (IsNilpotent (RingHom.ker φ') → IsNilpotent (RingHom.ker φ'₁)) ∧
    (IsNilpotent (RingHom.ker φ'') → IsNilpotent (RingHom.ker φ''₁)) :=
  locCart φ' φ'' g B₁ B'₁ B''₁ φ'₁ φ''₁ hφ'₁ hφ''₁ δ hδ₁ hδ₂
