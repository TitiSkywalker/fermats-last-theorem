import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Deformation_exists_module_forall_exists_intCast_smul_eq_of_pow_smul_eq_zero

universe u v

namespace WEK0

variable {𝓞 : Type u} [CommRing 𝓞] {p : ℕ} [Fact p.Prime]

private lemma exists_sub_intCast_mem_span [Algebra 𝓞 (ZMod p)]
    (hker : RingHom.ker (algebraMap 𝓞 (ZMod p)) = Ideal.span {(p : 𝓞)}) (a : 𝓞) :
    ∃ m : ℤ, a - (m : 𝓞) ∈ Ideal.span {(p : 𝓞)} := by
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  refine ⟨((algebraMap 𝓞 (ZMod p) a).val : ℤ), ?_⟩
  rw [← hker, RingHom.mem_ker, map_sub, map_intCast, Int.cast_natCast, ZMod.natCast_zmod_val,
    sub_self]

private lemma exists_sub_intCast_mem_span_pow [Algebra 𝓞 (ZMod p)]
    (hker : RingHom.ker (algebraMap 𝓞 (ZMod p)) = Ideal.span {(p : 𝓞)}) (k : ℕ) (a : 𝓞) :
    ∃ m : ℤ, a - (m : 𝓞) ∈ Ideal.span {((p : 𝓞) ^ k)} := by
  induction k generalizing a with
  | zero => exact ⟨0, by simp⟩
  | succ k ih =>
    obtain ⟨m, hm⟩ := ih a
    obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.mp hm
    obtain ⟨m', hm'⟩ := exists_sub_intCast_mem_span hker b
    obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.mp hm'
    refine ⟨m + (p : ℤ) ^ k * m', Ideal.mem_span_singleton'.mpr ⟨c, ?_⟩⟩
    push_cast
    linear_combination (p : 𝓞) ^ k * hc + hb

private lemma pow_dvd_of_pow_dvd_intCast [Algebra 𝓞 (ZMod p)] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    (hker : RingHom.ker (algebraMap 𝓞 (ZMod p)) = Ideal.span {(p : 𝓞)}) :
    ∀ (k : ℕ) (d : ℤ), (p : 𝓞) ^ k ∣ (d : 𝓞) → (p : ℤ) ^ k ∣ d := by
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  intro k
  induction k with
  | zero => intro d _; simp
  | succ k ih =>
    intro d hd
    have hk : (p : 𝓞) ^ k ∣ (d : 𝓞) := (pow_dvd_pow (p : 𝓞) (Nat.le_succ k)).trans hd
    obtain ⟨d', rfl⟩ := ih d hk
    obtain ⟨c, hc⟩ := hd
    push_cast at hc
    have h0 : ((d' : 𝓞) - p * c) * (p : 𝓞) ^ k = 0 := by linear_combination hc
    have h1 : (d' : 𝓞) - p * c = 0 := (mul_right_mem_nonZeroDivisors_eq_zero_iff (pow_mem hp k)).mp h0
    have h2 : (d' : 𝓞) ∈ RingHom.ker (algebraMap 𝓞 (ZMod p)) := by
      rw [hker, Ideal.mem_span_singleton']
      exact ⟨c, by linear_combination -h1⟩
    rw [RingHom.mem_ker, map_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd] at h2
    rw [pow_succ]
    exact mul_dvd_mul_left _ h2

private lemma zsmul_eq_zsmul_of_sub_mem [Algebra 𝓞 (ZMod p)] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    (hker : RingHom.ker (algebraMap 𝓞 (ZMod p)) = Ideal.span {(p : 𝓞)})
    {M : Type v} [AddCommGroup M] {n : ℕ} (hM : ∀ x : M, (p ^ n : ℤ) • x = 0)
    {m m' : ℤ} (h : (m : 𝓞) - (m' : 𝓞) ∈ Ideal.span {((p : 𝓞) ^ n)}) (x : M) :
    m • x = m' • x := by
  have hd : (p : 𝓞) ^ n ∣ ((m - m' : ℤ) : 𝓞) := by
    push_cast
    exact Ideal.mem_span_singleton.mp h
  obtain ⟨t, ht⟩ := pow_dvd_of_pow_dvd_intCast hp hker n (m - m') hd
  have hx : ((p : ℤ) ^ n) • x = 0 := by exact_mod_cast hM x
  have h0 : (m - m') • x = 0 := by
    rw [ht, mul_comm, mul_smul, hx, smul_zero]
  rwa [sub_smul, sub_eq_zero] at h0

end WEK0

open WEK0 in
theorem solution
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    [Algebra 𝓞 (ZMod p)] (hker : RingHom.ker (algebraMap 𝓞 (ZMod p)) = Ideal.span {(p : 𝓞)})
    (M : Type v) [AddCommGroup M] (n : ℕ) (hM : ∀ x : M, (p ^ n : ℤ) • x = 0) :
    ∃ inst : Module 𝓞 M,
      (∀ (m : ℤ) (x : M), @HSMul.hSMul 𝓞 M M (@instHSMul 𝓞 M inst.toSMul) (m : 𝓞) x = m • x) ∧
      (∀ a : 𝓞, ∃ m : ℤ, ∀ x : M, @HSMul.hSMul 𝓞 M M (@instHSMul 𝓞 M inst.toSMul) a x = m • x) := by
  classical
  choose lift hlift using fun a : 𝓞 => WEK0.exists_sub_intCast_mem_span_pow hker n a
  let I : Ideal 𝓞 := Ideal.span {((p : 𝓞) ^ n)}
  have hl : ∀ a : 𝓞, a - (lift a : 𝓞) ∈ I := hlift
  have key : ∀ {m m' : ℤ}, (m : 𝓞) - (m' : 𝓞) ∈ I → ∀ x : M, m • x = m' • x :=
    fun h x => WEK0.zsmul_eq_zsmul_of_sub_mem hp hker hM h x
  letI S : SMul 𝓞 M := ⟨fun a x => lift a • x⟩
  let inst : Module 𝓞 M := Module.ofMinimalAxioms
    (fun a x y => by
      show lift a • (x + y) = lift a • x + lift a • y
      exact smul_add _ _ _)
    (fun a b x => by
      show lift (a + b) • x = lift a • x + lift b • x
      rw [← add_smul]
      refine key ?_ x
      have e : ((lift (a + b) : ℤ) : 𝓞) - ((lift a + lift b : ℤ) : 𝓞) =
          -((a + b) - lift (a + b)) + (a - lift a) + (b - lift b) := by
        push_cast; ring
      rw [e]
      exact I.add_mem (I.add_mem (I.neg_mem (hl _)) (hl a)) (hl b))
    (fun a b x => by
      show lift (a * b) • x = lift a • (lift b • x)
      rw [← mul_smul]
      refine key ?_ x
      have e : ((lift (a * b) : ℤ) : 𝓞) - ((lift a * lift b : ℤ) : 𝓞) =
          -((a * b) - lift (a * b)) + a * (b - lift b) + (lift b : 𝓞) * (a - lift a) := by
        push_cast; ring
      rw [e]
      exact I.add_mem (I.add_mem (I.neg_mem (hl _)) (I.mul_mem_left _ (hl b)))
        (I.mul_mem_left _ (hl a)))
    (fun x => by
      show lift 1 • x = x
      refine (key (m' := 1) ?_ x).trans (one_smul ℤ x)
      have e : ((lift 1 : ℤ) : 𝓞) - ((1 : ℤ) : 𝓞) = -(1 - lift 1) := by
        push_cast; ring
      rw [e]
      exact I.neg_mem (hl 1))
  refine ⟨inst, fun m x => ?_, fun a => ⟨lift a, fun x => rfl⟩⟩
  show lift (m : 𝓞) • x = m • x
  refine key ?_ x
  have e : ((lift (m : 𝓞) : ℤ) : 𝓞) - ((m : ℤ) : 𝓞) = -((m : 𝓞) - lift (m : 𝓞)) := by
    ring
  rw [e]
  exact I.neg_mem (hl _)

end S_Deformation_exists_module_forall_exists_intCast_smul_eq_of_pow_smul_eq_zero
end P2MW

-- merged from Theorems/Thm_Deformation_exists_module_forall_exists_intCast_smul_eq_of_pow_smul_eq_zero.lean
section
universe u v

theorem Deformation.exists_module_forall_exists_intCast_smul_eq_of_pow_smul_eq_zero
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    [Algebra 𝓞 (ZMod p)] (hker : RingHom.ker (algebraMap 𝓞 (ZMod p)) = Ideal.span {(p : 𝓞)})
    (M : Type v) [AddCommGroup M] (n : ℕ) (hM : ∀ x : M, (p ^ n : ℤ) • x = 0) :
    ∃ inst : Module 𝓞 M,
      (∀ (m : ℤ) (x : M), @HSMul.hSMul 𝓞 M M (@instHSMul 𝓞 M inst.toSMul) (m : 𝓞) x = m • x) ∧
      (∀ a : 𝓞, ∃ m : ℤ, ∀ x : M, @HSMul.hSMul 𝓞 M M (@instHSMul 𝓞 M inst.toSMul) a x = m • x) := by p2m_exact_reverting @_root_.P2MW.S_Deformation_exists_module_forall_exists_intCast_smul_eq_of_pow_smul_eq_zero.solution

end
