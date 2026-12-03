import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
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
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subgroup_nonempty_quotient_zpowers_mulEquiv_of_forall_apply_mem_iff

set_option autoImplicit false

theorem solution
    {U G : Type*} [CommGroup U] [Group G] [Finite U]
    (Ψ : U →* G) (hΨ : Function.Surjective Ψ)
    (c : U) (hc : Ψ c = 1) (hcard : Nat.card G = (Subgroup.zpowers c).index)
    (H : Subgroup U) (hcH : c ∈ H) (I : Subgroup G) (hI : ∀ u : U, Ψ u ∈ I ↔ u ∈ H) :
    Nonempty (↥H ⧸ Subgroup.zpowers (⟨c, hcH⟩ : ↥H) ≃* ↥I) := by
  classical

  have hle : Subgroup.zpowers c ≤ Ψ.ker := by
    rw [Subgroup.zpowers_le, MonoidHom.mem_ker]
    exact hc
  have hidx : Ψ.ker.index = (Subgroup.zpowers c).index := by
    rw [← hcard, Subgroup.index_ker, MonoidHom.range_eq_top.mpr hΨ, Subgroup.card_top]
  have hker : Ψ.ker = Subgroup.zpowers c := by
    symm
    apply Subgroup.eq_of_le_of_card_ge hle
    have h1 := Ψ.ker.card_mul_index
    have h2 := (Subgroup.zpowers c).card_mul_index
    have hne : (Subgroup.zpowers c).index ≠ 0 := Subgroup.index_ne_zero_of_finite
    rw [hidx] at h1
    have : Nat.card ↥Ψ.ker = Nat.card ↥(Subgroup.zpowers c) :=
      Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hne) (h1.trans h2.symm)
    exact this.le

  let ψH : ↥H →* ↥I := (Ψ.domRestrict H).codRestrict I (fun h => (hI h).mpr h.2)
  have hψH : ∀ h : ↥H, ((ψH h : ↥I) : G) = Ψ (h : U) := fun _ => rfl
  have hsurj : Function.Surjective ψH := by
    intro i
    obtain ⟨u, hu⟩ := hΨ (i : G)
    have huH : u ∈ H := (hI u).mp (by rw [hu]; exact i.2)
    exact ⟨⟨u, huH⟩, Subtype.ext (by rw [hψH]; exact hu)⟩
  have hkerH : ψH.ker = Subgroup.zpowers (⟨c, hcH⟩ : ↥H) := by
    ext x
    rw [MonoidHom.mem_ker, Subgroup.mem_zpowers_iff]
    constructor
    · intro hx
      have hxU : (x : U) ∈ Ψ.ker := by
        rw [MonoidHom.mem_ker, ← hψH, hx]; rfl
      rw [hker, Subgroup.mem_zpowers_iff] at hxU
      obtain ⟨k, hk⟩ := hxU
      exact ⟨k, Subtype.ext (by rw [SubgroupClass.coe_zpow]; exact hk)⟩
    · rintro ⟨k, hk⟩
      apply Subtype.ext
      rw [hψH]
      have : ((⟨c, hcH⟩ : ↥H) ^ k : ↥H) = x := hk
      rw [← this, SubgroupClass.coe_zpow, map_zpow, hc, one_zpow]
      rfl
  exact ⟨(QuotientGroup.quotientMulEquivOfEq hkerH.symm).trans
    (QuotientGroup.quotientKerEquivOfSurjective ψH hsurj)⟩

end S_Subgroup_nonempty_quotient_zpowers_mulEquiv_of_forall_apply_mem_iff
end P2MW

-- merged from Theorems/Thm_Subgroup_nonempty_quotient_zpowers_mulEquiv_of_forall_apply_mem_iff.lean
section
set_option autoImplicit false

theorem Subgroup.nonempty_quotient_zpowers_mulEquiv_of_forall_apply_mem_iff
    {U G : Type*} [CommGroup U] [Group G] [Finite U]
    (Ψ : U →* G) (hΨ : Function.Surjective Ψ)
    (c : U) (hc : Ψ c = 1) (hcard : Nat.card G = (Subgroup.zpowers c).index)
    (H : Subgroup U) (hcH : c ∈ H) (I : Subgroup G) (hI : ∀ u : U, Ψ u ∈ I ↔ u ∈ H) :
    Nonempty (↥H ⧸ Subgroup.zpowers (⟨c, hcH⟩ : ↥H) ≃* ↥I) := by p2m_exact_reverting @_root_.P2MW.S_Subgroup_nonempty_quotient_zpowers_mulEquiv_of_forall_apply_mem_iff.solution

end
