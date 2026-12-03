import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Adjunction.Unique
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Matrix_exists_forall_existsUnique_eq_apply_of_squarefree_of_card_eq

set_option autoImplicit false

namespace MoritaFree

open Matrix

variable {N : ℕ} [NeZero N]

theorem isAddCyclic_of_card_eq (hN : Squarefree N) (M : Type) [AddCommGroup M] [Module (ZMod N) M] [Finite M]
    (hM : Nat.card M = N) : IsAddCyclic M := by
  apply IsAddCyclic.of_exponent_eq_card
  rw [hM]
  apply Nat.dvd_antisymm
  · apply AddMonoid.exponent_dvd_of_forall_nsmul_eq_zero
    intro g
    rw [← Nat.cast_smul_eq_nsmul (ZMod N), ZMod.natCast_self, zero_smul]
  · rw [Nat.dvd_iff_prime_pow_dvd_dvd]
    intro p k hp hk
    match k with
    | 0 => simp
    | 1 =>
      rw [pow_one] at hk ⊢
      haveI := Fact.mk hp
      rw [← hM] at hk
      obtain ⟨g, hg⟩ := exists_prime_addOrderOf_dvd_card' (G := M) p hk
      rw [← hg]; exact AddMonoid.addOrder_dvd_exponent g
    | k + 2 =>
      exfalso
      have : p * p ∣ N := dvd_trans ⟨p ^ k, by ring⟩ hk
      exact hp.prime.not_unit (hN p this)

theorem exponent_eq (hN : Squarefree N) (M : Type) [AddCommGroup M] [Module (ZMod N) M] [Finite M]
    {e : ℕ} (he : e ≠ 0) (hM : Nat.card M = N ^ e) : AddMonoid.exponent M = N := by
  apply Nat.dvd_antisymm
  · apply AddMonoid.exponent_dvd_of_forall_nsmul_eq_zero
    intro g
    rw [← Nat.cast_smul_eq_nsmul (ZMod N), ZMod.natCast_self, zero_smul]
  · rw [Nat.dvd_iff_prime_pow_dvd_dvd]
    intro p k hp hk
    match k with
    | 0 => simp
    | 1 =>
      rw [pow_one] at hk ⊢
      haveI := Fact.mk hp
      have hk' : p ∣ Nat.card M := by rw [hM]; exact dvd_pow hk he
      obtain ⟨g, hg⟩ := exists_prime_addOrderOf_dvd_card' (G := M) p hk'
      rw [← hg]; exact AddMonoid.addOrder_dvd_exponent g
    | k + 2 =>
      exfalso
      have : p * p ∣ N := dvd_trans ⟨p ^ k, by ring⟩ hk
      exact hp.prime.not_unit (hN p this)

theorem span_singleton_eq_zmultiples (M : Type) [AddCommGroup M] [Module (ZMod N) M] (m : M) :
    ((Submodule.span (ZMod N) {m}) : Set M) = AddSubgroup.zmultiples m := by
  ext x
  simp only [SetLike.mem_coe, Submodule.mem_span_singleton, AddSubgroup.mem_zmultiples_iff]
  constructor
  · rintro ⟨r, rfl⟩
    refine ⟨(r.val : ℤ), ?_⟩
    calc ((r.val : ℕ) : ℤ) • m = (r.val : ℕ) • m := natCast_zsmul _ _
      _ = ((r.val : ℕ) : ZMod N) • m := (Nat.cast_smul_eq_nsmul _ _ _).symm
      _ = r • m := by rw [ZMod.natCast_zmod_val]
  · rintro ⟨k, rfl⟩
    exact ⟨(k : ZMod N), by rw [Int.cast_smul_eq_zsmul]⟩

theorem exists_pair_bijective (hN : Squarefree N) (M : Type) [AddCommGroup M] [Module (ZMod N) M] [Finite M]
    (hM : Nat.card M = N ^ 2) :
    ∃ m₁ m₂ : M, Function.Bijective (fun st : ZMod N × ZMod N => st.1 • m₁ + st.2 • m₂) := by
  classical

  have hexp := exponent_eq hN M two_ne_zero hM
  obtain ⟨m₁, hm₁⟩ := AddMonoid.exists_addOrderOf_eq_exponent (AddMonoid.ExponentExists.of_finite (G := M))
  rw [hexp] at hm₁
  set S := Submodule.span (ZMod N) {m₁} with hS
  have hScard : Nat.card ↥S = N := by
    have : Nat.card ↥S = Nat.card ↥(AddSubgroup.zmultiples m₁) :=
      Nat.card_congr (Equiv.setCongr (span_singleton_eq_zmultiples M m₁))
    rw [this, Nat.card_zmultiples, hm₁]
  haveI : Finite (M ⧸ S) := Finite.of_surjective _ (Submodule.Quotient.mk_surjective S)
  have hQ : Nat.card (M ⧸ S) = N := by
    have := Submodule.card_eq_card_quotient_mul_card S
    rw [hM, hScard, pow_two] at this
    exact (Nat.eq_of_mul_eq_mul_left (NeZero.pos N) this).symm
  obtain ⟨qb, hqb⟩ := (isAddCyclic_of_card_eq hN (M ⧸ S) hQ).exists_generator
  obtain ⟨m₂, hm₂⟩ := Submodule.Quotient.mk_surjective S qb
  refine ⟨m₁, m₂, ?_⟩

  have hsurj : Function.Surjective (fun st : ZMod N × ZMod N => st.1 • m₁ + st.2 • m₂) := by
    intro w
    obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.mp (hqb (Submodule.Quotient.mk w))
    have hmem : w - (n : ZMod N) • m₂ ∈ S := by
      rw [← Submodule.Quotient.eq, Submodule.Quotient.mk_smul, hm₂, Int.cast_smul_eq_zsmul, hn]
    rw [hS, Submodule.mem_span_singleton] at hmem
    obtain ⟨s, hs⟩ := hmem
    exact ⟨(s, (n : ZMod N)), by simp only; rw [hs, sub_add_cancel]⟩
  refine (Function.Surjective.bijective_of_nat_card_le hsurj ?_)
  rw [Nat.card_prod, Nat.card_zmod, hM, pow_two]

section Rank1

variable (V : Type) [AddCommGroup V] [Module (ZMod N) V]
  (α : Matrix (Fin 2) (Fin 2) (ZMod N) →+* Module.End (ZMod N) V)

abbrev E (i j : Fin 2) : Matrix (Fin 2) (Fin 2) (ZMod N) := Matrix.single i j 1

theorem E_mul_E_same (i j k : Fin 2) : E i j * E j k = (E i k : Matrix (Fin 2) (Fin 2) (ZMod N)) := by
  simp [E, Matrix.single_mul_single_same]

theorem E_mul_E_ne (i j k l : Fin 2) (h : j ≠ k) : E i j * E k l = (0 : Matrix (Fin 2) (Fin 2) (ZMod N)) := by
  ext a b; fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> first | exact absurd rfl h | (fin_cases a <;> fin_cases b <;> simp [Matrix.single, Matrix.mul_apply, Fin.sum_univ_two])

theorem E_add_E : E 0 0 + E 1 1 = (1 : Matrix (Fin 2) (Fin 2) (ZMod N)) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [E, Matrix.single, Matrix.one_apply]

theorem mul_E (a : Matrix (Fin 2) (Fin 2) (ZMod N)) (j : Fin 2) :
    a * E j 0 = a 0 j • E 0 0 + a 1 j • E 1 0 := by
  ext i k; fin_cases i <;> fin_cases k <;> fin_cases j <;> simp [E, Matrix.single, Matrix.mul_apply, Fin.sum_univ_two]

theorem α_smul (r : ZMod N) (a : Matrix (Fin 2) (Fin 2) (ZMod N)) : α (r • a) = r • α a := by
  rw [← ZMod.natCast_zmod_val r, Nat.cast_smul_eq_nsmul, Nat.cast_smul_eq_nsmul, map_nsmul]

theorem αE_αE_same (i j k : Fin 2) (x : V) : α (E i j) (α (E j k) x) = α (E i k) x := by
  rw [← Module.End.mul_apply, ← map_mul, E_mul_E_same]

theorem αE_αE_ne (i j k l : Fin 2) (h : j ≠ k) (x : V) : α (E i j) (α (E k l) x) = 0 := by
  rw [← Module.End.mul_apply, ← map_mul, E_mul_E_ne _ _ _ _ h, map_zero, LinearMap.zero_apply]

theorem decomp (w : V) : w = α (E 0 0) w + α (E 1 0) (α (E 0 1) w) := by
  rw [αE_αE_same]
  conv_lhs => rw [← Module.End.one_apply (R := ZMod N) w, ← map_one α, ← E_add_E, map_add, LinearMap.add_apply]

theorem α_apply_gen (a : Matrix (Fin 2) (Fin 2) (ZMod N)) (x y : V) (hx : α (E 0 0) x = x) (hy : α (E 0 0) y = y) :
    α a (x + α (E 1 0) y) = (a 0 0 • x + a 0 1 • y) + α (E 1 0) (a 1 0 • x + a 1 1 • y) := by
  have h1 : α a x = a 0 0 • x + a 1 0 • α (E 1 0) x := by
    conv_lhs => rw [← hx]
    rw [← Module.End.mul_apply, ← map_mul, mul_E, map_add, α_smul, α_smul, LinearMap.add_apply,
      LinearMap.smul_apply, LinearMap.smul_apply, hx]
  have h2 : α a (α (E 1 0) y) = a 0 1 • y + a 1 1 • α (E 1 0) y := by
    rw [← Module.End.mul_apply, ← map_mul, mul_E, map_add, α_smul, α_smul, LinearMap.add_apply,
      LinearMap.smul_apply, LinearMap.smul_apply, hy]
  rw [map_add, h1, h2, map_add, map_smul, map_smul]; abel

end Rank1

end MoritaFree

namespace MoritaFree

open Matrix

variable {N : ℕ} [NeZero N]

theorem main (hN : Squarefree N) (V : Type) [AddCommGroup V] [Module (ZMod N) V] [Finite V]
    (hV : Nat.card V = N ^ 4) (α : Matrix (Fin 2) (Fin 2) (ZMod N) →+* Module.End (ZMod N) V) :
    ∃ v₀ : V, ∀ w : V, ∃! a : Matrix (Fin 2) (Fin 2) (ZMod N), w = α a v₀ := by
  classical
  set M : Submodule (ZMod N) V := LinearMap.range (α (E 0 0)) with hM
  have hfix : ∀ x : ↥M, α (E 0 0) (x : V) = x := by
    rintro ⟨x, ⟨z, rfl⟩⟩
    exact αE_αE_same V α 0 0 0 z
  have hmem01 : ∀ w : V, α (E 0 1) w ∈ M := fun w => ⟨α (E 0 1) w, αE_αE_same V α 0 0 1 w⟩

  let φ : ↥M × ↥M → V := fun p => (p.1 : V) + α (E 1 0) (p.2 : V)
  have hφ : Function.Bijective φ := by
    constructor
    · rintro ⟨x, y⟩ ⟨x', y'⟩ h
      simp only [φ] at h
      have h1 := congrArg (α (E 0 0)) h
      rw [map_add, map_add, hfix, hfix, αE_αE_ne V α 0 0 1 0 (by decide), αE_αE_ne V α 0 0 1 0 (by decide),
        add_zero, add_zero] at h1
      have h2 := congrArg (α (E 0 1)) h
      rw [map_add, map_add, ← hfix x, ← hfix x', αE_αE_ne V α 0 1 0 0 (by decide), αE_αE_ne V α 0 1 0 0 (by decide),
        zero_add, zero_add, αE_αE_same, αE_αE_same, hfix, hfix] at h2
      exact Prod.ext (Subtype.ext h1) (Subtype.ext h2)
    · intro w
      exact ⟨(⟨α (E 0 0) w, ⟨w, rfl⟩⟩, ⟨α (E 0 1) w, hmem01 w⟩), (decomp V α w).symm⟩
  have hMcard : Nat.card ↥M = N ^ 2 := by
    have h := Nat.card_congr (Equiv.ofBijective φ hφ)
    rw [Nat.card_prod, hV] at h
    have : (Nat.card ↥M) ^ 2 = (N ^ 2) ^ 2 := by rw [pow_two, h]; ring
    exact Nat.pow_left_injective two_ne_zero this
  obtain ⟨m₁, m₂, hbij⟩ := exists_pair_bijective hN ↥M hMcard
  let Φ : (ZMod N × ZMod N) × (ZMod N × ZMod N) → V :=
    φ ∘ Prod.map (fun st => st.1 • m₁ + st.2 • m₂) (fun st => st.1 • m₁ + st.2 • m₂)
  have hΦ : Function.Bijective Φ := hφ.comp (hbij.prodMap hbij)
  refine ⟨(m₁ : V) + α (E 1 0) (m₂ : V), fun w => ?_⟩
  have key : ∀ a : Matrix (Fin 2) (Fin 2) (ZMod N),
      α a ((m₁ : V) + α (E 1 0) (m₂ : V)) = Φ ((a 0 0, a 0 1), (a 1 0, a 1 1)) := by
    intro a
    rw [α_apply_gen V α a m₁ m₂ (hfix m₁) (hfix m₂)]
    simp [Φ, φ]
  obtain ⟨⟨st, st'⟩, hw⟩ := hΦ.2 w
  refine ⟨Matrix.of ![![st.1, st.2], ![st'.1, st'.2]], ?_, ?_⟩
  · show w = α _ _
    rw [key]; simp [← hw]
  · intro a ha
    rw [key, ← hw] at ha
    have := hΦ.1 ha.symm
    ext i j; fin_cases i <;> fin_cases j <;> simp [Prod.ext_iff] at this <;> simp [this]

end MoritaFree

open MoritaFree in
theorem solution
    (N : ℕ) [NeZero N] (hN : Squarefree N) (V : Type) [AddCommGroup V] [Module (ZMod N) V] [Finite V]
    (hV : Nat.card V = N ^ 4) (α : Matrix (Fin 2) (Fin 2) (ZMod N) →+* Module.End (ZMod N) V) :
    ∃ v₀ : V, ∀ w : V, ∃! a : Matrix (Fin 2) (Fin 2) (ZMod N), w = α a v₀ := by
  exact MoritaFree.main hN V hV α

end S_Matrix_exists_forall_existsUnique_eq_apply_of_squarefree_of_card_eq
end P2MW

-- merged from Theorems/Thm_Matrix_exists_forall_existsUnique_eq_apply_of_squarefree_of_card_eq.lean
section
set_option autoImplicit false

theorem Matrix.exists_forall_existsUnique_eq_apply_of_squarefree_of_card_eq
    (N : ℕ) [NeZero N] (hN : Squarefree N) (V : Type) [AddCommGroup V] [Module (ZMod N) V] [Finite V]
    (hV : Nat.card V = N ^ 4) (α : Matrix (Fin 2) (Fin 2) (ZMod N) →+* Module.End (ZMod N) V) :
    ∃ v₀ : V, ∀ w : V, ∃! a : Matrix (Fin 2) (Fin 2) (ZMod N), w = α a v₀ := by p2m_exact_reverting @_root_.P2MW.S_Matrix_exists_forall_existsUnique_eq_apply_of_squarefree_of_card_eq.solution

end
