import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Std.Sync.Broadcast
import Std.Sync.Channel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.Integral
import Std.Async.IO
import Std.Data
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_DivisorClassGroup

import Mathlib.RingTheory.Valuation.LocalSubring
import P2M.Util
namespace P2MW.S_AlgebraicCurve_Place_exists_of_valuationSubring_of_isSeparable

set_option autoImplicit false

p2m_open "AlgebraicCurve P2MW.S_AlgebraicCurve_Place_exists_of_valuationSubring_of_isSeparable.AlgebraicCurve IsDedekindDomain"
open scoped IntermediateField.algebraAdjoinAdjoin

section Crux

variable {K F : Type*} [Field K] [Field F] [Algebra K F]
variable (x : F) [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F]
variable (A : ValuationSubring F) (hAK : ∀ a : K, algebraMap K F a ∈ A) (hA : A ≠ ⊤)
variable (hx : Transcendental K x) (hxA : x ∈ A)

local notation3 "Kx" => Algebra.adjoin K ({x} : Set F)
local notation3 "Kxfield" => IntermediateField.adjoin K ({x} : Set F)

omit [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F] in
include hx in
private theorem isDedekindDomain_Kx : IsDedekindDomain (Kx) := by
  have hinj : Function.Injective (Polynomial.aeval x : Polynomial K →ₐ[K] F) :=
    transcendental_iff_injective.mp hx
  have hrange : (Polynomial.aeval x : Polynomial K →ₐ[K] F).range = Kx :=
    (Algebra.adjoin_singleton_eq_range_aeval K x).symm
  let e : Polynomial K ≃ₐ[K] Kx :=
    (AlgEquiv.ofInjective _ hinj).trans (Subalgebra.equivOfEq _ _ hrange)
  haveI : IsPrincipalIdealRing (Kx) :=
    IsPrincipalIdealRing.of_surjective (e : Polynomial K →+* Kx) e.surjective
  infer_instance

include hx in
private theorem isDedekindDomain_integralClosure [Algebra.IsSeparable (Kxfield) F] :
    IsDedekindDomain (integralClosure (Kx) F) := by
  haveI := isDedekindDomain_Kx x hx
  exact integralClosure.isDedekindDomain (Kx) (Kxfield) F

private theorem isFractionRing_integralClosure :
    IsFractionRing (integralClosure (Kx) F) F :=
  integralClosure.isFractionRing_of_finite_extension (A := Kx) (Kxfield) F

omit [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F] in
include hxA hAK in
private theorem Kx_le_A : (Kx).toSubring ≤ A.toSubring := by
  intro y hy
  induction hy using Algebra.adjoin_induction with
  | mem z hz => obtain rfl : z = x := hz; exact hxA
  | algebraMap a => exact hAK a
  | add a b _ _ ha hb => exact add_mem ha hb
  | mul a b _ _ ha hb => exact mul_mem ha hb

private scoped instance : IsFractionRing (A : ValuationSubring F).toSubring F := by
  rw [← A.integer_valuation]; infer_instance

private scoped instance : IsFractionRing (A : ValuationSubring F) F :=
  inferInstanceAs (IsFractionRing A.toSubring F)

omit [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F] in
include hxA hAK in
private theorem integralClosure_Kx_le_A :
    (integralClosure (Kx) F).toSubring ≤ A.toSubring := by
  intro y hy
  have hyI : IsIntegral (Kx) y := hy
  letI : Algebra (Kx) A :=
    (Subring.inclusion (Kx_le_A x A hAK hxA)).toAlgebra
  haveI : IsScalarTower (Kx) A F :=
    IsScalarTower.of_algebraMap_eq fun _ => rfl
  have hyA : IsIntegral A y := hyI.tower_top
  obtain ⟨z, hz⟩ := (isIntegrallyClosed_iff F).mp inferInstance hyA
  exact hz ▸ z.2

omit [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F] in
include hxA hAK in
private theorem inv_mem_of_notMem_maximalIdeal {b : integralClosure (Kx) F}
    (hb : Subring.inclusion (integralClosure_Kx_le_A x A hAK hxA) b
        ∉ IsLocalRing.maximalIdeal A) :
    ((b : F))⁻¹ ∈ A := by
  have hbA : (b : F) ∈ A := integralClosure_Kx_le_A x A hAK hxA b.2
  have hbU : IsUnit (⟨(b : F), hbA⟩ : A) := IsLocalRing.notMem_maximalIdeal.mp hb
  obtain ⟨u, hu⟩ := hbU
  have hcoe : (((u⁻¹ : Aˣ) : A) : F) * (b : F) = 1 := by
    have h1 : ((u⁻¹ : Aˣ) : A) * ⟨(b : F), hbA⟩ = 1 := by rw [← hu]; exact u.inv_mul
    have := congrArg (Subtype.val : A → F) h1; simpa using this
  exact (eq_inv_of_mul_eq_one_left hcoe) ▸ ((u⁻¹ : Aˣ) : A).2

include hxA hAK hA in
private theorem idealOfA_ne_bot :
    (IsLocalRing.maximalIdeal A).comap
        (Subring.inclusion (integralClosure_Kx_le_A x A hAK hxA)) ≠ ⊥ := by
  haveI : IsFractionRing (integralClosure (Kx) F) F := isFractionRing_integralClosure x
  intro hP
  apply hA
  rw [eq_top_iff]
  intro y _
  obtain ⟨a, b, hb, hab⟩ := IsFractionRing.div_surjective (A := integralClosure (Kx) F) y
  have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
  have haA : (a : F) ∈ A := integralClosure_Kx_le_A x A hAK hxA a.2
  have hbm : Subring.inclusion (integralClosure_Kx_le_A x A hAK hxA) b
      ∉ IsLocalRing.maximalIdeal A := by
    intro hbm
    have hmem : b ∈ (IsLocalRing.maximalIdeal A).comap
        (Subring.inclusion (integralClosure_Kx_le_A x A hAK hxA)) := hbm
    rw [hP, Ideal.mem_bot] at hmem
    exact hb0 hmem
  rw [← hab, div_eq_mul_inv]
  exact mul_mem haA (inv_mem_of_notMem_maximalIdeal x A hAK hxA hbm)

omit [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F] in
include hxA hAK in
private theorem place_of_idealOfA_le (P : HeightOneSpectrum (integralClosure (Kx) F))
    [IsDedekindDomain (integralClosure (Kx) F)] [IsFractionRing (integralClosure (Kx) F) F]
    (hP : P.asIdeal = (IsLocalRing.maximalIdeal A).comap
        (Subring.inclusion (integralClosure_Kx_le_A x A hAK hxA))) :
    (Place.ofHeightOneSpectrum (K := K) (F := F) P).toValuationSubring ≤ A := by
  rw [Place.ofHeightOneSpectrum_toValuationSubring,
    ← HeightOneSpectrum.valuationSubringAtPrime_eq_valuationSubring]
  rintro y ⟨a, s, hs, rfl⟩
  have haA : (a : F) ∈ A := integralClosure_Kx_le_A x A hAK hxA a.2
  have hsm : Subring.inclusion (integralClosure_Kx_le_A x A hAK hxA) s
      ∉ IsLocalRing.maximalIdeal A := by
    intro h
    exact hs (hP ▸ h : s ∈ P.asIdeal)
  exact mul_mem haA (inv_mem_of_notMem_maximalIdeal x A hAK hxA hsm)

include hx hxA hAK hA in
private theorem exists_place_of_mem [Algebra.IsSeparable (Kxfield) F] :
    ∃ v : Place K F, v.toValuationSubring = A := by
  haveI := isDedekindDomain_integralClosure x hx
  haveI : IsFractionRing (integralClosure (Kx) F) F := isFractionRing_integralClosure x
  let P : HeightOneSpectrum (integralClosure (Kx) F) :=
    ⟨(IsLocalRing.maximalIdeal A).comap
        (Subring.inclusion (integralClosure_Kx_le_A x A hAK hxA)),
      inferInstance, idealOfA_ne_bot x A hAK hA hxA⟩
  let V : Place K F := Place.ofHeightOneSpectrum P
  have hVA : V.toValuationSubring ≤ A := place_of_idealOfA_le x A hAK hxA P rfl
  exact ⟨V, ValuationSubring.eq_of_le_of_ne_top _ hVA hA⟩

end Crux

section Roots

namespace AlgebraicCurve p2m_export "AlgebraicCurve" "Place Place.ofHeightOneSpectrum Place.ofHeightOneSpectrum_toValuationSubring" namespace Place p2m_export "AlgebraicCurve.Place" "ofHeightOneSpectrum ofHeightOneSpectrum_toValuationSubring toValuationSubring" end AlgebraicCurve.Place
p2m_open_scoped "AlgebraicCurve AlgebraicCurve.Place" in

private theorem AlgebraicCurve.Place.exists_of_valuationSubring' {K F : Type*} [Field K] [Field F] [Algebra K F] (x : F) [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F] [Algebra.IsSeparable (IntermediateField.adjoin K ({x} : Set F)) F] (A : ValuationSubring F) (hAK : ∀ a : K, algebraMap K F a ∈ A) (hA : A ≠ ⊤) : ∃ v : AlgebraicCurve.Place K F, v.toValuationSubring = A := by
  by_cases hx : Transcendental K x
  · rcases A.mem_or_inv_mem x with hxA | hxiA
    · exact exists_place_of_mem x A hAK hA hx hxA
    · have hx0 : x ≠ 0 := by
        rintro rfl; exact hx (isAlgebraic_zero (R := K))
      have hxinv : Transcendental K x⁻¹ := by
        rw [Transcendental, IsAlgebraic.inv_iff]; exact hx
      have hadj : IntermediateField.adjoin K ({x⁻¹} : Set F) =
          IntermediateField.adjoin K ({x} : Set F) := by
        refine le_antisymm (IntermediateField.adjoin_le_iff.mpr ?_)
          (IntermediateField.adjoin_le_iff.mpr ?_)
        · intro z hz; rw [show z = x⁻¹ from hz]
          exact inv_mem (IntermediateField.mem_adjoin_simple_self K x)
        · intro z hz; rw [show z = x from hz]
          have h : x⁻¹⁻¹ ∈ IntermediateField.adjoin K ({x⁻¹} : Set F) :=
            inv_mem (IntermediateField.mem_adjoin_simple_self K x⁻¹)
          rwa [inv_inv] at h
      haveI : FiniteDimensional (IntermediateField.adjoin K ({x⁻¹} : Set F)) F := by
        rw [hadj]; infer_instance
      haveI : Algebra.IsSeparable (IntermediateField.adjoin K ({x⁻¹} : Set F)) F := by
        rw [hadj]; infer_instance
      exact exists_place_of_mem x⁻¹ A hAK hA hxinv hxiA
  · rw [Transcendental, not_not] at hx
    refine absurd ?_ hA
    rw [eq_top_iff]
    intro y _
    haveI : FiniteDimensional K (IntermediateField.adjoin K ({x} : Set F)) :=
      IntermediateField.adjoin.finiteDimensional hx.isIntegral
    haveI : FiniteDimensional K F :=
      FiniteDimensional.trans K (IntermediateField.adjoin K ({x} : Set F)) F
    haveI : Algebra.IsAlgebraic K F := Algebra.IsAlgebraic.of_finite K F
    have hyI : IsIntegral K y := (Algebra.IsAlgebraic.isAlgebraic y).isIntegral
    letI : Algebra K A :=
      ((algebraMap K F).codRestrict A.toSubring hAK).toAlgebra
    haveI : IsScalarTower K A F := IsScalarTower.of_algebraMap_eq fun _ => rfl
    have hyA : IsIntegral A y := hyI.tower_top
    obtain ⟨z, hz⟩ := (isIntegrallyClosed_iff F).mp inferInstance hyA
    exact hz ▸ z.2

end Roots

theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F] (x : F)
    [FiniteDimensional (IntermediateField.adjoin K ({x} : Set F)) F]
    [Algebra.IsSeparable (IntermediateField.adjoin K ({x} : Set F)) F]
    (A : ValuationSubring F) (hAK : ∀ a : K, algebraMap K F a ∈ A) (hA : A ≠ ⊤) :
    ∃ v : AlgebraicCurve.Place K F, v.toValuationSubring = A :=
  AlgebraicCurve.Place.exists_of_valuationSubring' x A hAK hA
