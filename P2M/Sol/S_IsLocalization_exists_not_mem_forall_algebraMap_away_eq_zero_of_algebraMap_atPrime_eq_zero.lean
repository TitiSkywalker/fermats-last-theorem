import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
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
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalization_exists_not_mem_forall_algebraMap_away_eq_zero_of_algebraMap_atPrime_eq_zero

set_option autoImplicit false

universe u

theorem solution
    {S : Type u} [CommRing S] [IsNoetherianRing S] (𝔭 : PrimeSpectrum S) :
    ∃ g : S, g ∉ 𝔭.asIdeal ∧ ∀ x : S, algebraMap S (Localization.AtPrime 𝔭.asIdeal) x = 0 →
      algebraMap S (Localization.Away g) x = 0 := by
  classical
  obtain ⟨s, hs⟩ := IsNoetherian.noetherian (RingHom.ker (algebraMap S (Localization.AtPrime 𝔭.asIdeal)))
  have hmem : ∀ x ∈ s, ∃ m : S, m ∉ 𝔭.asIdeal ∧ m * x = 0 := by
    intro x hx
    have hxK : x ∈ RingHom.ker (algebraMap S (Localization.AtPrime 𝔭.asIdeal)) := hs ▸ Submodule.subset_span hx
    rw [RingHom.mem_ker, IsLocalization.map_eq_zero_iff 𝔭.asIdeal.primeCompl] at hxK
    obtain ⟨m, hm⟩ := hxK
    exact ⟨m, m.2, hm⟩
  choose m hm₁ hm₂ using hmem
  have hgK : ∀ y ∈ RingHom.ker (algebraMap S (Localization.AtPrime 𝔭.asIdeal)), (∏ x ∈ s.attach, m x.1 x.2) * y = 0 := by
    intro y hy
    rw [← hs] at hy
    induction hy using Submodule.span_induction with
    | mem y hys =>
      obtain ⟨c, hc⟩ : m y hys ∣ ∏ x ∈ s.attach, m x.1 x.2 :=
        Finset.dvd_prod_of_mem (fun x : {x // x ∈ s} => m x.1 x.2) (Finset.mem_attach s ⟨y, hys⟩)
      rw [hc, mul_right_comm, hm₂ y hys, zero_mul]
    | zero => rw [mul_zero]
    | add a b _ _ ha hb => rw [mul_add, ha, hb, add_zero]
    | smul a b _ hb => rw [smul_eq_mul, mul_left_comm, hb, mul_zero]
  refine ⟨∏ x ∈ s.attach, m x.1 x.2, ?_, ?_⟩
  · have hg : (∏ x ∈ s.attach, m x.1 x.2) ∈ 𝔭.asIdeal.primeCompl :=
      Submonoid.prod_mem _ (fun x _ => (hm₁ x.1 x.2 : m x.1 x.2 ∈ 𝔭.asIdeal.primeCompl))
    exact hg
  · intro x hx
    rw [IsLocalization.map_eq_zero_iff (Submonoid.powers (∏ x ∈ s.attach, m x.1 x.2))]
    exact ⟨⟨_, Submonoid.mem_powers _⟩, hgK x hx⟩

end S_IsLocalization_exists_not_mem_forall_algebraMap_away_eq_zero_of_algebraMap_atPrime_eq_zero
end P2MW

-- merged from Theorems/Thm_IsLocalization_exists_not_mem_forall_algebraMap_away_eq_zero_of_algebraMap_atPrime_eq_zero.lean
section
set_option autoImplicit false

universe u

theorem IsLocalization.exists_not_mem_forall_algebraMap_away_eq_zero_of_algebraMap_atPrime_eq_zero
    {S : Type u} [CommRing S] [IsNoetherianRing S] (𝔭 : PrimeSpectrum S) :
    ∃ g : S, g ∉ 𝔭.asIdeal ∧ ∀ x : S, algebraMap S (Localization.AtPrime 𝔭.asIdeal) x = 0 →
      algebraMap S (Localization.Away g) x = 0 := by p2m_exact_reverting @_root_.P2MW.S_IsLocalization_exists_not_mem_forall_algebraMap_away_eq_zero_of_algebraMap_atPrime_eq_zero.solution

end
