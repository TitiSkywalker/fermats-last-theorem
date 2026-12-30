module
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Action.Option
public import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplex
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Action.Flag
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Galois.Action
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.Mod
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.GroupAction.DomAct.ActionHom
import Mathlib.GroupTheory.GroupAction.OfQuotient
import Mathlib.GroupTheory.GroupAction.SubMulAction.Combination
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Function.LpSpace.DomAct.Basic
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.NormTrace
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.FundamentalCone
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_NumberField_PlaceAbove
public import Definitions.Def_NumberField_PlaceDecompositionAction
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
namespace P2MW.S_NumberField_PlaceDecomp_card_over_fixedField_eq_card_orbitRel_quotient

set_option autoImplicit false
open IsDedekindDomain NumberField

namespace P2mS26C2b

open IsDedekindDomain NumberField
open scoped Pointwise

lemma eq_of_forall_le_exp_neg_iff {a b : WithZero (Multiplicative ℤ)} (ha : a ≠ 0) (hb : b ≠ 0) (ha1 : a ≤ 1) (hb1 : b ≤ 1)
    (h : ∀ n : ℕ, a ≤ WithZero.exp (-(n : ℤ)) ↔ b ≤ WithZero.exp (-(n : ℤ))) : a = b := by
  obtain ⟨α, rfl⟩ : ∃ α : ℤ, a = WithZero.exp α := ⟨_, (WithZero.exp_log ha).symm⟩
  obtain ⟨β, rfl⟩ : ∃ β : ℤ, b = WithZero.exp β := ⟨_, (WithZero.exp_log hb).symm⟩
  rw [← WithZero.exp_zero, WithZero.exp_le_exp] at ha1 hb1
  simp only [WithZero.exp_le_exp] at h
  have h1 := (h (-α).toNat).1 (by omega)
  have h2 := (h (-β).toNat).2 (by omega)
  congr 1
  omega

section comap
variable {R R' : Type*} [CommRing R] [IsDedekindDomain R] [CommRing R'] [IsDedekindDomain R']

theorem intValuation_comap (e : R ≃+* R') (v : HeightOneSpectrum R') (r : R) :
    (HeightOneSpectrum.comap e.toRingHom e.surjective v).intValuation r = v.intValuation (e r) := by
  rcases eq_or_ne r 0 with rfl | hr
  · simp
  apply eq_of_forall_le_exp_neg_iff (HeightOneSpectrum.intValuation_ne_zero _ _ hr)
    (HeightOneSpectrum.intValuation_ne_zero _ _ (by simpa using hr)) (HeightOneSpectrum.intValuation_le_one _ _)
    (HeightOneSpectrum.intValuation_le_one _ _)
  intro n
  rw [HeightOneSpectrum.intValuation_le_pow_iff_mem, HeightOneSpectrum.intValuation_le_pow_iff_mem,
    HeightOneSpectrum.comap_asIdeal]
  change r ∈ Ideal.comap e v.asIdeal ^ n ↔ e r ∈ v.asIdeal ^ n
  rw [← Ideal.map_symm, ← Ideal.map_pow, Ideal.map_symm, Ideal.mem_comap]

end comap

variable (E K : Type) [Field E] [Field K] [NumberField K] [Algebra E K]

noncomputable abbrev galInt (σ : K ≃ₐ[E] K) : 𝓞 K ≃+* 𝓞 K := RingOfIntegers.mapRingEquiv (σ : K ≃+* K)

omit [NumberField K] in
theorem coe_galInt (σ : K ≃ₐ[E] K) (x : 𝓞 K) : ((galInt E K σ x : 𝓞 K) : K) = σ (x : K) :=
  RingOfIntegers.mapRingEquiv_apply _ _

noncomputable def pullback (σ : K ≃ₐ[E] K) (w : HeightOneSpectrum (𝓞 K)) : HeightOneSpectrum (𝓞 K) :=
  HeightOneSpectrum.comap (galInt E K σ).toRingHom (galInt E K σ).surjective w

theorem valuation_apply_eq_valuation_pullback (σ : K ≃ₐ[E] K) (w : HeightOneSpectrum (𝓞 K)) (y : K) :
    w.valuation K (σ y) = (pullback E K σ w).valuation K y := by
  obtain ⟨⟨r, s⟩, rfl⟩ := IsLocalization.mk'_surjective (nonZeroDivisors (𝓞 K)) y
  have hs : (galInt E K σ s : 𝓞 K) ∈ nonZeroDivisors (𝓞 K) :=
    mem_nonZeroDivisors_of_ne_zero (by simp)
  have hσ : σ (IsLocalization.mk' K r s) = IsLocalization.mk' K (galInt E K σ r) ⟨galInt E K σ s, hs⟩ := by
    rw [IsFractionRing.mk'_eq_div, IsFractionRing.mk'_eq_div, map_div₀]
    change σ ((r : 𝓞 K) : K) / σ ((s : 𝓞 K) : K) = ((galInt E K σ r : 𝓞 K) : K) / ((galInt E K σ s : 𝓞 K) : K)
    rw [coe_galInt, coe_galInt]
  rw [hσ, HeightOneSpectrum.valuation_of_mk', HeightOneSpectrum.valuation_of_mk', pullback,
    intValuation_comap, intValuation_comap]

theorem inv_smul_valuationSubring (σ : K ≃ₐ[E] K) (w : HeightOneSpectrum (𝓞 K)) :
    σ⁻¹ • (w.valuation K).valuationSubring = ((pullback E K σ w).valuation K).valuationSubring := by
  ext x
  rw [ValuationSubring.mem_inv_pointwise_smul_iff, Valuation.mem_valuationSubring_iff, Valuation.mem_valuationSubring_iff,
    AlgEquiv.smul_def, valuation_apply_eq_valuation_pullback]

omit [NumberField K] in

theorem inv_smul_asIdeal (σ : K ≃ₐ[E] K) (w : HeightOneSpectrum (𝓞 K)) :
    σ⁻¹ • w.asIdeal = (pullback E K σ w).asIdeal := by
  ext r
  rw [Ideal.mem_inv_pointwise_smul_iff]
  rfl

theorem eq_of_valuationSubring_eq {w w' : HeightOneSpectrum (𝓞 K)}
    (h : (w.valuation K).valuationSubring = (w'.valuation K).valuationSubring) : w = w' := by
  have he := (Valuation.isEquiv_iff_valuationSubring _ _).2 h
  rw [Valuation.isEquiv_iff_val_lt_one] at he
  apply HeightOneSpectrum.ext
  ext r
  rw [← HeightOneSpectrum.valuation_lt_one_iff_mem (K := K), ← HeightOneSpectrum.valuation_lt_one_iff_mem (K := K)]
  exact he

theorem mem_decomp_iff (σ : K ≃ₐ[E] K) (w : HeightOneSpectrum (𝓞 K)) :
    σ ∈ NumberField.PlaceDecomp.decomp E K w ↔ σ ∈ MulAction.stabilizer (K ≃ₐ[E] K) w.asIdeal := by
  rw [← Subgroup.inv_mem_iff (NumberField.PlaceDecomp.decomp E K w), ← Subgroup.inv_mem_iff (MulAction.stabilizer _ w.asIdeal)]
  change σ⁻¹ • (w.valuation K).valuationSubring = (w.valuation K).valuationSubring ↔ σ⁻¹ • w.asIdeal = w.asIdeal
  rw [inv_smul_valuationSubring, inv_smul_asIdeal]
  constructor
  · intro h
    rw [eq_of_valuationSubring_eq K h]
  · intro h
    rw [HeightOneSpectrum.ext h]

theorem decomp_eq_stabilizer (w : HeightOneSpectrum (𝓞 K)) :
    NumberField.PlaceDecomp.decomp E K w = MulAction.stabilizer (K ≃ₐ[E] K) w.asIdeal :=
  Subgroup.ext fun σ => mem_decomp_iff E K σ w

end P2mS26C2b

namespace P2mS26C2b

open IsDedekindDomain NumberField
open scoped Pointwise

def sigmaOrbitEquiv {G : Type*} [Group G] (H : Subgroup G) {ι : Type*} (X : ι → Type*) [∀ i, MulAction G (X i)] :
    MulAction.orbitRel.Quotient H (Σ i, X i) ≃ Σ i, MulAction.orbitRel.Quotient H (X i) where
  toFun := Quotient.lift (fun x : Σ i, X i => (⟨x.1, (Quotient.mk'' x.2 : MulAction.orbitRel.Quotient H (X x.1))⟩ :
      Σ i, MulAction.orbitRel.Quotient H (X i))) (by
    rintro a ⟨i, x⟩ hab
    obtain ⟨h, rfl⟩ := MulAction.orbitRel_apply.1 hab
    change (⟨i, Quotient.mk'' (h • x)⟩ : Σ i, MulAction.orbitRel.Quotient H (X i)) = ⟨i, Quotient.mk'' x⟩
    exact congrArg (Sigma.mk i) (Quotient.sound' (MulAction.mem_orbit x h)))
  invFun p := Quotient.map' (Sigma.mk p.1) (fun a b hab => by
    obtain ⟨h, rfl⟩ := MulAction.orbitRel_apply.1 hab
    exact MulAction.orbitRel_apply.2 ⟨h, rfl⟩) p.2
  left_inv q := Quotient.inductionOn' q fun x => by rcases x with ⟨i, x⟩; rfl
  right_inv p := by
    rcases p with ⟨i, q⟩
    induction q using Quotient.inductionOn' with
    | h x => rfl

theorem nonempty_orbitQuot_equiv {G : Type*} [Group G] (H : Subgroup G) {α : Type*} [MulAction G α] (a : α) :
    Nonempty (MulAction.orbitRel.Quotient H (MulAction.orbit G a) ≃
      MulAction.orbitRel.Quotient H (G ⧸ MulAction.stabilizer G a)) := by
  let e : MulAction.orbit G a ≃ G ⧸ MulAction.stabilizer G a := MulAction.orbitEquivQuotientStabilizer G a
  have hsymm : ∀ (g : G) (q : G ⧸ MulAction.stabilizer G a), e.symm (g • q) = g • e.symm q := by
    intro g q
    induction q using QuotientGroup.induction_on with
    | H b =>
      apply Subtype.ext
      change ((MulAction.orbitEquivQuotientStabilizer G a).symm (g • (b : G ⧸ MulAction.stabilizer G a)) : α) =
        g • ((MulAction.orbitEquivQuotientStabilizer G a).symm (b : G ⧸ MulAction.stabilizer G a) : α)
      rw [MulAction.Quotient.smul_coe, smul_eq_mul, MulAction.orbitEquivQuotientStabilizer_symm_apply,
        MulAction.orbitEquivQuotientStabilizer_symm_apply, mul_smul]
  have hsmul : ∀ (g : G) (x : MulAction.orbit G a), e (g • x) = g • e x := by
    intro g x
    apply e.symm.injective
    rw [Equiv.symm_apply_apply, hsymm, Equiv.symm_apply_apply]
  refine ⟨Quotient.congr e fun x y => ?_⟩
  rw [MulAction.orbitRel_apply, MulAction.orbitRel_apply]
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨h, (hsmul h y).symm⟩
  · rintro ⟨h, hh⟩
    refine ⟨h, e.injective ?_⟩
    rw [← hh]
    exact hsmul h y

def sigmaFibreEquiv {α β : Type*} (f : α → β) (S : Finset β) : {a : α // f a ∈ S} ≃ Σ b : S, {a : α // f a = b} :=
  (Equiv.sigmaSubtypeFiberEquivSubtype f fun _ => Iff.rfl).symm

theorem algebraMap_ringOfIntegers_injective (A B : Type*) [Field A] [Field B] [Algebra A B] :
    Function.Injective (algebraMap (𝓞 A) (𝓞 B)) := fun x y hxy => by
  apply IsIntegralClosure.algebraMap_injective (𝓞 A) ℤ A
  apply (algebraMap A B).injective
  have := congrArg (algebraMap (𝓞 B) B) hxy
  rwa [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply,
    IsScalarTower.algebraMap_apply (𝓞 A) A B, IsScalarTower.algebraMap_apply (𝓞 A) A B] at this

variable (E K : Type) [Field E] [NumberField E] [Field K] [NumberField K] [Algebra E K]

theorem nonempty_fibre_equiv [IsGalois E K] (H : Subgroup (K ≃ₐ[E] K)) (v : HeightOneSpectrum (𝓞 E)) :
    Nonempty ({u : HeightOneSpectrum (𝓞 (IntermediateField.fixedField H)) // u.under (𝓞 E) = v} ≃
      MulAction.orbitRel.Quotient H
        (MulAction.orbit (K ≃ₐ[E] K) (NumberField.PlaceAbove.above E K v).asIdeal)) := by
  classical
  let G := K ≃ₐ[E] K
  let F := IntermediateField.fixedField H
  let w₀ := NumberField.PlaceAbove.above E K v
  haveI hGal : IsGaloisGroup H F K := IsGaloisGroup.subgroup G E K H
  haveI hGalInt : IsGaloisGroup H (𝓞 F) (𝓞 K) := IsGaloisGroup.of_isFractionRing H (𝓞 F) (𝓞 K) F K
  have hw₀ : Ideal.under (𝓞 E) w₀.asIdeal = v.asIdeal := NumberField.PlaceAbove.comap_above E K v
  haveI : w₀.asIdeal.IsPrime := w₀.isPrime
  haveI : w₀.asIdeal.LiesOver v.asIdeal := (Ideal.liesOver_iff _ _).2 hw₀.symm
  have horb := Algebra.IsInvariant.orbit_eq_primesOver (𝓞 E) (𝓞 K) G v.asIdeal w₀.asIdeal
  have hmem : ∀ P : MulAction.orbit G w₀.asIdeal,
      (P : Ideal (𝓞 K)).IsPrime ∧ v.asIdeal = Ideal.under (𝓞 E) (P : Ideal (𝓞 K)) := fun P => by
    have h := (Set.ext_iff.1 horb (P : Ideal (𝓞 K))).1 P.2
    exact ⟨h.1, (Ideal.liesOver_iff _ _).1 h.2⟩
  have hinjE := algebraMap_ringOfIntegers_injective E F
  have hinjF := algebraMap_ringOfIntegers_injective F K
  haveI : IsScalarTower (𝓞 E) (𝓞 F) (𝓞 K) := IsScalarTower.of_algebraMap_eq fun x => by
    apply IsFractionRing.injective (𝓞 K) K
    rw [← IsScalarTower.algebraMap_apply (𝓞 E) (𝓞 K) K, ← IsScalarTower.algebraMap_apply (𝓞 F) (𝓞 K) K,
      IsScalarTower.algebraMap_apply (𝓞 E) E K, IsScalarTower.algebraMap_apply (𝓞 F) F K,
      ← IsScalarTower.algebraMap_apply (𝓞 E) (𝓞 F) F, IsScalarTower.algebraMap_apply (𝓞 E) E F,
      ← IsScalarTower.algebraMap_apply E F K]
  have htower : ∀ P : Ideal (𝓞 K), (P.under (𝓞 F)).under (𝓞 E) = P.under (𝓞 E) := fun P => Ideal.under_under P

  have hfix : ∀ (h : H) (a : 𝓞 F), ((h : G) • (algebraMap (𝓞 F) (𝓞 K) a) : 𝓞 K) = algebraMap (𝓞 F) (𝓞 K) a := by
    intro h a
    apply RingOfIntegers.coe_injective
    have key : ((algebraMap (𝓞 F) (𝓞 K) a : 𝓞 K) : K) = ((algebraMap (𝓞 F) F a : F) : K) := by
      rw [show ((algebraMap (𝓞 F) (𝓞 K) a : 𝓞 K) : K) = algebraMap (𝓞 K) K (algebraMap (𝓞 F) (𝓞 K) a) from rfl,
        ← IsScalarTower.algebraMap_apply, IsScalarTower.algebraMap_apply (𝓞 F) F K]
      rfl
    change (h : G) ((algebraMap (𝓞 F) (𝓞 K) a : 𝓞 K) : K) = ((algebraMap (𝓞 F) (𝓞 K) a : 𝓞 K) : K)
    rw [key]
    exact (IntermediateField.mem_fixedField_iff H _).1 (algebraMap (𝓞 F) F a).2 (h : G) h.2

  let φ : MulAction.orbit G w₀.asIdeal → {u : HeightOneSpectrum (𝓞 F) // u.under (𝓞 E) = v} := fun P =>
    ⟨⟨(P : Ideal (𝓞 K)).under (𝓞 F), (hmem P).1.comap (algebraMap (𝓞 F) (𝓞 K)), fun h0 => v.ne_bot (by
        rw [(hmem P).2, ← htower, h0]
        exact Ideal.comap_bot_of_injective _ hinjE)⟩,
      HeightOneSpectrum.ext (by
        change ((P : Ideal (𝓞 K)).under (𝓞 F)).under (𝓞 E) = v.asIdeal
        rw [htower, (hmem P).2])⟩
  have hφval : ∀ P, ((φ P).1).asIdeal = (P : Ideal (𝓞 K)).under (𝓞 F) := fun P => rfl
  have hφ : ∀ (h : H) (P : MulAction.orbit G w₀.asIdeal), φ (h • P) = φ P := by
    intro h P
    apply Subtype.ext
    apply HeightOneSpectrum.ext
    rw [hφval, hφval]
    change (((h : G) • (P : Ideal (𝓞 K))) : Ideal (𝓞 K)).under (𝓞 F) = (P : Ideal (𝓞 K)).under (𝓞 F)
    ext a
    rw [Ideal.mem_comap, Ideal.mem_comap, Ideal.mem_pointwise_smul_iff_inv_smul_mem,
      show (h : G)⁻¹ = ((h⁻¹ : H) : G) from rfl, hfix]
  refine ⟨(Equiv.ofBijective (Quotient.lift φ fun P Q hPQ => ?_) ⟨?_, ?_⟩).symm⟩
  · obtain ⟨h, rfl⟩ := MulAction.orbitRel_apply.1 hPQ
    exact hφ h Q
  · rintro ⟨P⟩ ⟨Q⟩ hPQ
    change φ P = φ Q at hPQ
    apply Quotient.sound

    have hq : (P : Ideal (𝓞 K)).under (𝓞 F) = (Q : Ideal (𝓞 K)).under (𝓞 F) := by
      rw [← hφval, ← hφval, hPQ]
    haveI : (Q : Ideal (𝓞 K)).IsPrime := (hmem Q).1
    haveI : (Q : Ideal (𝓞 K)).LiesOver ((Q : Ideal (𝓞 K)).under (𝓞 F)) := ⟨rfl⟩
    have horbH := Algebra.IsInvariant.orbit_eq_primesOver (𝓞 F) (𝓞 K) H ((Q : Ideal (𝓞 K)).under (𝓞 F)) (Q : Ideal (𝓞 K))
    have hP : (P : Ideal (𝓞 K)) ∈ ((Q : Ideal (𝓞 K)).under (𝓞 F)).primesOver (𝓞 K) := ⟨(hmem P).1, ⟨hq.symm⟩⟩
    obtain ⟨h, hh⟩ := MulAction.mem_orbit_iff.1 ((Set.ext_iff.1 horbH (P : Ideal (𝓞 K))).2 hP)
    refine MulAction.orbitRel_apply.2 (MulAction.mem_orbit_iff.2 ⟨h, Subtype.ext ?_⟩)
    change (h : G) • (Q : Ideal (𝓞 K)) = (P : Ideal (𝓞 K))
    rw [← hh]
    ext x
    rw [Ideal.mem_pointwise_smul_iff_inv_smul_mem, Ideal.mem_pointwise_smul_iff_inv_smul_mem]
    rfl
  · rintro ⟨u, hu⟩
    haveI := u.isMaximal
    obtain ⟨P, hPmax, hPu⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral (S := 𝓞 K) u.asIdeal
      (by rw [(RingHom.injective_iff_ker_eq_bot _).1 hinjF]; exact bot_le)
    have hPorb : P ∈ MulAction.orbit G w₀.asIdeal := by
      rw [horb]
      refine ⟨hPmax.isPrime, (Ideal.liesOver_iff _ _).2 ?_⟩
      rw [← htower, show P.under (𝓞 F) = u.asIdeal from hPu, ← congrArg HeightOneSpectrum.asIdeal hu]
      rfl
    refine ⟨Quotient.mk'' ⟨P, hPorb⟩, ?_⟩
    change φ ⟨P, hPorb⟩ = ⟨u, hu⟩
    apply Subtype.ext
    apply HeightOneSpectrum.ext
    rw [hφval]
    exact hPu

end P2mS26C2b

open scoped Pointwise in
theorem solution (E K : Type) [Field E] [NumberField E] [Field K]
    [NumberField K] [Algebra E K] [IsGalois E K] (S : Finset (HeightOneSpectrum (𝓞 E))) (H : Subgroup (K ≃ₐ[E] K)) :
    Nat.card {u : HeightOneSpectrum (𝓞 (IntermediateField.fixedField H)) // u.under (𝓞 E) ∈ S} =
      Nat.card (MulAction.orbitRel.Quotient H
        (Σ v : S, (K ≃ₐ[E] K) ⧸ NumberField.PlaceDecomp.decomp E K (NumberField.PlaceAbove.above E K v))) := by
  classical
  refine Nat.card_congr (((P2mS26C2b.sigmaFibreEquiv
    (fun u : HeightOneSpectrum (𝓞 (IntermediateField.fixedField H)) => u.under (𝓞 E)) S).trans
    (Equiv.sigmaCongrRight fun v : S => ?_)).trans
    (P2mS26C2b.sigmaOrbitEquiv H fun v : S =>
      (K ≃ₐ[E] K) ⧸ NumberField.PlaceDecomp.decomp E K (NumberField.PlaceAbove.above E K v)).symm)
  rw [P2mS26C2b.decomp_eq_stabilizer E K]
  exact (P2mS26C2b.nonempty_fibre_equiv E K H v).some.trans
    (P2mS26C2b.nonempty_orbitQuot_equiv H (NumberField.PlaceAbove.above E K (v : HeightOneSpectrum (𝓞 E))).asIdeal).some
