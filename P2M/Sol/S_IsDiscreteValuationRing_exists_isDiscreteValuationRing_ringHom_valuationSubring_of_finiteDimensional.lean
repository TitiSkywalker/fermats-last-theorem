import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.Integral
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_exists_isDiscreteValuationRing_ringHom_valuationSubring_of_finiteDimensional

set_option autoImplicit false

open IsLocalRing

theorem solution
    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (F : Type) [Field F] [Algebra O F] [IsFractionRing O F]
    {L : Type} [Field L] (A : ValuationSubring L) (K' : Subfield L)
    [Algebra O K'] [Algebra F K'] [IsScalarTower O F K'] [FiniteDimensional F K'] [Algebra.IsSeparable F K']
    (ιA : O →+* A) [IsLocalHom ιA] (hιA : ∀ x : O, ((ιA x : A) : L) = ((algebraMap O K' x : K') : L)) :
    ∃ (O' : Type) (_ : CommRing O') (_ : IsDomain O') (_ : IsDiscreteValuationRing O')
      (σ : O →+* O') (ι' : O' →+* A) (j' : O' →+* K'),
      Function.Injective ι' ∧ IsLocalHom ι' ∧ ι'.comp σ = ιA ∧
      (∀ x : O', ((ι' x : A) : L) = ((j' x : K') : L)) ∧ j'.comp σ = algebraMap O K' ∧
      (∀ c : K', ∃ a b : O', j' b ≠ 0 ∧ c * j' b = j' a) := by
  classical

  haveI : IsDedekindDomain (integralClosure O K') := integralClosure.isDedekindDomain O F K'
  haveI : IsFractionRing (integralClosure O K') K' := integralClosure.isFractionRing_of_finite_extension F K'
  set D := integralClosure O K' with hD

  have hinjOK : Function.Injective (algebraMap O K') := by
    rw [IsScalarTower.algebraMap_eq O F K']
    exact (algebraMap F K').injective.comp (IsFractionRing.injective O F)
  have hinjO : Function.Injective ιA := by
    intro a b h
    have := congrArg (fun z : A => (z : L)) h
    simp only [hιA] at this
    exact hinjOK (Subtype.ext this)

  have hv : A.valuation.Integers A :=
    { hom_inj := Subtype.val_injective
      map_le_one := fun a => A.valuation_le_one a
      exists_of_le_one := fun r hr => ⟨⟨r, A.mem_of_valuation_le_one r hr⟩, rfl⟩ }

  have hcomp : (algebraMap A L).comp ιA = K'.subtype.comp (algebraMap O K') := by
    ext x; exact hιA x
  have hDA : ∀ d : D, ((d : K') : L) ∈ A := by
    intro d
    have hint : IsIntegral A (((d : K') : L)) := IsIntegral.map_of_comp_eq ιA K'.subtype hcomp d.2
    exact A.mem_of_valuation_le_one _ ((Valuation.mem_integer_iff _ _).mp (hv.mem_of_integral hint))

  let φ : D →+* A :=
    { toFun := fun d => ⟨((d : K') : L), hDA d⟩
      map_one' := by ext; simp
      map_mul' := by intros; ext; simp
      map_zero' := by ext; simp
      map_add' := by intros; ext; simp }
  have hφ : ∀ d : D, ((φ d : A) : L) = ((d : K') : L) := fun d => rfl
  have hφO : φ.comp (algebraMap O D) = ιA := by
    ext x
    show (((algebraMap O D x : D) : K') : L) = ((ιA x : A) : L)
    rw [hιA]; rfl
  let 𝔭 : Ideal D := (maximalIdeal A).comap φ
  haveI h𝔭p : 𝔭.IsPrime := Ideal.IsPrime.comap φ

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible O
  have hφOx : ∀ x : O, φ (algebraMap O D x) = ιA x := fun x => congrArg (fun f : O →+* A => f x) hφO
  have h𝔭0 : 𝔭 ≠ ⊥ := by
    intro h
    have hmem : algebraMap O D ϖ ∈ 𝔭 := by
      show φ (algebraMap O D ϖ) ∈ maximalIdeal A
      rw [hφOx]
      exact (map_mem_nonunits_iff ιA ϖ).mpr hϖ.not_isUnit
    rw [h, Ideal.mem_bot] at hmem
    apply hϖ.ne_zero
    apply hinjOK
    rw [map_zero]
    have := congrArg (fun d : D => (d : K')) hmem
    simpa using this

  haveI : IsDiscreteValuationRing (Localization.AtPrime 𝔭) :=
    IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain D h𝔭0 _

  have hunit : ∀ y : 𝔭.primeCompl, IsUnit (φ y) := by
    intro y
    by_contra hy
    exact y.2 ((mem_maximalIdeal _).mpr hy)
  let ι' : Localization.AtPrime 𝔭 →+* A := IsLocalization.lift (M := 𝔭.primeCompl) hunit
  have hunitK : ∀ y : 𝔭.primeCompl, IsUnit (algebraMap D K' y) := by
    intro y
    apply IsUnit.mk0
    intro h0
    apply y.2
    have : (y : D) = 0 := (FaithfulSMul.algebraMap_injective D K') (by rw [h0, map_zero])
    rw [this]
    exact Ideal.zero_mem _
  let j' : Localization.AtPrime 𝔭 →+* K' := IsLocalization.lift (M := 𝔭.primeCompl) hunitK
  let σ : O →+* Localization.AtPrime 𝔭 := (algebraMap D (Localization.AtPrime 𝔭)).comp (algebraMap O D)
  have hι'D : ∀ d : D, ι' (algebraMap D _ d) = φ d := fun d => IsLocalization.lift_eq hunit d
  have hj'D : ∀ d : D, j' (algebraMap D _ d) = (d : K') := fun d => IsLocalization.lift_eq hunitK d

  have hagree : (algebraMap A L).comp ι' = K'.subtype.comp j' := by
    apply IsLocalization.ringHom_ext (M := 𝔭.primeCompl)
    ext d
    simp only [RingHom.comp_apply, hι'D, hj'D]
    rfl
  refine ⟨Localization.AtPrime 𝔭, inferInstance, inferInstance, inferInstance, σ, ι', j', ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    have hφinj : Function.Injective φ := by
      intro a b h
      have : ((a : K') : L) = ((b : K') : L) := by rw [← hφ a, ← hφ b, h]
      exact Subtype.ext (Subtype.ext this)
    have halg : Function.Injective (algebraMap D (Localization.AtPrime 𝔭)) :=
      IsLocalization.injective (Localization.AtPrime 𝔭) 𝔭.primeCompl_le_nonZeroDivisors
    refine (IsLocalization.lift_injective_iff hunit).mpr fun x y => ?_
    constructor
    · intro h; rw [halg h]
    · intro h; rw [hφinj h]
  ·
    constructor
    intro x hx
    obtain ⟨⟨d, s⟩, hds⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl x
    dsimp only at hds
    rw [← hds] at hx ⊢
    rw [IsLocalization.AtPrime.isUnit_mk'_iff]
    intro hd

    have : IsUnit (φ d) := by
      have e : ι' (IsLocalization.mk' _ d s) * φ s = φ d := by
        rw [← hι'D s, ← map_mul, IsLocalization.mk'_spec, hι'D]
      rw [← e]
      exact hx.mul (hunit s)
    exact ((mem_maximalIdeal _).mp hd) this
  ·
    refine RingHom.ext fun x => ?_
    show ι' (algebraMap D _ (algebraMap O D x)) = ιA x
    rw [hι'D, hφOx]
  · intro x
    exact congrArg (fun f : Localization.AtPrime 𝔭 →+* L => f x) hagree
  · refine RingHom.ext fun x => ?_
    show j' (algebraMap D _ (algebraMap O D x)) = algebraMap O K' x
    rw [hj'D]
    rfl
  ·
    intro c
    obtain ⟨⟨d, e⟩, hde⟩ := IsLocalization.mk'_surjective (nonZeroDivisors D) c
    dsimp only at hde
    refine ⟨algebraMap D _ d, algebraMap D _ (e : D), ?_, ?_⟩
    · rw [hj'D]
      exact IsLocalization.to_map_ne_zero_of_mem_nonZeroDivisors K' le_rfl e.2
    · rw [hj'D, hj'D, ← hde]
      exact IsLocalization.mk'_spec K' d e

end S_IsDiscreteValuationRing_exists_isDiscreteValuationRing_ringHom_valuationSubring_of_finiteDimensional
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_exists_isDiscreteValuationRing_ringHom_valuationSubring_of_finiteDimensional.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsDiscreteValuationRing.exists_isDiscreteValuationRing_ringHom_valuationSubring_of_finiteDimensional
    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (F : Type) [Field F] [Algebra O F] [IsFractionRing O F]
    {L : Type} [Field L] (A : ValuationSubring L) (K' : Subfield L)
    [Algebra O K'] [Algebra F K'] [IsScalarTower O F K'] [FiniteDimensional F K'] [Algebra.IsSeparable F K']
    (ιA : O →+* A) [IsLocalHom ιA] (hιA : ∀ x : O, ((ιA x : A) : L) = ((algebraMap O K' x : K') : L)) :
    ∃ (O' : Type) (_ : CommRing O') (_ : IsDomain O') (_ : IsDiscreteValuationRing O')
      (σ : O →+* O') (ι' : O' →+* A) (j' : O' →+* K'),
      Function.Injective ι' ∧ IsLocalHom ι' ∧ ι'.comp σ = ιA ∧
      (∀ x : O', ((ι' x : A) : L) = ((j' x : K') : L)) ∧ j'.comp σ = algebraMap O K' ∧
      (∀ c : K', ∃ a b : O', j' b ≠ 0 ∧ c * j' b = j' a) := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_exists_isDiscreteValuationRing_ringHom_valuationSubring_of_finiteDimensional.solution

end
