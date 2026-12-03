import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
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
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_exists_forall_pow_pow_eq_algebraMap_counit_of_isLocalRing_zmodp

set_option autoImplicit false

theorem solution
    (p : ℕ) [Fact p.Prime]
    (B : Type) [CommRing B] [HopfAlgebra (ZMod p) B] [Module.Finite (ZMod p) B]
    (hB : IsLocalRing B) :
    ∃ N : ℕ, 0 < N ∧ ∀ x : B, x ^ p ^ N = algebraMap (ZMod p) B (Coalgebra.counit (R := ZMod p) x) := by
  classical
  haveI := hB
  haveI : Nontrivial B := (Bialgebra.counitAlgHom (ZMod p) B : B →+* ZMod p).domain_nontrivial
  haveI : CharP B p := charP_of_injective_algebraMap (algebraMap (ZMod p) B).injective p
  haveI : IsArtinianRing B := isArtinian_of_tower (ZMod p) inferInstance

  have hJ : IsNilpotent (IsLocalRing.maximalIdeal B) := by
    rw [← IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top]
    exact IsArtinianRing.isNilpotent_jacobson_bot
  obtain ⟨m, hm⟩ := hJ

  have hp2 : 2 ≤ p := (Fact.out : p.Prime).two_le
  refine ⟨m + 1, Nat.succ_pos m, fun x => ?_⟩
  have hle : m ≤ p ^ (m + 1) := by
    calc m ≤ 2 ^ m := Nat.le_of_lt Nat.lt_two_pow_self
      _ ≤ p ^ m := Nat.pow_le_pow_left hp2 m
      _ ≤ p ^ (m + 1) := Nat.pow_le_pow_right (Fact.out : p.Prime).pos (Nat.le_succ m)
  have hzmod : ∀ (k : ℕ) (a : ZMod p), a ^ p ^ k = a := by
    intro k
    induction k with
    | zero => intro a; simp
    | succ k ih => intro a; rw [pow_succ, pow_mul, ih, ZMod.pow_card]
  set c := algebraMap (ZMod p) B (Coalgebra.counit (R := ZMod p) x) with hc
  set n := x - c with hn
  have hnm : n ∈ IsLocalRing.maximalIdeal B := by
    have hker : n ∈ RingHom.ker (Bialgebra.counitAlgHom (ZMod p) B) := by
      rw [RingHom.mem_ker, hn, map_sub]
      show Coalgebra.counit (R := ZMod p) x - Bialgebra.counitAlgHom (ZMod p) B (algebraMap (ZMod p) B _) = 0
      rw [AlgHom.commutes]; exact sub_self _
    exact IsLocalRing.le_maximalIdeal (RingHom.ker_ne_top _) hker
  have hn0 : n ^ p ^ (m + 1) = 0 := by
    have hnm' : n ^ m = 0 := by
      have : n ^ m ∈ (IsLocalRing.maximalIdeal B) ^ m := Ideal.pow_mem_pow hnm m
      rw [hm] at this
      exact Ideal.mem_bot.mp this
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
    rw [hd, pow_add, hnm', zero_mul]
  have hcq : c ^ p ^ (m + 1) = c := by rw [hc, ← map_pow, hzmod]
  calc x ^ p ^ (m + 1) = (c + n) ^ p ^ (m + 1) := by rw [hn, add_sub_cancel]
    _ = c ^ p ^ (m + 1) + n ^ p ^ (m + 1) := add_pow_char_pow c n p (m + 1)
    _ = c := by rw [hcq, hn0, add_zero]

end S_HopfAlgebra_exists_forall_pow_pow_eq_algebraMap_counit_of_isLocalRing_zmodp
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_forall_pow_pow_eq_algebraMap_counit_of_isLocalRing_zmodp.lean
section
set_option autoImplicit false

theorem HopfAlgebra.exists_forall_pow_pow_eq_algebraMap_counit_of_isLocalRing_zmodp
    (p : ℕ) [Fact p.Prime]
    (B : Type) [CommRing B] [HopfAlgebra (ZMod p) B] [Module.Finite (ZMod p) B]
    (hB : IsLocalRing B) :
    ∃ N : ℕ, 0 < N ∧ ∀ x : B, x ^ p ^ N = algebraMap (ZMod p) B (Coalgebra.counit (R := ZMod p) x) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_forall_pow_pow_eq_algebraMap_counit_of_isLocalRing_zmodp.solution

end
