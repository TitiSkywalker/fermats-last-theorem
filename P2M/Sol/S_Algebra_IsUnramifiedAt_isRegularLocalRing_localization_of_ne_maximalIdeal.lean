import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.TotallySplit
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_IsUnramifiedAt_isRegularLocalRing_localization_of_ne_maximalIdeal

set_option autoImplicit false
set_option maxHeartbeats 800000

open TensorProduct

open IsLocalRing in
theorem solution
    {R₀ : Type*} [CommRing R₀] [IsDomain R₀] [IsNoetherianRing R₀] [IsLocalRing R₀]
    (hR : ∀ (𝔯 : Ideal R₀) [𝔯.IsPrime], 𝔯 ≠ IsLocalRing.maximalIdeal R₀ →
      IsRegularLocalRing (Localization.AtPrime 𝔯))
    (hdim : ringKrullDim R₀ ≤ (2 : WithBot ℕ∞))
    (K₀ : Type*) [Field K₀] [Algebra R₀ K₀] [IsFractionRing R₀ K₀]
    {B : Type*} [CommRing B] [IsNoetherianRing B] [Algebra R₀ B] [Module.Finite R₀ B]
    (F : Type*) [CommRing F] [Algebra B F] [Algebra R₀ F] [Algebra K₀ F]
    [IsScalarTower R₀ B F] [IsScalarTower R₀ K₀ F]
    [IsLocalization (Algebra.algebraMapSubmonoid B (nonZeroDivisors R₀)) F]
    (hinj : Function.Injective (algebraMap B F)) [IsReduced F]
    (hB : ∀ (𝔭 : Ideal B) [𝔭.IsPrime], ¬ 𝔭.IsMaximal → Algebra.IsUnramifiedAt R₀ 𝔭) :
    ∀ (𝔭 : Ideal B) [𝔭.IsPrime], ¬ 𝔭.IsMaximal → IsRegularLocalRing (Localization.AtPrime 𝔭) := by
  intro 𝔭 _ hnm
  classical

  set 𝔯 : Ideal R₀ := 𝔭.under R₀ with h𝔯def
  haveI h𝔯p : 𝔯.IsPrime := Ideal.IsPrime.under R₀ 𝔭
  haveI : 𝔭.LiesOver 𝔯 := ⟨rfl⟩
  have h𝔯m : 𝔯 ≠ maximalIdeal R₀ := by
    intro h
    apply hnm
    have hmx : (𝔭.comap (algebraMap R₀ B)).IsMaximal := by
      show 𝔯.IsMaximal
      rw [h]
      exact IsLocalRing.maximalIdeal.isMaximal R₀
    exact Ideal.isMaximal_of_isIntegral_of_isMaximal_comap 𝔭 hmx

  have hAreg : IsRegularLocalRing (Localization.AtPrime 𝔯) := hR 𝔯 h𝔯m
  have hsA : (Submodule.spanFinrank (maximalIdeal (Localization.AtPrime 𝔯)) : WithBot ℕ∞) = 𝔯.height := by
    rw [hAreg.spanFinrank_maximalIdeal, IsLocalization.AtPrime.ringKrullDim_eq_height 𝔯 (Localization.AtPrime 𝔯)]
  have hsA' : (Submodule.spanFinrank (maximalIdeal (Localization.AtPrime 𝔯)) : ℕ∞) = 𝔯.height := by
    exact_mod_cast hsA
  have hht : 𝔯.height ≤ 1 := by
    have hlt : 𝔯 < maximalIdeal R₀ := lt_of_le_of_ne (IsLocalRing.le_maximalIdeal h𝔯p.ne_top) h𝔯m
    have h1 := Ideal.height_add_one_le_of_lt_of_isPrime hlt
    have h2 : ((maximalIdeal R₀).height : WithBot ℕ∞) ≤ 2 := Ideal.height_le_ringKrullDim_of_isPrime.trans hdim
    have h2' : (maximalIdeal R₀).height ≤ 2 := WithBot.coe_le_coe.1 (by rw [WithBot.coe_ofNat]; exact h2)
    have h3 : 𝔯.height + 1 ≤ 2 := h1.trans h2'
    cases hq : 𝔯.height using ENat.recTopCoe with
    | top => rw [hq] at h3; simp at h3
    | coe n => rw [hq] at h3; norm_cast at h3 ⊢; omega

  letI : Algebra (Localization.AtPrime 𝔯) (Localization.AtPrime 𝔭) := Localization.AtPrime.algebraOfLiesOver 𝔯 𝔭
  have hunr : Algebra.IsUnramifiedAt R₀ 𝔭 := hB 𝔭 hnm
  have hmapeq : 𝔯.map (algebraMap R₀ (Localization.AtPrime 𝔭)) = maximalIdeal (Localization.AtPrime 𝔭) :=
    ((Algebra.isUnramifiedAt_iff_map_eq R₀ 𝔯 𝔭).1 hunr).2
  have hmapA : (maximalIdeal (Localization.AtPrime 𝔯)).map
      (algebraMap (Localization.AtPrime 𝔯) (Localization.AtPrime 𝔭)) = maximalIdeal (Localization.AtPrime 𝔭) := by
    rw [← hmapeq, ← Localization.AtPrime.map_eq_maximalIdeal, Ideal.map_map, ← IsScalarTower.algebraMap_eq]
  have hs : Submodule.spanFinrank (maximalIdeal (Localization.AtPrime 𝔭)) ≤
      Submodule.spanFinrank (maximalIdeal (Localization.AtPrime 𝔯)) := by
    rw [← hmapA]
    exact Ideal.spanFinrank_map_le_of_fg _ (IsNoetherian.noetherian _)

  refine IsRegularLocalRing.of_spanFinrank_maximalIdeal_le (Localization.AtPrime 𝔭) ?_
  rw [IsLocalization.AtPrime.ringKrullDim_eq_height 𝔭 (Localization.AtPrime 𝔭)]

  by_cases h0 : 𝔯 = ⊥
  ·
    have hq0 : 𝔯.height = 0 := by rw [h0]; exact Ideal.height_bot
    have hA0 : Submodule.spanFinrank (maximalIdeal (Localization.AtPrime 𝔯)) = 0 := by
      have h := hsA'
      rw [hq0] at h
      exact_mod_cast h
    have hB0 : Submodule.spanFinrank (maximalIdeal (Localization.AtPrime 𝔭)) = 0 := Nat.le_zero.1 (hA0 ▸ hs)
    rw [hB0, Nat.cast_zero]
    exact_mod_cast (zero_le : (0 : ℕ∞) ≤ 𝔭.height)
  ·
    obtain ⟨π, hπ𝔯, hπ0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h0
    have hπ𝔭 : algebraMap R₀ B π ∈ 𝔭 := hπ𝔯
    have hπnzd : algebraMap R₀ B π ∈ nonZeroDivisors B := by
      rw [mem_nonZeroDivisors_iff_right]
      intro b hb
      apply hinj
      rw [map_zero]
      have hu : IsUnit (algebraMap B F (algebraMap R₀ B π)) :=
        IsLocalization.map_units F (⟨algebraMap R₀ B π, Algebra.mem_algebraMapSubmonoid_of_mem
          (⟨π, mem_nonZeroDivisors_of_ne_zero hπ0⟩ : nonZeroDivisors R₀)⟩ :
            Algebra.algebraMapSubmonoid B (nonZeroDivisors R₀))
      have h := congrArg (algebraMap B F) hb
      rw [map_mul, map_zero] at h
      exact hu.mul_left_eq_zero.1 h
    have hnotmin : 𝔭 ∉ minimalPrimes B := fun hmin =>
      Set.disjoint_left.1 (Ideal.disjoint_nonZeroDivisors_of_mem_minimalPrimes hmin) hπ𝔭 hπnzd
    have h𝔭1 : 1 ≤ 𝔭.height := ENat.one_le_iff_ne_zero.2 fun h => hnotmin (Ideal.height_eq_zero_iff.1 h)
    have hs1 : (Submodule.spanFinrank (maximalIdeal (Localization.AtPrime 𝔭)) : ℕ∞) ≤ 1 := by
      have h := (Nat.cast_le (α := ℕ∞)).2 hs
      exact h.trans (hsA'.trans_le hht)
    exact_mod_cast hs1.trans h𝔭1

end S_Algebra_IsUnramifiedAt_isRegularLocalRing_localization_of_ne_maximalIdeal
end P2MW

-- merged from Theorems/Thm_Algebra_IsUnramifiedAt_isRegularLocalRing_localization_of_ne_maximalIdeal.lean
section
set_option autoImplicit false

open TensorProduct

theorem Algebra.IsUnramifiedAt.isRegularLocalRing_localization_of_ne_maximalIdeal
    {R₀ : Type*} [CommRing R₀] [IsDomain R₀] [IsNoetherianRing R₀] [IsLocalRing R₀]
    (hR : ∀ (𝔯 : Ideal R₀) [𝔯.IsPrime], 𝔯 ≠ IsLocalRing.maximalIdeal R₀ →
      IsRegularLocalRing (Localization.AtPrime 𝔯))
    (hdim : ringKrullDim R₀ ≤ (2 : WithBot ℕ∞))
    (K₀ : Type*) [Field K₀] [Algebra R₀ K₀] [IsFractionRing R₀ K₀]
    {B : Type*} [CommRing B] [IsNoetherianRing B] [Algebra R₀ B] [Module.Finite R₀ B]
    (F : Type*) [CommRing F] [Algebra B F] [Algebra R₀ F] [Algebra K₀ F]
    [IsScalarTower R₀ B F] [IsScalarTower R₀ K₀ F]
    [IsLocalization (Algebra.algebraMapSubmonoid B (nonZeroDivisors R₀)) F]
    (hinj : Function.Injective (algebraMap B F)) [IsReduced F]
    (hB : ∀ (𝔭 : Ideal B) [𝔭.IsPrime], ¬ 𝔭.IsMaximal → Algebra.IsUnramifiedAt R₀ 𝔭) :
    ∀ (𝔭 : Ideal B) [𝔭.IsPrime], ¬ 𝔭.IsMaximal → IsRegularLocalRing (Localization.AtPrime 𝔭) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsUnramifiedAt_isRegularLocalRing_localization_of_ne_maximalIdeal.solution

end
