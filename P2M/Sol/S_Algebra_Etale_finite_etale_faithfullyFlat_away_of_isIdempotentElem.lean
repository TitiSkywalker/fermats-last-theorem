import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_Etale_finite_etale_faithfullyFlat_away_of_isIdempotentElem

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {S C : Type} [CommRing S] [CommRing C] [Algebra S C] [Module.Finite S C] [Algebra.Etale S C]
    (e : C) (he : IsIdempotentElem e)
    (hsurj : ∀ 𝔮 : Ideal S, 𝔮.IsPrime → ∃ 𝔭 : Ideal C, 𝔭.IsPrime ∧ 𝔭.comap (algebraMap S C) = 𝔮 ∧ e ∉ 𝔭) :
    Module.Finite S (Localization.Away e) ∧ Algebra.Etale S (Localization.Away e) ∧
      Module.FaithfullyFlat S (Localization.Away e) := by
  classical

  have hs : Function.Surjective (algebraMap C (Localization.Away e)) :=
    IsLocalization.Away.algebraMap_surjective_of_isIdempotentElem e he
  have hfin : Module.Finite S (Localization.Away e) :=
    Module.Finite.of_surjective (IsScalarTower.toAlgHom S C (Localization.Away e)).toLinearMap hs

  have het : Algebra.Etale S (Localization.Away e) := inferInstance

  have hff : Module.FaithfullyFlat S (Localization.Away e) := by
    refine Module.FaithfullyFlat.of_comap_surjective ?_
    intro 𝔮
    obtain ⟨𝔭, h𝔭, h𝔭𝔮, he𝔭⟩ := hsurj 𝔮.asIdeal 𝔮.isPrime
    have hd : Disjoint ((Submonoid.powers e : Submonoid C) : Set C) (𝔭 : Set C) := by
      rw [Set.disjoint_left]
      rintro x ⟨n, rfl⟩ hx
      rcases n with _ | n
      · exact h𝔭.ne_top ((Ideal.eq_top_iff_one _).mpr (by simpa using hx))
      · exact he𝔭 (h𝔭.mem_of_pow_mem (n + 1) hx)
    haveI h𝔓 : (Ideal.map (algebraMap C (Localization.Away e)) 𝔭).IsPrime :=
      IsLocalization.isPrime_of_isPrime_disjoint (Submonoid.powers e) (Localization.Away e) 𝔭 h𝔭 hd
    refine ⟨⟨Ideal.map (algebraMap C (Localization.Away e)) 𝔭, h𝔓⟩, ?_⟩
    apply PrimeSpectrum.ext
    change (Ideal.map (algebraMap C (Localization.Away e)) 𝔭).comap (algebraMap S (Localization.Away e)) = 𝔮.asIdeal
    rw [IsScalarTower.algebraMap_eq S C (Localization.Away e), ← Ideal.comap_comap,
      ← Ideal.under_def C, IsLocalization.under_map_of_isPrime_disjoint (Submonoid.powers e) (Localization.Away e) h𝔭 hd, h𝔭𝔮]
  exact ⟨hfin, het, hff⟩

end S_Algebra_Etale_finite_etale_faithfullyFlat_away_of_isIdempotentElem
end P2MW

-- merged from Theorems/Thm_Algebra_Etale_finite_etale_faithfullyFlat_away_of_isIdempotentElem.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.Etale.finite_etale_faithfullyFlat_away_of_isIdempotentElem
    {S C : Type} [CommRing S] [CommRing C] [Algebra S C] [Module.Finite S C] [Algebra.Etale S C]
    (e : C) (he : IsIdempotentElem e)
    (hsurj : ∀ 𝔮 : Ideal S, 𝔮.IsPrime → ∃ 𝔭 : Ideal C, 𝔭.IsPrime ∧ 𝔭.comap (algebraMap S C) = 𝔮 ∧ e ∉ 𝔭) :
    Module.Finite S (Localization.Away e) ∧ Algebra.Etale S (Localization.Away e) ∧
      Module.FaithfullyFlat S (Localization.Away e) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_finite_etale_faithfullyFlat_away_of_isIdempotentElem.solution

end
