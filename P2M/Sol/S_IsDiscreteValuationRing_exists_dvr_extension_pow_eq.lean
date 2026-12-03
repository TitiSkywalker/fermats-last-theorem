import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.AlgCat.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_exists_dvr_extension_pow_eq

set_option autoImplicit false

universe u

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 6400000 in
theorem solution
    {R₀ : Type u} [CommRing R₀] [IsDomain R₀] [IsDiscreteValuationRing R₀]
    {K : Type u} [Field K] [Algebra R₀ K] [IsFractionRing R₀ K]
    (n : ℕ) (hn : IsUnit ((n : ℕ) : R₀)) (hn0 : 0 < n) (π : R₀) (hπ : π ≠ 0) :
    ∃ (K' : Type u) (_ : Field K') (_ : Algebra K K')
      (A' : Type u) (_ : CommRing A') (_ : IsDomain A') (_ : IsDiscreteValuationRing A')
      (_ : Algebra A' K') (_ : IsFractionRing A' K') (f : R₀ →+* A'),
      (algebraMap A' K').comp f = (algebraMap K K').comp (algebraMap R₀ K) ∧
      (∀ x : K, algebraMap K K' x ∈ Set.range (algebraMap A' K') → x ∈ Set.range (algebraMap R₀ K)) ∧
      ∃ ϖ : A', (algebraMap A' K' ϖ) ^ n = algebraMap K K' (algebraMap R₀ K π) := by
  classical
  have hinj : Function.Injective (algebraMap R₀ K) := IsFractionRing.injective R₀ K
  have hπK0 : algebraMap R₀ K π ≠ 0 := (map_ne_zero_iff _ hinj).mpr hπ
  have hnK : (n : K) ≠ 0 := by
    have := (hn.map (algebraMap R₀ K)).ne_zero
    rwa [map_natCast] at this
  have hgsep : (Polynomial.X ^ n - Polynomial.C (algebraMap R₀ K π) : Polynomial K).Separable :=
    Polynomial.separable_X_pow_sub_C _ hnK hπK0

  let K' : Type u := (Polynomial.X ^ n - Polynomial.C (algebraMap R₀ K π) : Polynomial K).SplittingField
  haveI : IsGalois K K' :=
    IsGalois.of_separable_splitting_field (p := (Polynomial.X ^ n - Polynomial.C (algebraMap R₀ K π) : Polynomial K)) hgsep

  let B := integralClosure R₀ K'
  haveI hBded : IsDedekindDomain B := integralClosure.isDedekindDomain R₀ K K'
  haveI hBfrac : IsFractionRing B K' := IsIntegralClosure.isFractionRing_of_finite_extension R₀ K K' B
  haveI hBint : Algebra.IsIntegral R₀ B := IsIntegralClosure.isIntegral_algebra R₀ K'
  have hBinj : Function.Injective (algebraMap R₀ B) := by
    intro x y hxy
    have := congrArg (algebraMap B K') hxy
    rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply,
      IsScalarTower.algebraMap_apply R₀ K K', IsScalarTower.algebraMap_apply R₀ K K'] at this
    exact hinj ((algebraMap K K').injective this)

  obtain ⟨P, hPmax, hPcomap⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral (S := B)
    (IsLocalRing.maximalIdeal R₀) (by rw [(RingHom.injective_iff_ker_eq_bot _).mp hBinj]; exact bot_le)
  haveI := hPmax
  have hP0 : P ≠ ⊥ := by
    intro hP
    have h1 : Ideal.comap (algebraMap R₀ B) ⊥ = ⊥ := by
      rw [Ideal.comap_bot_of_injective _ hBinj]
    rw [hP, h1] at hPcomap
    exact IsDiscreteValuationRing.not_isField R₀ (IsLocalRing.isField_iff_maximalIdeal_eq.mpr hPcomap.symm)

  haveI hA'dvr : IsDiscreteValuationRing (Localization.AtPrime P) :=
    IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain B hP0 (Localization.AtPrime P)
  have hunits : ∀ y : P.primeCompl, IsUnit (algebraMap B K' y) := by
    intro y
    apply isUnit_iff_ne_zero.mpr
    intro h0
    apply y.2
    have : (y : B) = 0 := (IsFractionRing.injective B K') (by rw [h0, map_zero])
    rw [this]
    exact P.zero_mem
  letI algA'K' : Algebra (Localization.AtPrime P) K' := (IsLocalization.lift (M := P.primeCompl) (S := (Localization.AtPrime P)) hunits).toAlgebra
  have halg : ∀ b : B, algebraMap (Localization.AtPrime P) K' (algebraMap B (Localization.AtPrime P) b) = algebraMap B K' b :=
    fun b => IsLocalization.lift_eq hunits b
  haveI : IsScalarTower B (Localization.AtPrime P) K' := IsScalarTower.of_algebraMap_eq (fun b => (halg b).symm)
  haveI hA'frac : IsFractionRing (Localization.AtPrime P) K' :=
    IsFractionRing.isFractionRing_of_isDomain_of_isLocalization P.primeCompl (Localization.AtPrime P) K'
  refine ⟨K', inferInstance, inferInstance, (Localization.AtPrime P), inferInstance, inferInstance, hA'dvr, algA'K', hA'frac,
    (algebraMap B (Localization.AtPrime P)).comp (algebraMap R₀ B), ?_, ?_, ?_⟩
  ·
    ext r
    rw [RingHom.comp_apply, RingHom.comp_apply, RingHom.comp_apply, halg, ← IsScalarTower.algebraMap_apply,
      IsScalarTower.algebraMap_apply R₀ K K']
  ·
    rintro x ⟨y, hy⟩
    rcases ValuationRing.isInteger_or_isInteger R₀ x with ⟨r, hr⟩ | ⟨r, hr⟩
    · exact ⟨r, hr⟩
    · by_cases hx0 : x = 0
      · exact ⟨0, by rw [hx0, map_zero]⟩
      by_cases hru : IsUnit r
      · obtain ⟨u, rfl⟩ := hru
        refine ⟨((u⁻¹ : R₀ˣ) : R₀), ?_⟩
        have hmul : algebraMap R₀ K (u : R₀) * algebraMap R₀ K ((u⁻¹ : R₀ˣ) : R₀) = 1 := by
          rw [← map_mul, Units.mul_inv, map_one]
        rw [eq_inv_of_mul_eq_one_right hmul, hr, inv_inv]
      · exfalso
        have hrm : r ∈ IsLocalRing.maximalIdeal R₀ := (IsLocalRing.mem_maximalIdeal _).mpr hru
        rw [← hPcomap, Ideal.mem_comap] at hrm
        have hmax : algebraMap B (Localization.AtPrime P) (algebraMap R₀ B r) ∈ IsLocalRing.maximalIdeal (Localization.AtPrime P) :=
          (IsLocalization.AtPrime.to_map_mem_maximal_iff (Localization.AtPrime P) P _).mpr hrm
        apply (IsLocalRing.mem_maximalIdeal _).mp hmax
        have hK' : algebraMap (Localization.AtPrime P) K' (y * algebraMap B (Localization.AtPrime P) (algebraMap R₀ B r)) = 1 := by
          rw [map_mul, hy, halg, ← IsScalarTower.algebraMap_apply, IsScalarTower.algebraMap_apply R₀ K K',
            hr, ← map_mul, mul_inv_cancel₀ hx0, map_one]
        have h1 : y * algebraMap B (Localization.AtPrime P) (algebraMap R₀ B r) = 1 :=
          (IsFractionRing.injective (Localization.AtPrime P) K') (by rw [hK', map_one])
        exact isUnit_iff_exists_inv.mpr ⟨y, by rw [mul_comm]; exact h1⟩
  ·
    have hsplit := Polynomial.SplittingField.splits (Polynomial.X ^ n - Polynomial.C (algebraMap R₀ K π) : Polynomial K)
    have hdeg : ((Polynomial.X ^ n - Polynomial.C (algebraMap R₀ K π) : Polynomial K).map (algebraMap K K')).degree ≠ 0 := by
      rw [Polynomial.degree_map, Polynomial.degree_X_pow_sub_C hn0]
      exact_mod_cast hn0.ne'
    obtain ⟨θ, hθ⟩ := Polynomial.Splits.exists_eval_eq_zero hsplit hdeg
    have hθn : θ ^ n = algebraMap K K' (algebraMap R₀ K π) := by
      rw [Polynomial.map_sub, Polynomial.map_pow, Polynomial.map_X, Polynomial.map_C, Polynomial.eval_sub,
        Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_C, sub_eq_zero] at hθ
      exact hθ
    have hθint : IsIntegral R₀ θ := by
      refine ⟨Polynomial.X ^ n - Polynomial.C π, Polynomial.monic_X_pow_sub_C π hn0.ne', ?_⟩
      rw [Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, hθn,
        ← IsScalarTower.algebraMap_apply, sub_self]
    refine ⟨algebraMap B (Localization.AtPrime P) ⟨θ, hθint⟩, ?_⟩
    rw [halg]
    exact hθn

end S_IsDiscreteValuationRing_exists_dvr_extension_pow_eq
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_exists_dvr_extension_pow_eq.lean
section
set_option autoImplicit false

universe u

theorem IsDiscreteValuationRing.exists_dvr_extension_pow_eq
    {R₀ : Type u} [CommRing R₀] [IsDomain R₀] [IsDiscreteValuationRing R₀]
    {K : Type u} [Field K] [Algebra R₀ K] [IsFractionRing R₀ K]
    (n : ℕ) (hn : IsUnit ((n : ℕ) : R₀)) (hn0 : 0 < n) (π : R₀) (hπ : π ≠ 0) :
    ∃ (K' : Type u) (_ : Field K') (_ : Algebra K K')
      (A' : Type u) (_ : CommRing A') (_ : IsDomain A') (_ : IsDiscreteValuationRing A')
      (_ : Algebra A' K') (_ : IsFractionRing A' K') (f : R₀ →+* A'),
      (algebraMap A' K').comp f = (algebraMap K K').comp (algebraMap R₀ K) ∧
      (∀ x : K, algebraMap K K' x ∈ Set.range (algebraMap A' K') → x ∈ Set.range (algebraMap R₀ K)) ∧
      ∃ ϖ : A', (algebraMap A' K' ϖ) ^ n = algebraMap K K' (algebraMap R₀ K π) := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_exists_dvr_extension_pow_eq.solution

end
