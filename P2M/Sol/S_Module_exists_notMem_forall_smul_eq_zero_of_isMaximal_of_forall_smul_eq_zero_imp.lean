import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_exists_notMem_forall_smul_eq_zero_of_isMaximal_of_forall_smul_eq_zero_imp

set_option autoImplicit false
namespace S17R2

open Submodule

theorem eq_bot_of_smul_eq_bot {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (P : Ideal R) (htors : ∀ m : M, (∀ t ∈ P, t • m = 0) → m = 0)
    (N : Submodule R M) (hN : P • N = ⊥) : N = ⊥ := by
  rw [eq_bot_iff]
  intro m hm
  rw [Submodule.mem_bot]
  apply htors
  intro t ht
  have : t • m ∈ P • N := Submodule.smul_mem_smul ht hm
  rwa [hN, Submodule.mem_bot] at this

theorem eq_bot_of_pow_smul_eq_bot {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (P : Ideal R) (htors : ∀ m : M, (∀ t ∈ P, t • m = 0) → m = 0)
    (k : ℕ) (N : Submodule R M) (hN : P ^ k • N = ⊥) : N = ⊥ := by
  induction k generalizing N with
  | zero => simpa using hN
  | succ k ih =>
    apply ih
    apply eq_bot_of_smul_eq_bot P htors
    rwa [← Submodule.mul_smul, ← pow_succ']

theorem exists_not_mem_and_forall_smul_eq_zero_of_finite_of_noTorsion
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Finite M]
    (P : Ideal R) (hP : P ≠ ⊤) (htors : ∀ m : M, (∀ t ∈ P, t • m = 0) → m = 0) :
    ∃ s : R, s ∉ P ∧ ∀ m : M, s • m = 0 := by
  classical

  let f : ℕ → Submodule R M := fun k => P ^ k • ⊤
  have hanti : ∀ k, f (k + 1) ≤ f k := fun k => by
    show P ^ (k + 1) • ⊤ ≤ P ^ k • ⊤
    rw [pow_succ', Submodule.mul_smul]
    exact Submodule.smul_le_right
  have hanti' : Antitone f := antitone_nat_of_succ_le hanti
  haveI : Finite (Submodule R M) := inferInstance
  obtain ⟨i, j, hij, hfij⟩ := Finite.exists_ne_map_eq_of_infinite f
  obtain ⟨n, hn⟩ : ∃ n, f (n + 1) = f n := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact ⟨i, le_antisymm (hanti i) (hfij ▸ hanti' (Nat.succ_le_of_lt h))⟩
    · exact ⟨j, le_antisymm (hanti j) (hfij.symm ▸ hanti' (Nat.succ_le_of_lt h))⟩

  haveI : IsNoetherian R M := inferInstance
  have hfg : (f n).FG := IsNoetherian.noetherian _
  have hle : f n ≤ P • f n := by
    show P ^ n • ⊤ ≤ P • (P ^ n • ⊤)
    rw [← Submodule.mul_smul, ← pow_succ']
    exact (hn).symm.le
  obtain ⟨r, hr1, hr⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul P (f n) hfg hle
  refine ⟨r, fun hrP => hP ?_, ?_⟩
  ·
    rw [Ideal.eq_top_iff_one]
    have : r - (r - 1) ∈ P := P.sub_mem hrP hr1
    simpa using this
  ·
    intro m
    have hbot : P ^ n • (Submodule.map (r • LinearMap.id) ⊤ : Submodule R M) = ⊥ := by
      rw [eq_bot_iff]

      have h1 : P ^ n • (Submodule.map (r • LinearMap.id) ⊤ : Submodule R M) =
          Submodule.map (r • LinearMap.id) (P ^ n • ⊤) := by
        rw [Submodule.map_smul'']
      rw [h1]
      rintro x ⟨y, hy, rfl⟩
      simp only [LinearMap.smul_apply, LinearMap.id_coe, id_eq, Submodule.mem_bot]
      exact hr y hy
    have := eq_bot_of_pow_smul_eq_bot P htors n _ hbot
    have hm : r • m ∈ (Submodule.map (r • LinearMap.id) ⊤ : Submodule R M) := ⟨m, trivial, rfl⟩
    rwa [this, Submodule.mem_bot] at hm

end S17R2

theorem solution
    {T : Type*} [CommRing T] {M : Type*} [AddCommGroup M] [Module T M] [Finite M]
    (𝔓 : Ideal T) (h𝔓 : 𝔓.IsMaximal)
    (hno : ∀ x : M, (∀ a ∈ 𝔓, a • x = 0) → x = 0) :
    ∃ s : T, s ∉ 𝔓 ∧ ∀ x : M, s • x = 0 :=
  S17R2.exists_not_mem_and_forall_smul_eq_zero_of_finite_of_noTorsion 𝔓 h𝔓.ne_top hno

end S_Module_exists_notMem_forall_smul_eq_zero_of_isMaximal_of_forall_smul_eq_zero_imp
end P2MW

-- merged from Theorems/Thm_Module_exists_notMem_forall_smul_eq_zero_of_isMaximal_of_forall_smul_eq_zero_imp.lean
section
set_option autoImplicit false

theorem Module.exists_notMem_forall_smul_eq_zero_of_isMaximal_of_forall_smul_eq_zero_imp
    {T : Type*} [CommRing T] {M : Type*} [AddCommGroup M] [Module T M] [Finite M]
    (𝔓 : Ideal T) (h𝔓 : 𝔓.IsMaximal)
    (hno : ∀ x : M, (∀ a ∈ 𝔓, a • x = 0) → x = 0) :
    ∃ s : T, s ∉ 𝔓 ∧ ∀ x : M, s • x = 0 := by p2m_exact_reverting @_root_.P2MW.S_Module_exists_notMem_forall_smul_eq_zero_of_isMaximal_of_forall_smul_eq_zero_imp.solution

end
