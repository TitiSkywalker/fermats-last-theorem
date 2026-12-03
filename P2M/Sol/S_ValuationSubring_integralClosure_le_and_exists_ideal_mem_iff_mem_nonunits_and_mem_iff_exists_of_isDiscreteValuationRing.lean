import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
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
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Integral
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_integralClosure_le_and_exists_ideal_mem_iff_mem_nonunits_and_mem_iff_exists_of_isDiscreteValuationRing

set_option autoImplicit false

universe u

open scoped Pointwise

set_option linter.unusedSectionVars false

namespace E155BR

section NoK

variable {C : Type u} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]
  {M : Type u} [Field M] [Algebra C M]

theorem coe_mem (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (b : ↥(integralClosure C M)) : (b : M) ∈ V := by
  have hb : IsIntegral C (b : M) := b.2
  set φ : C →+* ↥V := (algebraMap C M).codRestrict V hCV with hφ
  have hcomp : (algebraMap (↥V) M).comp φ = algebraMap C M := RingHom.ext fun _ => rfl
  have hb' : IsIntegral (↥V) (b : M) := by
    obtain ⟨p, hp, hpb⟩ := hb
    refine ⟨p.map φ, hp.map _, ?_⟩
    rw [Polynomial.eval₂_map, hcomp]
    exact hpb
  obtain ⟨y, hy⟩ := (IsIntegrallyClosed.isIntegral_iff (R := ↥V) (K := M)).mp hb'
  rw [← hy]
  exact y.2

noncomputable def psi (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V) :
    ↥(integralClosure C M) →+* ↥V :=
  (algebraMap (↥(integralClosure C M)) M).codRestrict V (coe_mem V hCV)

noncomputable def PP (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V) :
    Ideal ↥(integralClosure C M) :=
  (IsLocalRing.maximalIdeal ↥V).comap (psi V hCV)

theorem mem_PP_iff (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (b : ↥(integralClosure C M)) :
    b ∈ PP V hCV ↔ (b : M) ∈ V.nonunits := by
  rw [PP, Ideal.mem_comap, ← ValuationSubring.coe_mem_nonunits_iff]
  rfl

scoped instance PP_isPrime (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V) :
    (PP V hCV).IsPrime := by
  unfold PP; infer_instance

theorem under_PP (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    (PP V hCV).under C = IsLocalRing.maximalIdeal C := by
  ext c
  rw [Ideal.under_def, Ideal.mem_comap, mem_PP_iff, ← hCVmax]
  rfl

theorem PP_liesOver (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    (PP V hCV).LiesOver (IsLocalRing.maximalIdeal C) :=
  ⟨(under_PP V hCV hCVmax).symm⟩

theorem coe_ne_zero_of_not_mem (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (s : ↥(integralClosure C M)) (hs : s ∉ PP V hCV) : (s : M) ≠ 0 := by
  intro h0
  apply hs
  have : s = 0 := by exact_mod_cast h0
  rw [this]; exact Ideal.zero_mem _

end NoK

section WithK

variable {C : Type u} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]
  (K : Type u) [Field K] [Algebra C K] [IsFractionRing C K]
  {M : Type u} [Field M] [Algebra K M] [Algebra C M] [IsScalarTower C K M]

include K in
theorem exists_unif (V : ValuationSubring M)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    ∃ ϖ : C, ϖ ≠ 0 ∧ algebraMap C M ϖ ≠ 0 ∧ algebraMap C M ϖ ∈ V.nonunits := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible C
  refine ⟨ϖ, hϖ.ne_zero, ?_, (hCVmax ϖ).mpr ((IsLocalRing.mem_maximalIdeal _).mpr hϖ.not_isUnit)⟩
  rw [IsScalarTower.algebraMap_apply C K M]
  exact (map_ne_zero (algebraMap K M)).mpr
    ((map_ne_zero_iff _ (IsFractionRing.injective C K)).mpr hϖ.ne_zero)

include K in
theorem PP_ne_bot (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    PP V hCV ≠ ⊥ := by
  obtain ⟨ϖ, hϖ0, hϖM, hϖV⟩ := exists_unif K V hCVmax
  intro h
  have hmem : algebraMap C (↥(integralClosure C M)) ϖ ∈ PP V hCV := by
    rw [mem_PP_iff]
    simpa using hϖV
  rw [h, Ideal.mem_bot] at hmem
  apply hϖM
  have := congrArg (fun b : ↥(integralClosure C M) => (b : M)) hmem
  simpa using this

include K in
theorem V_ne_top (V : ValuationSubring M)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    V ≠ ⊤ := by
  obtain ⟨ϖ, hϖ0, hϖM, hϖV⟩ := exists_unif K V hCVmax
  intro h
  rcases (ValuationSubring.mem_nonunits_iff_or V).mp hϖV with h0 | hinv
  · exact hϖM h0
  · exact hinv (h.symm ▸ ValuationSubring.mem_top _)

variable [FiniteDimensional K M] [Algebra.IsSeparable K M]

include K in
theorem PP_isMaximal (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    (PP V hCV).IsMaximal := by
  haveI : IsDedekindDomain ↥(integralClosure C M) := integralClosure.isDedekindDomain C K M
  exact Ideal.IsPrime.isMaximal inferInstance (PP_ne_bot K V hCV hCVmax)

include K in
theorem main (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    (∀ b : ↥(integralClosure C M), (b : M) ∈ V) ∧
    ∃ P : Ideal ↥(integralClosure C M), P.IsMaximal ∧ P.LiesOver (IsLocalRing.maximalIdeal C) ∧
      (∀ b : ↥(integralClosure C M), b ∈ P ↔ (b : M) ∈ V.nonunits) ∧
      (∀ y : M, y ∈ V ↔ ∃ b s : ↥(integralClosure C M), s ∉ P ∧ y * (s : M) = (b : M)) := by
  haveI hDD : IsDedekindDomain ↥(integralClosure C M) := integralClosure.isDedekindDomain C K M
  haveI hFR : IsFractionRing ↥(integralClosure C M) M :=
    IsIntegralClosure.isFractionRing_of_finite_extension C K M ↥(integralClosure C M)
  refine ⟨coe_mem V hCV, PP V hCV, PP_isMaximal K V hCV hCVmax, PP_liesOver V hCV hCVmax,
    mem_PP_iff V hCV, ?_⟩
  let v : IsDedekindDomain.HeightOneSpectrum ↥(integralClosure C M) :=
    ⟨PP V hCV, inferInstance, PP_ne_bot K V hCV hCVmax⟩
  have hle : IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime M v ≤ V := by
    rintro x ⟨a, s, hs, rfl⟩
    have ha : algebraMap (↥(integralClosure C M)) M a ∈ V := coe_mem V hCV a
    have hsV : algebraMap (↥(integralClosure C M)) M s ∈ V := coe_mem V hCV s
    have hs' : (s : M) ∉ V.nonunits := fun h => hs ((mem_PP_iff V hCV s).mpr h)
    rw [ValuationSubring.mem_nonunits_iff_or, not_or, not_not] at hs'
    exact V.mul_mem _ _ ha hs'.2
  have heq : IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime M v = V :=
    ValuationSubring.eq_of_le_of_ne_top _ hle (V_ne_top K V hCVmax)
  intro y
  have key : y ∈ V ↔ y ∈ IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime M v := by
    rw [heq]
  rw [key]
  constructor
  · rintro ⟨b, s, hs, rfl⟩
    refine ⟨b, s, hs, ?_⟩
    rw [← eq_mul_inv_iff_mul_eq₀ (coe_ne_zero_of_not_mem V hCV s hs)]
    rfl
  · rintro ⟨b, s, hs, h⟩
    refine ⟨b, s, hs, ?_⟩
    change y = (b : M) * ((s : M))⁻¹
    rw [eq_mul_inv_iff_mul_eq₀ (coe_ne_zero_of_not_mem V hCV s hs)]
    exact h

end WithK

end E155BR
p2m_reactivate "P2MW.S_ValuationSubring_integralClosure_le_and_exists_ideal_mem_iff_mem_nonunits_and_mem_iff_exists_of_isDiscreteValuationRing.E155BR"

theorem solution
    {C : Type u} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]
    (K : Type u) [Field K] [Algebra C K] [IsFractionRing C K]
    {M : Type u} [Field M] [Algebra K M] [Algebra C M] [IsScalarTower C K M]
    [FiniteDimensional K M] [Algebra.IsSeparable K M]
    (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    (∀ b : ↥(integralClosure C M), (b : M) ∈ V) ∧
    ∃ P : Ideal ↥(integralClosure C M), P.IsMaximal ∧ P.LiesOver (IsLocalRing.maximalIdeal C) ∧
      (∀ b : ↥(integralClosure C M), b ∈ P ↔ (b : M) ∈ V.nonunits) ∧
      (∀ y : M, y ∈ V ↔ ∃ b s : ↥(integralClosure C M), s ∉ P ∧ y * (s : M) = (b : M)) := by
  exact E155BR.main K V hCV hCVmax

end S_ValuationSubring_integralClosure_le_and_exists_ideal_mem_iff_mem_nonunits_and_mem_iff_exists_of_isDiscreteValuationRing
end P2MW

-- merged from Theorems/Thm_ValuationSubring_integralClosure_le_and_exists_ideal_mem_iff_mem_nonunits_and_mem_iff_exists_of_isDiscreteValuationRing.lean
section
set_option autoImplicit false

universe u

open scoped Pointwise

theorem ValuationSubring.integralClosure_le_and_exists_ideal_mem_iff_mem_nonunits_and_mem_iff_exists_of_isDiscreteValuationRing
    {C : Type u} [CommRing C] [IsDomain C] [IsDiscreteValuationRing C]
    (K : Type u) [Field K] [Algebra C K] [IsFractionRing C K]
    {M : Type u} [Field M] [Algebra K M] [Algebra C M] [IsScalarTower C K M]
    [FiniteDimensional K M] [Algebra.IsSeparable K M]
    (V : ValuationSubring M) (hCV : ∀ c : C, algebraMap C M c ∈ V)
    (hCVmax : ∀ c : C, algebraMap C M c ∈ V.nonunits ↔ c ∈ IsLocalRing.maximalIdeal C) :
    (∀ b : ↥(integralClosure C M), (b : M) ∈ V) ∧
    ∃ P : Ideal ↥(integralClosure C M), P.IsMaximal ∧ P.LiesOver (IsLocalRing.maximalIdeal C) ∧
      (∀ b : ↥(integralClosure C M), b ∈ P ↔ (b : M) ∈ V.nonunits) ∧
      (∀ y : M, y ∈ V ↔ ∃ b s : ↥(integralClosure C M), s ∉ P ∧ y * (s : M) = (b : M)) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_integralClosure_le_and_exists_ideal_mem_iff_mem_nonunits_and_mem_iff_exists_of_isDiscreteValuationRing.solution

end
