import Mathlib.AlgebraicGeometry.EllipticCurve.Reduction
import Mathlib.RingTheory.Int.Basic
import P2M.Util
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic

namespace P2MW.S_WeierstrassCurve_hasGoodReduction_baseChange_of_valuation_lt_one

set_option autoImplicit false

open WeierstrassCurve IsDiscreteValuationRing IsLocalRing IsDedekindDomain.HeightOneSpectrum
open scoped Pointwise

local notation "Qb" => AlgebraicClosure ℚ

namespace GoodReductionUp

theorem hasGoodReduction_comap (R : Type*) [CommRing R] [IsDomain R]
    [IsDiscreteValuationRing R] [Algebra R ℚ] [IsFractionRing R ℚ]
    (W : WeierstrassCurve ℚ) [W.HasGoodReduction R]
    (L : IntermediateField ℚ Qb) [FiniteDimensional ℚ L]
    (S : ValuationSubring L) [IsDiscreteValuationRing S]
    (q : ℕ) (hq : q.Prime) (hgen : Irreducible (q : R))
    (hS : S.valuation (q : L) < 1) :
    (W.baseChange L).HasGoodReduction S := by

  have hq_nonunit : ¬ IsUnit ((q : ℤ) : S) := by
    intro h
    have h1 := (S.valuation_eq_one_iff ((q : ℤ) : S)).mp h
    have h2 : (((q : ℤ) : S) : L) = (q : L) := by push_cast; ring
    rw [h2] at h1
    exact hS.ne h1

  have key : ∀ x : ℤ, ¬(q : ℤ) ∣ x → IsUnit ((x : ℤ) : S) := by
    intro x hx
    have hqp : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
    have hcop : IsCoprime (q : ℤ) x := hqp.coprime_iff_not_dvd.mpr hx
    obtain ⟨u, v, huv⟩ := hcop.map (algebraMap ℤ S)
    have h1 : IsUnit (u * algebraMap ℤ S (q : ℤ) + v * algebraMap ℤ S x) := by
      rw [huv]; exact isUnit_one
    rcases IsLocalRing.isUnit_or_isUnit_of_isUnit_add h1 with h | h
    · exact absurd (by simpa using isUnit_of_mul_isUnit_right h) hq_nonunit
    · simpa using isUnit_of_mul_isUnit_right h

  have keyR : ∀ x : ℤ, ¬(q : ℤ) ∣ x → IsUnit ((x : ℤ) : R) := by
    intro x hx
    have hqp : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
    have hcop : IsCoprime (q : ℤ) x := hqp.coprime_iff_not_dvd.mpr hx
    obtain ⟨u, v, huv⟩ := hcop.map (algebraMap ℤ R)
    have h1 : IsUnit (u * algebraMap ℤ R (q : ℤ) + v * algebraMap ℤ R x) := by
      rw [huv]; exact isUnit_one
    rcases IsLocalRing.isUnit_or_isUnit_of_isUnit_add h1 with h | h
    · exact absurd (by simpa using isUnit_of_mul_isUnit_right h) hgen.not_isUnit
    · simpa using isUnit_of_mul_isUnit_right h

  have hmem : ∀ r : R, algebraMap ℚ L (algebraMap R ℚ r) ∈ S := by
    intro r
    set x : ℚ := algebraMap R ℚ r with hxdef

    have hden_unit : IsUnit ((x.den : ℤ) : R) := by
      have hv : (IsDiscreteValuationRing.maximalIdeal R).valuation ℚ x ≤ 1 := by
        rw [hxdef]
        exact (IsDiscreteValuationRing.maximalIdeal R).valuation_le_one (K := ℚ) r
      have hnot := Rat.valuation_le_one_iff_den.mp hv
      rw [Int.cast_natCast]
      by_contra hnu
      exact hnot ((IsLocalRing.mem_maximalIdeal _).mpr (mem_nonunits_iff.mpr hnu))
    have hden : ¬ (q : ℤ) ∣ (x.den : ℤ) := by
      rintro ⟨e, he⟩
      refine hgen.not_isUnit ?_
      have h1 : ((x.den : ℤ) : R) = ((q : ℤ) : R) * ((e : ℤ) : R) := by
        rw [← Int.cast_mul, ← he]
      rw [h1] at hden_unit
      simpa using isUnit_of_mul_isUnit_left hden_unit

    have hnum : S.valuation ((x.num : ℤ) : L) ≤ 1 :=
      (S.valuation_le_one_iff _).mpr (intCast_mem S x.num)
    have hdenS : S.valuation ((x.den : ℤ) : L) = 1 := by
      have hu := key _ hden
      have h1 := (S.valuation_eq_one_iff (((x.den : ℤ) : S))).mp hu
      rwa [SubringClass.coe_intCast] at h1
    have himg : algebraMap ℚ L x = ((x.num : ℤ) : L) / ((x.den : ℤ) : L) := by
      conv_lhs => rw [← Rat.num_div_den x]
      rw [map_div₀, map_intCast, map_natCast]
      push_cast
      ring
    rw [← S.valuation_le_one_iff, himg, map_div₀, hdenS, div_one]
    exact hnum

  set φ : R →+* S :=
    RingHom.codRestrict ((algebraMap ℚ L).comp (algebraMap R ℚ)) S hmem with hφ

  have hInt : WeierstrassCurve.IsIntegral S (W.baseChange L) := by
    refine ⟨(integralModel R W).map φ, ?_⟩
    have h1 : W.baseChange L
        = (integralModel R W).map ((algebraMap ℚ L).comp (algebraMap R ℚ)) := by
      conv_lhs => rw [← baseChange_integralModel_eq R W]
      exact map_map (integralModel R W) (algebraMap R ℚ) (algebraMap ℚ L)
    have h2 : ((integralModel R W).map φ).baseChange L
        = (integralModel R W).map ((algebraMap S L).comp φ) :=
      map_map (integralModel R W) φ (algebraMap S L)
    rw [h1, h2]
    congr 1

  have hval_unit : ∀ s : S, IsUnit s →
      (IsDiscreteValuationRing.maximalIdeal S).valuation L (algebraMap S L s) = 1 := by
    intro s hs
    rcases lt_or_eq_of_le
        ((IsDiscreteValuationRing.maximalIdeal S).valuation_le_one (K := L) s) with h | h
    · exact absurd ((IsDiscreteValuationRing.maximalIdeal S).valuation_lt_one_iff_mem
        (K := L) s |>.mp h) (fun hm => (mem_nonunits_iff.mp
          ((IsLocalRing.mem_maximalIdeal s).mp hm)) hs)
    · exact h

  have hΔR : IsUnit (integralModel R W).Δ := by
    have hgood : (IsDiscreteValuationRing.maximalIdeal R).valuation ℚ W.Δ = 1 :=
      HasGoodReduction.goodReduction (R := R)
    rw [← integralModel_Δ_eq R W] at hgood
    by_contra hnu
    have hmemΔ : (integralModel R W).Δ ∈ IsLocalRing.maximalIdeal R :=
      (IsLocalRing.mem_maximalIdeal _).mpr (mem_nonunits_iff.mpr hnu)
    have hlt := ((IsDiscreteValuationRing.maximalIdeal R).valuation_lt_one_iff_mem
      (K := ℚ) (integralModel R W).Δ).mpr hmemΔ
    exact hlt.ne hgood

  have hΔ : (IsDiscreteValuationRing.maximalIdeal S).valuation L (W.baseChange L).Δ = 1 := by
    have h1 : (W.baseChange L).Δ = algebraMap S L (φ (integralModel R W).Δ) := by
      show (W.map (algebraMap ℚ L)).Δ = _
      rw [map_Δ, ← integralModel_Δ_eq R W]
      rfl
    rw [h1]
    exact hval_unit _ (hΔR.map φ)

  have hMin : WeierstrassCurve.IsMinimal S (W.baseChange L) := by
    refine ⟨⟨by simpa using hInt, ?_⟩⟩
    intro C hC _
    have hle := (valuation_Δ_aux S (C • (W.baseChange L))).2
    have heq : ((valuation_Δ_aux S ((1 : VariableChange L) • (W.baseChange L))) :
        WithZero (Multiplicative ℤ)) = 1 := by
      rw [one_smul, valuation_Δ_aux_eq_of_isIntegral S (W.baseChange L)]
      exact hΔ
    exact Subtype.coe_le_coe.mp (by rw [heq]; exact hle)
  exact { toIsMinimal := hMin, goodReduction := hΔ }

end GoodReductionUp

theorem solution
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] [Algebra R ℚ] [IsFractionRing R ℚ]
    (E : WeierstrassCurve ℚ) [E.HasGoodReduction R]
    (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ L]
    (S : ValuationSubring L) [IsDiscreteValuationRing S]
    {q : ℕ} (hq : q.Prime) (hqR : Irreducible (q : R)) (hS : S.valuation (q : L) < 1) :
    (E.baseChange L).HasGoodReduction S :=
  GoodReductionUp.hasGoodReduction_comap R E L S q hq hqR hS

end S_WeierstrassCurve_hasGoodReduction_baseChange_of_valuation_lt_one
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_hasGoodReduction_baseChange_of_valuation_lt_one.lean
section
theorem WeierstrassCurve.hasGoodReduction_baseChange_of_valuation_lt_one
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] [Algebra R ℚ] [IsFractionRing R ℚ]
    (E : WeierstrassCurve ℚ) [E.HasGoodReduction R]
    (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ L]
    (S : ValuationSubring L) [IsDiscreteValuationRing S]
    {q : ℕ} (hq : q.Prime) (hqR : Irreducible (q : R)) (hS : S.valuation (q : L) < 1) :
    (E.baseChange L).HasGoodReduction S := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_hasGoodReduction_baseChange_of_valuation_lt_one.solution

end
