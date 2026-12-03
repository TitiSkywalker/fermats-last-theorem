import Mathlib.GroupTheory.SpecificGroups.Cyclic
import P2M.Util
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_IsAddCyclic_of_card_torsion_le_of_exponent_dvd_pow

private lemma torsion_card_step {G : Type*} [AddCommGroup G] [Finite G] (p k : ℕ)
    (hsocle : Nat.card {x : G // p • x = 0} ≤ p)
    (ih : Nat.card {x : G // p ^ k • x = 0} ≤ p ^ k) :
    Nat.card {x : G // p ^ (k + 1) • x = 0} ≤ p ^ (k + 1) := by

  let K : AddSubgroup G := (nsmulAddMonoidHom (α := G) (p ^ (k + 1))).ker
  let φ : K →+ G := (nsmulAddMonoidHom (α := G) (p ^ k)).domRestrict K
  have hKmem : ∀ x : G, x ∈ K ↔ p ^ (k + 1) • x = 0 := fun x => AddMonoidHom.mem_ker
  have hφapp : ∀ x : K, φ x = p ^ k • (x : G) := fun x => rfl
  have key : Nat.card K = Nat.card φ.range * Nat.card φ.ker := by
    rw [AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup φ.ker,
      Nat.card_congr (QuotientAddGroup.quotientKerEquivRange φ).toEquiv]
  have hrange : Nat.card φ.range ≤ p := by
    have hmap : ∀ y : φ.range, p • (y : G) = 0 := by
      rintro ⟨y, hy⟩
      obtain ⟨x, rfl⟩ := AddMonoidHom.mem_range.mp hy
      show p • φ x = 0
      rw [hφapp x, ← mul_nsmul', ← pow_succ']
      exact (hKmem (x : G)).mp x.2
    exact le_trans
      (Nat.card_le_card_of_injective (fun y => ⟨(y : G), hmap y⟩)
        (fun a b hab => by
          have h1 := Subtype.ext_iff.mp hab
          exact Subtype.ext h1)) hsocle
  have hker : Nat.card φ.ker ≤ p ^ k := by
    have hmem : ∀ y : φ.ker, p ^ k • ((y : K) : G) = 0 := by
      rintro ⟨y, hy⟩
      have h0 : φ y = 0 := AddMonoidHom.mem_ker.mp hy
      rw [hφapp y] at h0
      exact h0
    exact le_trans
      (Nat.card_le_card_of_injective (fun y => ⟨((y : K) : G), hmem y⟩)
        (fun a b hab => by
          have h1 := Subtype.ext_iff.mp hab
          exact Subtype.ext (Subtype.ext h1))) ih
  calc Nat.card {x : G // p ^ (k + 1) • x = 0}
      = Nat.card K := Nat.card_congr (Equiv.subtypeEquivRight fun x => (hKmem x).symm)
    _ = Nat.card φ.range * Nat.card φ.ker := key
    _ ≤ p * p ^ k := Nat.mul_le_mul hrange hker
    _ = p ^ (k + 1) := (pow_succ' p k).symm

private lemma nsmul_torsion_card_le {G : Type*} [AddCommGroup G] [Finite G] {p : ℕ}
    (hp : p.Prime) {m : ℕ} (hexp : ∀ x : G, p ^ m • x = 0)
    (hsocle : Nat.card {x : G // p • x = 0} ≤ p) {n : ℕ} (hn : 0 < n) :
    Nat.card {x : G // n • x = 0} ≤ n := by
  have tower : ∀ k : ℕ, Nat.card {x : G // p ^ k • x = 0} ≤ p ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => exact torsion_card_step p k hsocle ih
  obtain ⟨j, hjm, hdj⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right n (p ^ m))
  have hpj_dvd_n : p ^ j ∣ n := hdj ▸ Nat.gcd_dvd_left n (p ^ m)
  have hiff : ∀ x : G, n • x = 0 ↔ p ^ j • x = 0 := by
    intro x
    constructor
    · intro hx
      exact addOrderOf_dvd_iff_nsmul_eq_zero.mp
        (hdj ▸ Nat.dvd_gcd (addOrderOf_dvd_of_nsmul_eq_zero hx)
          (addOrderOf_dvd_of_nsmul_eq_zero (hexp x)))
    · intro hx
      exact addOrderOf_dvd_iff_nsmul_eq_zero.mp
        ((addOrderOf_dvd_of_nsmul_eq_zero hx).trans hpj_dvd_n)
  calc Nat.card {x : G // n • x = 0}
      = Nat.card {x : G // p ^ j • x = 0} := Nat.card_congr (Equiv.subtypeEquivRight hiff)
    _ ≤ p ^ j := tower j
    _ ≤ n := Nat.le_of_dvd hn hpj_dvd_n

theorem solution
    {G : Type*} [AddCommGroup G] [Finite G] {p : ℕ} (hp : p.Prime) (m : ℕ)
    (hexp : ∀ x : G, p ^ m • x = 0)
    (hsocle : Nat.card {x : G // p • x = 0} ≤ p) :
    IsAddCyclic G ∧ Nat.card G ∣ p ^ m := by
  have hcyc : IsAddCyclic G := by
    cases nonempty_fintype G
    classical
    refine isAddCyclic_of_card_nsmul_eq_zero_le fun n hn => ?_
    have h := nsmul_torsion_card_le hp hexp hsocle hn
    rwa [Nat.card_eq_fintype_card, Fintype.card_subtype] at h
  refine ⟨hcyc, ?_⟩
  have : IsAddCyclic G := hcyc
  rw [← IsAddCyclic.exponent_eq_card]
  exact AddMonoid.exponent_dvd_of_forall_nsmul_eq_zero hexp

end S_IsAddCyclic_of_card_torsion_le_of_exponent_dvd_pow
end P2MW

-- merged from Theorems/Thm_IsAddCyclic_of_card_torsion_le_of_exponent_dvd_pow.lean
section
theorem IsAddCyclic.of_card_torsion_le_of_exponent_dvd_pow
    {G : Type*} [AddCommGroup G] [Finite G] {p : ℕ} (hp : p.Prime) (m : ℕ)
    (hexp : ∀ x : G, p ^ m • x = 0)
    (hsocle : Nat.card {x : G // p • x = 0} ≤ p) :
    IsAddCyclic G ∧ Nat.card G ∣ p ^ m := by p2m_exact_reverting @_root_.P2MW.S_IsAddCyclic_of_card_torsion_le_of_exponent_dvd_pow.solution

end
