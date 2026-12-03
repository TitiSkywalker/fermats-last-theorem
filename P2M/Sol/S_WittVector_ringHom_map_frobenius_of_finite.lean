import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.Teichmuller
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Identities
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_ringHom_map_frobenius_of_finite

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace R4WittRigid

open WittVector

universe u v

variable {p : ℕ} [Fact p.Prime]

section Separated

variable {R : Type u} [CommRing R] [CharP R p]

theorem eq_zero_of_forall_pow_dvd (x : WittVector p R) (h : ∀ N : ℕ, ((p : WittVector p R) ^ N) ∣ x) : x = 0 := by
  ext i
  obtain ⟨y, hy⟩ := h (i + 1)
  rw [hy, mul_comm, WittVector.mul_pow_charP_coeff_zero y (Nat.lt_succ_self i), WittVector.zero_coeff]

theorem sub_coeff_zero (x y : WittVector p R) : (x - y).coeff 0 = x.coeff 0 - y.coeff 0 := by
  have h := WittVector.add_coeff_zero (x - y) y
  rw [sub_add_cancel] at h
  rw [h, add_sub_cancel_right]

theorem pow_coeff_zero (x : WittVector p R) (n : ℕ) : (x ^ n).coeff 0 = x.coeff 0 ^ n := by
  induction n with
  | zero => rw [pow_zero, pow_zero, WittVector.one_coeff_zero]
  | succ n ih => rw [pow_succ, pow_succ, WittVector.mul_coeff_zero, ih]

variable [PerfectRing R p]

theorem exists_eq_p_mul_of_coeff_zero (y : WittVector p R) (hy : y.coeff 0 = 0) :
    ∃ z : WittVector p R, y = (p : WittVector p R) * z := by
  have hV : y = verschiebung (y.shift 1) := by
    have := WittVector.eq_iterate_verschiebung (x := y) (n := 1) (fun i hi => by
      have : i = 0 := by omega
      subst this; exact hy)
    simpa using this
  obtain ⟨z, hz⟩ := (WittVector.frobenius_bijective p R).2 (y.shift 1)
  refine ⟨z, ?_⟩
  rw [hV, ← hz, WittVector.verschiebung_frobenius, mul_comm]

theorem exists_eq_teichmuller_add (x : WittVector p R) :
    ∃ z : WittVector p R, x = teichmuller p (x.coeff 0) + (p : WittVector p R) * z := by
  obtain ⟨z, hz⟩ := exists_eq_p_mul_of_coeff_zero (x - teichmuller p (x.coeff 0))
    (by rw [sub_coeff_zero, WittVector.teichmuller_coeff_zero, sub_self])
  exact ⟨z, by rw [← hz, add_sub_cancel]⟩

theorem exists_mem_closure_add_pow_mul (N : ℕ) (x : WittVector p R) :
    ∃ y ∈ Subring.closure (Set.range (teichmuller p : R → WittVector p R)), ∃ z : WittVector p R,
      x = y + (p : WittVector p R) ^ N * z := by
  induction N generalizing x with
  | zero => exact ⟨0, Subring.zero_mem _, x, by simp⟩
  | succ N ih =>
      obtain ⟨x', hx'⟩ := exists_eq_teichmuller_add x
      obtain ⟨y, hy, z, hz⟩ := ih x'
      refine ⟨teichmuller p (x.coeff 0) + (p : WittVector p R) * y, ?_, z, ?_⟩
      · exact Subring.add_mem _ (Subring.subset_closure ⟨_, rfl⟩)
          (Subring.mul_mem _ (natCast_mem _ p) hy)
      · calc x = teichmuller p (x.coeff 0) + (p : WittVector p R) * x' := hx'
          _ = _ := by rw [hz]; ring

end Separated

section Teich

variable {F : Type u} [Field F] [Finite F] [CharP F p]
variable {k : Type v} [CommRing k] [CharP k p] [PerfectRing k p]

theorem apply_teichmuller_eq (ι : WittVector p F →+* WittVector p k) (z : F) :
    ι (teichmuller p z) = teichmuller p ((ι (teichmuller p z)).coeff 0) := by
  classical
  letI : Fintype F := Fintype.ofFinite F
  obtain ⟨d, -, hcard⟩ := FiniteField.card F p
  set q : ℕ := Fintype.card F with hq
  set w : WittVector p k := ι (teichmuller p z) with hw
  set w₀ : k := w.coeff 0 with hw₀

  have hwq : w ^ q = w := by
    rw [hw, ← map_pow, ← map_pow, FiniteField.pow_card]
  have hw₀q : w₀ ^ q = w₀ := by rw [hw₀, ← pow_coeff_zero, hwq]
  have hwqn : ∀ n : ℕ, w ^ q ^ n = w := by
    intro n
    induction n with
    | zero => rw [pow_zero, pow_one]
    | succ n ih => rw [pow_succ, pow_mul, ih, hwq]
  have hw₀qn : ∀ n : ℕ, w₀ ^ q ^ n = w₀ := by
    intro n
    induction n with
    | zero => rw [pow_zero, pow_one]
    | succ n ih => rw [pow_succ, pow_mul, ih, hw₀q]

  have hdvd : (p : WittVector p k) ∣ w - teichmuller p w₀ := by
    obtain ⟨y, hy⟩ := exists_eq_p_mul_of_coeff_zero (w - teichmuller p w₀)
      (by rw [sub_coeff_zero, WittVector.teichmuller_coeff_zero, sub_self])
    exact ⟨y, hy⟩

  have hdvdn : ∀ n : ℕ, (p : WittVector p k) ^ ((d : ℕ) * n + 1) ∣ w - teichmuller p w₀ := by
    intro n
    have h := dvd_sub_pow_of_dvd_sub hdvd ((d : ℕ) * n)
    rwa [pow_mul, ← hcard, hwqn, ← map_pow, hw₀qn] at h

  have hzero : w - teichmuller p w₀ = 0 := by
    apply eq_zero_of_forall_pow_dvd
    intro N
    refine (pow_dvd_pow _ ?_).trans (hdvdn N)
    have : (1 : ℕ) ≤ d := d.pos
    nlinarith
  exact (sub_eq_zero.1 hzero)

theorem apply_frobenius_teichmuller (ι : WittVector p F →+* WittVector p k) (z : F) :
    ι (frobenius (teichmuller p z)) = frobenius (ι (teichmuller p z)) := by
  have hF : frobenius (teichmuller p z) = teichmuller p z ^ p := by
    rw [WittVector.frobenius_eq_map_frobenius, WittVector.map_teichmuller, frobenius_def, map_pow]
  have hk : ∀ c : k, frobenius (teichmuller p c) = teichmuller p c ^ p := by
    intro c
    rw [WittVector.frobenius_eq_map_frobenius, WittVector.map_teichmuller, frobenius_def, map_pow]
  rw [hF, map_pow, apply_teichmuller_eq ι z, hk]

theorem main (ι : WittVector p F →+* WittVector p k) (x : WittVector p F) :
    ι (frobenius x) = frobenius (ι x) := by
  set f : WittVector p F →+* WittVector p k := ι.comp frobenius with hf
  set g : WittVector p F →+* WittVector p k := (frobenius : WittVector p k →+* WittVector p k).comp ι with hg
  have hfg : Set.EqOn f g (Set.range (teichmuller p : F → WittVector p F)) := by
    rintro _ ⟨z, rfl⟩
    exact apply_frobenius_teichmuller ι z
  have hcl := RingHom.eqOn_set_closure hfg
  suffices h : f x - g x = 0 by
    have := sub_eq_zero.1 h
    simpa [hf, hg] using this
  apply eq_zero_of_forall_pow_dvd
  intro N
  obtain ⟨y, hy, z, hz⟩ := exists_mem_closure_add_pow_mul N x
  refine ⟨f z - g z, ?_⟩
  rw [hz, map_add, map_add, hcl hy, map_mul, map_mul, map_pow, map_pow, map_natCast, map_natCast]
  ring

end Teich

end R4WittRigid

universe u v in

theorem solution
    (p : ℕ) [Fact p.Prime] {F : Type u} [Field F] [Finite F] [CharP F p]
    {k : Type v} [CommRing k] [CharP k p] [PerfectRing k p]
    (ι : WittVector p F →+* WittVector p k) (x : WittVector p F) :
    ι (WittVector.frobenius x) = WittVector.frobenius (ι x) :=
  R4WittRigid.main ι x

end S_WittVector_ringHom_map_frobenius_of_finite
end P2MW

-- merged from Theorems/Thm_WittVector_ringHom_map_frobenius_of_finite.lean
section
set_option autoImplicit false

universe u v

theorem WittVector.ringHom_map_frobenius_of_finite
    (p : ℕ) [Fact p.Prime] {F : Type u} [Field F] [Finite F] [CharP F p]
    {k : Type v} [CommRing k] [CharP k p] [PerfectRing k p]
    (ι : WittVector p F →+* WittVector p k) (x : WittVector p F) :
    ι (WittVector.frobenius x) = WittVector.frobenius (ι x) := by p2m_exact_reverting @_root_.P2MW.S_WittVector_ringHom_map_frobenius_of_finite.solution

end
