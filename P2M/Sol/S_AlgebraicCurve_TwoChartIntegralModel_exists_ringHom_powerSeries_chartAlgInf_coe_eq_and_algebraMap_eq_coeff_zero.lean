import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.ModelCategory.Instances
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Basic
import Mathlib.CategoryTheory.Abelian.Subobject
import Mathlib.CategoryTheory.Adjunction.AdjointFunctorTheorems
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Presentable.CardinalFilteredPresentation
import Mathlib.CategoryTheory.Triangulated.TriangleShift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Interval.Set.InitialSeg
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import P2M.Util
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_exists_ringHom_powerSeries_chartAlgInf_coe_eq_and_algebraMap_eq_coeff_zero

set_option linter.unusedSectionVars false
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

universe u

noncomputable section

open scoped Classical
open Polynomial AlgebraicCurve WithZero

namespace TateChartAtInfty

section QAdic

variable (L : Type u) [Field L]

def 𝒪 : Subring (LaurentSeries L) := (Valued.v : Valuation (LaurentSeries L) ℤᵐ⁰).integer

variable {L}

theorem mem_𝒪_iff (f : LaurentSeries L) : f ∈ 𝒪 L ↔ ∀ n : ℤ, n < 0 → f.coeff n = 0 := by
  rw [𝒪, Valuation.mem_integer_iff]
  have h := LaurentSeries.valuation_le_iff_coeff_lt_eq_zero (K := L) (D := 0) (f := f)
  simpa using h

theorem exists_powerSeries_of_mem_𝒪 {f : LaurentSeries L} (hf : f ∈ 𝒪 L) :
    ∃ F : PowerSeries L, (F : LaurentSeries L) = f :=
  (LaurentSeries.val_le_one_iff_eq_coe (K := L) f).mp hf

theorem coeff_coe_powerSeries_nat (F : PowerSeries L) (n : ℕ) :
    (F : LaurentSeries L).coeff (n : ℤ) = PowerSeries.coeff n F :=
  LaurentSeries.coeff_coe_powerSeries F n

theorem coeff_zero_coe_powerSeries (F : PowerSeries L) :
    (F : LaurentSeries L).coeff 0 = PowerSeries.constantCoeff F := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,
    show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, LaurentSeries.coeff_coe_powerSeries]

theorem C_mem_𝒪 (c : L) : (HahnSeries.C c : LaurentSeries L) ∈ 𝒪 L := by
  rw [mem_𝒪_iff]
  intro n hn
  rw [HahnSeries.C_apply, HahnSeries.coeff_single_of_ne hn.ne]

variable (L) in

def ρ : ↥(𝒪 L) →+* L where
  toFun f := (f : LaurentSeries L).coeff 0
  map_one' := by simp
  map_mul' f g := by
    obtain ⟨F, hF⟩ := exists_powerSeries_of_mem_𝒪 f.2
    obtain ⟨G, hG⟩ := exists_powerSeries_of_mem_𝒪 g.2
    change ((f : LaurentSeries L) * (g : LaurentSeries L)).coeff 0
      = (f : LaurentSeries L).coeff 0 * (g : LaurentSeries L).coeff 0
    rw [← hF, ← hG, ← map_mul]
    change ((F * G : PowerSeries L) : LaurentSeries L).coeff 0
      = (F : LaurentSeries L).coeff 0 * (G : LaurentSeries L).coeff 0
    rw [coeff_zero_coe_powerSeries, coeff_zero_coe_powerSeries, coeff_zero_coe_powerSeries, map_mul]
  map_zero' := by simp
  map_add' f g := by simp

@[scoped simp] theorem ρ_apply (f : ↥(𝒪 L)) : ρ L f = (f : LaurentSeries L).coeff 0 := rfl

end QAdic

section Bivariate

variable {L : Type u} [Field L]
variable {A : Type u} [CommRing A] [Algebra A L]
variable {K₀ : IntermediateField L (LaurentSeries L)} [Algebra A ↥K₀] [IsScalarTower A L ↥K₀]

set_option quotPrecheck false in
local notation "K" => (↥K₀)

theorem coe_algebraMap_A (c : A) :
    ((algebraMap A K c : K) : LaurentSeries L) = HahnSeries.C (algebraMap A L c) := by
  rw [IsScalarTower.algebraMap_apply A L K,
    show ((algebraMap L K (algebraMap A L c) : K) : LaurentSeries L) =
      algebraMap L (LaurentSeries L) (algebraMap A L c) from rfl,
    ModularCurve.algebraMap_laurentSeries_eq_single, HahnSeries.C_apply]

theorem exists_bivariate_of_isIntegral_adjoin {s b : K}
    (h : IsIntegral ↥(Algebra.adjoin A ({s} : Set K)) b) :
    ∃ P : Polynomial (Polynomial A), P.Monic ∧ P.eval₂ (aeval (R := A) s).toRingHom b = 0 := by
  obtain ⟨Q, hQm, hQ⟩ := h
  set Q' : Polynomial K := Q.map (algebraMap ↥(Algebra.adjoin A ({s} : Set K)) K) with hQ'
  have hQ'm : Q'.Monic := hQm.map _
  have hlifts : Q' ∈ Polynomial.lifts (aeval (R := A) s).toRingHom := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    intro n
    rw [hQ', Polynomial.coeff_map]
    have hmem : ((Q.coeff n : ↥(Algebra.adjoin A ({s} : Set K))) : K) ∈ (aeval (R := A) s).range := by
      rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact (Q.coeff n).2
    obtain ⟨q, hq⟩ := hmem
    exact ⟨q, hq⟩
  obtain ⟨P, hPmap, -, hPm⟩ := Polynomial.lifts_and_natDegree_eq_and_monic hlifts hQ'm
  refine ⟨P, hPm, ?_⟩
  rw [Polynomial.eval₂_eq_eval_map, hPmap, hQ', Polynomial.eval_map, hQ]

variable (L) in

def constO : A →+* ↥(𝒪 L) :=
  ((HahnSeries.C : L →+* LaurentSeries L).comp (algebraMap A L)).codRestrict (𝒪 L)
    (fun _ => C_mem_𝒪 _)

@[scoped simp] theorem coe_constO (c : A) :
    ((constO L c : ↥(𝒪 L)) : LaurentSeries L) = HahnSeries.C (algebraMap A L c) := rfl

theorem coe_mem_𝒪_and_isIntegral_coeff_zero {s b : K} (hs : ((s : K) : LaurentSeries L) ∈ 𝒪 L)
    (hs0 : ((s : K) : LaurentSeries L).coeff 0 = 0)
    (hb : IsIntegral ↥(Algebra.adjoin A ({s} : Set K)) b) :
    ((b : K) : LaurentSeries L) ∈ 𝒪 L ∧ IsIntegral A (((b : K) : LaurentSeries L).coeff 0) := by
  obtain ⟨P, hPm, hP⟩ := exists_bivariate_of_isIntegral_adjoin hb

  set κ : Polynomial A →+* ↥(𝒪 L) := eval₂RingHom (constO L) ⟨_, hs⟩ with hκ
  set ιF : K →+* LaurentSeries L := algebraMap K (LaurentSeries L) with hιF
  have hιF_apply : ∀ x : K, ιF x = (x : LaurentSeries L) := fun x =>
    IntermediateField.algebraMap_apply K₀ x
  have hcompat : ((𝒪 L).subtype).comp κ = ιF.comp (aeval (R := A) s).toRingHom := by
    refine Polynomial.ringHom_ext (fun c => ?_) ?_
    · rw [RingHom.comp_apply, RingHom.comp_apply, hκ, coe_eval₂RingHom, eval₂_C, Subring.subtype_apply,
        coe_constO, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, aeval_C, hιF_apply,
        coe_algebraMap_A]
    · rw [RingHom.comp_apply, RingHom.comp_apply, hκ, coe_eval₂RingHom, eval₂_X, Subring.subtype_apply,
        AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, aeval_X, hιF_apply]

  have hroot : eval₂ (algebraMap ↥(𝒪 L) (LaurentSeries L)) ((b : K) : LaurentSeries L) (P.map κ) = 0 := by
    rw [eval₂_map, show algebraMap ↥(𝒪 L) (LaurentSeries L) = (𝒪 L).subtype from rfl, hcompat,
      ← hιF_apply b, ← Polynomial.hom_eval₂, hP, map_zero]
  have hbO : ((b : K) : LaurentSeries L) ∈ 𝒪 L :=
    (Valuation.integer.integers (Valued.v : Valuation (LaurentSeries L) ℤᵐ⁰)).mem_of_integral
      ⟨P.map κ, hPm.map κ, hroot⟩
  refine ⟨hbO, ?_⟩

  set b' : ↥(𝒪 L) := ⟨_, hbO⟩ with hb'
  have hroot' : P.eval₂ κ b' = 0 := by
    apply Subtype.ext
    change (𝒪 L).subtype (P.eval₂ κ b') = 0
    rw [Polynomial.hom_eval₂, hcompat, show (𝒪 L).subtype b' = ιF b from (hιF_apply b).symm,
      ← Polynomial.hom_eval₂, hP, map_zero]
  have hcompat' : (algebraMap A L).comp (evalRingHom 0) = (ρ L).comp κ := by
    refine Polynomial.ringHom_ext (fun c => ?_) ?_
    · rw [RingHom.comp_apply, RingHom.comp_apply, coe_evalRingHom, eval_C, hκ, coe_eval₂RingHom, eval₂_C,
        ρ_apply, coe_constO, HahnSeries.C_apply, HahnSeries.coeff_single_same]
    · rw [RingHom.comp_apply, RingHom.comp_apply, coe_evalRingHom, eval_X, hκ, coe_eval₂RingHom, eval₂_X,
        ρ_apply, map_zero]
      exact hs0.symm
  refine ⟨P.map (evalRingHom 0), hPm.map _, ?_⟩
  rw [eval₂_map, hcompat', show ((b : K) : LaurentSeries L).coeff 0 = ρ L b' from rfl,
    ← Polynomial.hom_eval₂, hroot', map_zero]

end Bivariate

section Charts

variable (L : Type u) [Field L]
variable (A : Type u) [CommRing A] [IsDomain A] [IsIntegrallyClosed A] [Algebra A L] [IsFractionRing A L]
variable (K₀ : IntermediateField L (LaurentSeries L)) [Algebra A ↥K₀] [IsScalarTower A L ↥K₀]
variable (j : ↥K₀) [Fact (j ≠ 0)]

set_option quotPrecheck false in
local notation "K" => (↥K₀)
set_option quotPrecheck false in
local notation "B" => TwoChartIntegralModel.chartAlgInf A K j

theorem cuspInf (hj : ∀ n : ℤ, n ≤ 0 → ((j : LaurentSeries L)⁻¹).coeff n = 0) (b : ↥B) :
    ((b : K) : LaurentSeries L) ∈ 𝒪 L ∧
      ((b : K) : LaurentSeries L).coeff 0 ∈ Set.range (algebraMap A L) := by
  have hcoe : (((j⁻¹ : K) : K) : LaurentSeries L) = ((j : K) : LaurentSeries L)⁻¹ := by
    simp
  obtain ⟨h1, h2⟩ := coe_mem_𝒪_and_isIntegral_coeff_zero (A := A) (K₀ := K₀) (s := (j⁻¹ : K))
    (by rw [hcoe, mem_𝒪_iff]; exact fun n hn => hj n hn.le) (by rw [hcoe]; exact hj 0 le_rfl)
    ((TwoChartIntegralModel.mem_chartAlg_iff A K).mp b.2)
  refine ⟨h1, ?_⟩
  exact IsIntegrallyClosed.isIntegral_iff.mp h2

def chartFun (hj : ∀ n : ℤ, n ≤ 0 → ((j : LaurentSeries L)⁻¹).coeff n = 0) (b : ↥B) : PowerSeries L :=
  Classical.choose (exists_powerSeries_of_mem_𝒪 (cuspInf L A K₀ j hj b).1)

theorem coe_chartFun (hj) (b : ↥B) :
    ((chartFun L A K₀ j hj b : PowerSeries L) : LaurentSeries L) = ((b : K) : LaurentSeries L) :=
  Classical.choose_spec (exists_powerSeries_of_mem_𝒪 (cuspInf L A K₀ j hj b).1)

def chart (hj : ∀ n : ℤ, n ≤ 0 → ((j : LaurentSeries L)⁻¹).coeff n = 0) : ↥B →+* PowerSeries L where
  toFun := chartFun L A K₀ j hj
  map_one' := HahnSeries.ofPowerSeries_injective (by
    rw [coe_chartFun]; simp)
  map_mul' b c := HahnSeries.ofPowerSeries_injective (by
    change ((chartFun L A K₀ j hj (b * c) : PowerSeries L) : LaurentSeries L) =
      ((chartFun L A K₀ j hj b * chartFun L A K₀ j hj c : PowerSeries L) : LaurentSeries L)
    rw [map_mul, coe_chartFun, coe_chartFun, coe_chartFun, Subalgebra.coe_mul, IntermediateField.coe_mul])
  map_zero' := HahnSeries.ofPowerSeries_injective (by
    rw [coe_chartFun]; simp)
  map_add' b c := HahnSeries.ofPowerSeries_injective (by
    change ((chartFun L A K₀ j hj (b + c) : PowerSeries L) : LaurentSeries L) =
      ((chartFun L A K₀ j hj b + chartFun L A K₀ j hj c : PowerSeries L) : LaurentSeries L)
    rw [map_add, coe_chartFun, coe_chartFun, coe_chartFun, Subalgebra.coe_add, IntermediateField.coe_add])

theorem coe_chart (hj) (b : ↥B) :
    ((chart L A K₀ j hj b : PowerSeries L) : LaurentSeries L) = ((b : K) : LaurentSeries L) :=
  coe_chartFun L A K₀ j hj b

theorem constantCoeff_chart (hj) (b : ↥B) :
    PowerSeries.constantCoeff (chart L A K₀ j hj b) = ((b : K) : LaurentSeries L).coeff 0 := by
  rw [← coeff_zero_coe_powerSeries, coe_chart]

def constFun (hj : ∀ n : ℤ, n ≤ 0 → ((j : LaurentSeries L)⁻¹).coeff n = 0) (b : ↥B) : A :=
  Classical.choose (cuspInf L A K₀ j hj b).2

theorem algebraMap_constFun (hj) (b : ↥B) :
    algebraMap A L (constFun L A K₀ j hj b) = ((b : K) : LaurentSeries L).coeff 0 :=
  Classical.choose_spec (cuspInf L A K₀ j hj b).2

def constTerm (hj : ∀ n : ℤ, n ≤ 0 → ((j : LaurentSeries L)⁻¹).coeff n = 0) : ↥B →+* A where
  toFun := constFun L A K₀ j hj
  map_one' := IsFractionRing.injective A L (by
    rw [algebraMap_constFun, map_one]; simp)
  map_mul' b c := IsFractionRing.injective A L (by
    rw [map_mul, algebraMap_constFun, algebraMap_constFun, algebraMap_constFun,
      ← constantCoeff_chart L A K₀ j hj, ← constantCoeff_chart L A K₀ j hj,
      ← constantCoeff_chart L A K₀ j hj, map_mul, map_mul])
  map_zero' := IsFractionRing.injective A L (by
    rw [algebraMap_constFun, map_zero]; simp)
  map_add' b c := IsFractionRing.injective A L (by
    rw [map_add, algebraMap_constFun, algebraMap_constFun, algebraMap_constFun,
      Subalgebra.coe_add, IntermediateField.coe_add, HahnSeries.coeff_add])

theorem algebraMap_constTerm (hj) (b : ↥B) :
    algebraMap A L (constTerm L A K₀ j hj b) = PowerSeries.constantCoeff (chart L A K₀ j hj b) := by
  change algebraMap A L (constFun L A K₀ j hj b) = _
  rw [algebraMap_constFun, constantCoeff_chart]

theorem chart_algebraMap (hj) (a : A) :
    chart L A K₀ j hj (algebraMap A ↥B a) = PowerSeries.C (algebraMap A L a) := by
  apply HahnSeries.ofPowerSeries_injective (Γ := ℤ) (R := L)
  change ((chart L A K₀ j hj (algebraMap A ↥B a) : PowerSeries L) : LaurentSeries L) =
    ((PowerSeries.C (algebraMap A L a) : PowerSeries L) : LaurentSeries L)
  rw [coe_chart, Subalgebra.coe_algebraMap, coe_algebraMap_A, HahnSeries.ofPowerSeries_C]

theorem chart_jInvChartInf (hj) :
    chart L A K₀ j hj (TwoChartIntegralModel.jInvChartInf A K j) =
      PowerSeries.X * PowerSeries.mk (fun n => ((j : LaurentSeries L)⁻¹).coeff ((n : ℤ) + 1)) := by
  have hcoe : ((chart L A K₀ j hj (TwoChartIntegralModel.jInvChartInf A K j) : PowerSeries L) :
      LaurentSeries L) = ((j : K) : LaurentSeries L)⁻¹ := by
    rw [coe_chart, TwoChartIntegralModel.coe_jInvChartInf]; simp
  ext n
  rw [← coeff_coe_powerSeries_nat, hcoe]
  cases n with
  | zero => rw [PowerSeries.coeff_zero_X_mul]; exact hj 0 le_rfl
  | succ n =>
    rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_mk]
    push_cast
    rfl

end Charts

end TateChartAtInfty
p2m_reactivate "P2MW.S_AlgebraicCurve_TwoChartIntegralModel_exists_ringHom_powerSeries_chartAlgInf_coe_eq_and_algebraMap_eq_coeff_zero.TateChartAtInfty"

open AlgebraicCurve TateChartAtInfty in
theorem solution
    (L : Type u) [Field L]
    (A : Type u) [CommRing A] [IsDomain A] [IsIntegrallyClosed A] [Algebra A L] [IsFractionRing A L]
    (K : IntermediateField L (LaurentSeries L)) [Algebra A ↥K] [IsScalarTower A L ↥K]
    (j : ↥K) [Fact (j ≠ 0)]
    (hj : ∀ n : ℤ, n ≤ 0 → ((j : LaurentSeries L)⁻¹).coeff n = 0) :
    ∃ (ι : ↥(TwoChartIntegralModel.chartAlgInf A (↥K) j) →+* PowerSeries L)
      (χ : ↥(TwoChartIntegralModel.chartAlgInf A (↥K) j) →+* A),
      (∀ b : ↥(TwoChartIntegralModel.chartAlgInf A (↥K) j),
        ((ι b : PowerSeries L) : LaurentSeries L) = ((b : ↥K) : LaurentSeries L)) ∧
      (∀ b : ↥(TwoChartIntegralModel.chartAlgInf A (↥K) j),
        algebraMap A L (χ b) = PowerSeries.constantCoeff (ι b)) ∧
      (∀ a : A, ι (algebraMap A ↥(TwoChartIntegralModel.chartAlgInf A (↥K) j) a) =
        PowerSeries.C (algebraMap A L a)) ∧
      ι (TwoChartIntegralModel.jInvChartInf A (↥K) j) =
        PowerSeries.X * PowerSeries.mk (fun n : ℕ => ((j : LaurentSeries L)⁻¹).coeff ((n : ℤ) + 1)) := by
  classical
  exact ⟨chart L A K j hj, constTerm L A K j hj, coe_chart L A K j hj, algebraMap_constTerm L A K j hj,
    chart_algebraMap L A K j hj, chart_jInvChartInf L A K j hj⟩

end
p2m_reactivate "P2MW.S_AlgebraicCurve_TwoChartIntegralModel_exists_ringHom_powerSeries_chartAlgInf_coe_eq_and_algebraMap_eq_coeff_zero.TateChartAtInfty"
