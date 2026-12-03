import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Submodule_exists_smul_eq_self_and_smul_mem_torsionBySet_of_torsionBySet_pow_succ_eq

set_option autoImplicit false

namespace IdemAux

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

theorem mem_torsionBySet_ideal_iff (J : Ideal R) (x : M) :
    x ∈ Submodule.torsionBySet R M (J : Set R) ↔ ∀ a ∈ J, a • x = 0 := by
  rw [Submodule.mem_torsionBySet_iff, Subtype.forall]
  rfl

theorem torsionBySet_pow_add_eq (I : Ideal R) (N : ℕ)
    (hN : Submodule.torsionBySet R M (↑(I ^ (N + 1)) : Set R) = Submodule.torsionBySet R M (↑(I ^ N) : Set R))
    (k : ℕ) :
    Submodule.torsionBySet R M (↑(I ^ (N + k)) : Set R) = Submodule.torsionBySet R M (↑(I ^ N) : Set R) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    apply le_antisymm
    ·
      intro x hx
      rw [← hN]
      rw [mem_torsionBySet_ideal_iff] at hx ⊢
      have hax : ∀ a ∈ I, a • x ∈ Submodule.torsionBySet R M (↑(I ^ N) : Set R) := by
        intro a ha
        rw [← ih, mem_torsionBySet_ideal_iff]
        intro b hb
        rw [smul_smul]
        exact hx _ (by rw [← add_assoc, pow_succ]; exact Ideal.mul_mem_mul hb ha)
      intro c hc
      rw [pow_succ] at hc
      refine Submodule.mul_induction_on hc (fun b hb a ha => ?_) (fun y z hy hz => by rw [add_smul, hy, hz, add_zero])
      rw [mul_smul]
      exact (mem_torsionBySet_ideal_iff _ _).1 (hax a ha) b hb
    · exact Submodule.torsionBySet_le_torsionBySet_of_subset fun a ha =>
        Ideal.pow_le_pow_right (Nat.le_add_right N (k + 1)) ha

end IdemAux

theorem solution
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Finite M]
    (I : Ideal R) (N : ℕ)
    (hN : Submodule.torsionBySet R M (↑(I ^ (N + 1)) : Set R) = Submodule.torsionBySet R M (↑(I ^ N) : Set R)) :
    ∃ t : R, (∀ v ∈ Submodule.torsionBySet R M (↑(I ^ N) : Set R), t • v = v) ∧
      ∀ m : M, t • m ∈ Submodule.torsionBySet R M (↑(I ^ N) : Set R) := by
  classical

  haveI : IsArtinian R M := isArtinian_of_finite
  let f : ℕ →o (Submodule R M)ᵒᵈ :=
    ⟨fun k => OrderDual.toDual ((I ^ k) • (⊤ : Submodule R M)), fun k l hkl =>
      OrderDual.toDual_le_toDual.2 (Submodule.smul_mono_left (Ideal.pow_le_pow_right hkl))⟩
  obtain ⟨n₀, hn₀⟩ := IsArtinian.monotone_stabilizes f
  set n := max n₀ N + 1 with hn
  have hnN : N ≤ n := (le_max_right n₀ N).trans (Nat.le_succ _)
  have hn1 : 1 ≤ n := Nat.succ_le_succ (Nat.zero_le _)
  set M' : Submodule R M := (I ^ n) • ⊤ with hM'
  have hstab : (I ^ (n + 1)) • (⊤ : Submodule R M) = M' := by
    have h1 := hn₀ (n + 1) ((le_max_left n₀ N).trans (Nat.le_succ _) |>.trans (Nat.le_succ _))
    have h2 := hn₀ n ((le_max_left n₀ N).trans (Nat.le_succ _))
    exact (OrderDual.toDual.injective (h1.symm.trans h2) : _)

  have hfg : M'.FG := ⟨(M' : Set M).toFinite.toFinset, by rw [Set.Finite.coe_toFinset, Submodule.span_eq]⟩
  have hle : M' ≤ I • M' := by
    rw [hM', ← Submodule.mul_smul, ← pow_succ', hstab]
  obtain ⟨r, hrI, hr⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul I M' hfg hle

  set u := r ^ n with hu
  have huM' : ∀ x ∈ M', u • x = 0 := by
    intro x hx
    obtain ⟨k, hk⟩ : ∃ k, n = k + 1 := ⟨n - 1, (Nat.sub_add_cancel hn1).symm⟩
    rw [hu, hk, pow_succ, mul_smul, hr x hx, smul_zero]
  have hcI : 1 - u ∈ I := by
    have h1 : Ideal.Quotient.mk I r = Ideal.Quotient.mk I 1 := (Ideal.Quotient.eq).2 hrI
    rw [map_one] at h1
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, map_one, hu, map_pow, h1, one_pow, sub_self]
  obtain ⟨q, hq⟩ : u ∣ 1 - (1 - u) ^ n := by
    have := one_sub_dvd_one_sub_pow (1 - u) n
    rwa [sub_sub_cancel] at this

  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hnN
  have hNn : Submodule.torsionBySet R M (↑(I ^ n) : Set R) = Submodule.torsionBySet R M (↑(I ^ N) : Set R) := by
    rw [hk]; exact IdemAux.torsionBySet_pow_add_eq I N hN k

  have key : ∀ y : M, u • y ∈ Submodule.torsionBySet R M (↑(I ^ N) : Set R) := by
    intro y
    rw [← hNn, IdemAux.mem_torsionBySet_ideal_iff]
    intro b hb
    rw [smul_comm]
    exact huM' _ (Submodule.smul_mem_smul hb Submodule.mem_top)
  refine ⟨1 - (1 - u) ^ n, fun v hv => ?_, fun m => ?_⟩
  · have hv' : v ∈ Submodule.torsionBySet R M (↑(I ^ n) : Set R) := hNn ▸ hv
    rw [sub_smul, one_smul, sub_eq_self]
    exact (IdemAux.mem_torsionBySet_ideal_iff _ _).1 hv' _ (Ideal.pow_mem_pow hcI n)
  · rw [hq, mul_smul]
    exact key (q • m)

end S_Submodule_exists_smul_eq_self_and_smul_mem_torsionBySet_of_torsionBySet_pow_succ_eq
end P2MW

-- merged from Theorems/Thm_Submodule_exists_smul_eq_self_and_smul_mem_torsionBySet_of_torsionBySet_pow_succ_eq.lean
section
set_option autoImplicit false

theorem Submodule.exists_smul_eq_self_and_smul_mem_torsionBySet_of_torsionBySet_pow_succ_eq
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Finite M]
    (I : Ideal R) (N : ℕ)
    (hN : Submodule.torsionBySet R M (↑(I ^ (N + 1)) : Set R) = Submodule.torsionBySet R M (↑(I ^ N) : Set R)) :
    ∃ t : R, (∀ v ∈ Submodule.torsionBySet R M (↑(I ^ N) : Set R), t • v = v) ∧
      ∀ m : M, t • m ∈ Submodule.torsionBySet R M (↑(I ^ N) : Set R) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_exists_smul_eq_self_and_smul_mem_torsionBySet_of_torsionBySet_pow_succ_eq.solution

end
