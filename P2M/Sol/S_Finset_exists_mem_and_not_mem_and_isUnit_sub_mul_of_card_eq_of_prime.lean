import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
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

namespace P2MW.S_Finset_exists_mem_and_not_mem_and_isUnit_sub_mul_of_card_eq_of_prime

set_option autoImplicit false

theorem solution
    (q : ℕ) [Fact q.Prime] (S : Finset (ℕ × ℕ)) (hS : S ⊆ Finset.range q ×ˢ Finset.range q)
    (hcard : S.card = q) :
    ∃ a b c d : ℕ, (a, b) ∈ S ∧ c < q ∧ d < q ∧ (c, d) ∉ S ∧
      IsUnit (((a * d : ℤ) - (b * c : ℤ) : ℤ) : ZMod q) := by
  classical
  have hq : q.Prime := Fact.out
  have hq2 : 2 ≤ q := hq.two_le

  have cast_inj : ∀ d d' : ℕ, d < q → d' < q → (d : ZMod q) = (d' : ZMod q) → d = d' := by
    intro d d' hd hd' h
    have h' := congrArg ZMod.val h
    rwa [ZMod.val_natCast, ZMod.val_natCast, Nat.mod_eq_of_lt hd, Nat.mod_eq_of_lt hd'] at h'
  have cast_ne : ∀ d : ℕ, d < q → d ≠ 0 → (d : ZMod q) ≠ 0 := by
    intro d hd hd0 h
    exact hd0 (cast_inj d 0 hd (by omega) (by rw [h, Nat.cast_zero]))

  obtain ⟨p, hpS, hp0⟩ : ∃ p ∈ S, p ≠ ((0, 0) : ℕ × ℕ) := by
    by_contra hcon
    push Not at hcon
    have hsub : S ⊆ {((0, 0) : ℕ × ℕ)} := fun x hx => Finset.mem_singleton.mpr (hcon x hx)
    have hle := Finset.card_le_card hsub
    rw [Finset.card_singleton, hcard] at hle
    omega
  obtain ⟨a, b⟩ := p
  have hab : (a, b) ∈ Finset.range q ×ˢ Finset.range q := hS hpS
  rw [Finset.mem_product, Finset.mem_range, Finset.mem_range] at hab
  obtain ⟨ha, hb⟩ := hab

  set B : Finset (ℕ × ℕ) := Finset.range q ×ˢ Finset.range q with hB
  set L : Finset (ℕ × ℕ) := B.filter (fun p => (((a * p.2 : ℤ) - (b * p.1 : ℤ) : ℤ) : ZMod q) = 0) with hL
  have hBcard : B.card = q * q := by rw [hB, Finset.card_product, Finset.card_range]
  have memL : ∀ c d : ℕ, (c, d) ∈ L ↔ (c < q ∧ d < q) ∧ (a : ZMod q) * d = b * c := by
    intro c d
    simp only [hL, hB, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    push_cast
    rw [sub_eq_zero]

  have hLcard : L.card ≤ q := by
    rcases Nat.eq_zero_or_pos a with ha0 | ha0
    ·
      have hb0 : b ≠ 0 := by
        rintro rfl
        exact hp0 (by rw [ha0])
      have hbq : (b : ZMod q) ≠ 0 := cast_ne b hb hb0
      have first_zero : ∀ c d : ℕ, (c, d) ∈ L → c = 0 := by
        intro c d h
        rw [memL] at h
        obtain ⟨⟨hc, hd⟩, h⟩ := h
        rw [ha0, Nat.cast_zero, zero_mul, eq_comm, mul_eq_zero] at h
        rcases h with h | h
        · exact absurd h hbq
        · exact cast_inj c 0 hc (by omega) (by rw [h, Nat.cast_zero])
      calc L.card ≤ (Finset.range q).card := by
            refine Finset.card_le_card_of_injOn (fun p => p.2) ?_ ?_
            · intro p hp
              obtain ⟨c, d⟩ := p
              exact Finset.mem_range.mpr ((memL c d).mp hp).1.2
            · rintro ⟨c, d⟩ hcd ⟨c', d'⟩ hcd' (h : d = d')
              have h1 := first_zero c d hcd
              have h2 := first_zero c' d' hcd'
              exact Prod.ext (h1.trans h2.symm) h
        _ = q := Finset.card_range q
    ·
      have haq : (a : ZMod q) ≠ 0 := cast_ne a ha (by omega)
      calc L.card ≤ (Finset.range q).card := by
            refine Finset.card_le_card_of_injOn (fun p => p.1) ?_ ?_
            · intro p hp
              obtain ⟨c, d⟩ := p
              exact Finset.mem_range.mpr ((memL c d).mp hp).1.1
            · rintro ⟨c, d⟩ hcd ⟨c', d'⟩ hcd' (h : c = c')
              have h1 := (memL c d).mp hcd
              have h2 := (memL c' d').mp hcd'
              subst h
              have h3 : (a : ZMod q) * d = (a : ZMod q) * d' := h1.2.trans h2.2.symm
              have h4 : (d : ZMod q) = d' := mul_left_cancel₀ haq h3
              exact Prod.ext rfl (cast_inj d d' h1.1.2 h2.1.2 h4)
        _ = q := Finset.card_range q

  have hmemL : (a, b) ∈ L := (memL a b).mpr ⟨⟨ha, hb⟩, mul_comm _ _⟩
  have hsub : S ∪ L ⊆ B := Finset.union_subset hS (Finset.filter_subset _ _)
  have hlt : (S ∪ L).card < B.card := by
    have h1 : (S ∪ L).card + (S ∩ L).card = S.card + L.card := Finset.card_union_add_card_inter S L
    have h2 : 0 < (S ∩ L).card := Finset.card_pos.mpr ⟨(a, b), Finset.mem_inter.mpr ⟨hpS, hmemL⟩⟩
    have hqq : 2 * q ≤ B.card := by rw [hBcard]; exact Nat.mul_le_mul_right q hq2
    omega
  obtain ⟨x, hxB, hxSL⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  obtain ⟨c, d⟩ := x
  have hcd : c < q ∧ d < q := by
    simpa only [hB, Finset.mem_product, Finset.mem_range] using hxB
  rw [Finset.mem_union, not_or] at hxSL
  obtain ⟨hxS, hxL⟩ := hxSL
  refine ⟨a, b, c, d, hpS, hcd.1, hcd.2, hxS, ?_⟩
  rw [isUnit_iff_ne_zero]
  intro h0'
  apply hxL
  rw [memL]
  refine ⟨hcd, ?_⟩
  have h' : ((a : ZMod q) * d - b * c) = 0 := by
    have := h0'
    push_cast at this
    exact this
  exact sub_eq_zero.mp h'

end S_Finset_exists_mem_and_not_mem_and_isUnit_sub_mul_of_card_eq_of_prime
end P2MW

-- merged from Theorems/Thm_Finset_exists_mem_and_not_mem_and_isUnit_sub_mul_of_card_eq_of_prime.lean
section
set_option autoImplicit false

theorem Finset.exists_mem_and_not_mem_and_isUnit_sub_mul_of_card_eq_of_prime
    (q : ℕ) [Fact q.Prime] (S : Finset (ℕ × ℕ)) (hS : S ⊆ Finset.range q ×ˢ Finset.range q)
    (hcard : S.card = q) :
    ∃ a b c d : ℕ, (a, b) ∈ S ∧ c < q ∧ d < q ∧ (c, d) ∉ S ∧
      IsUnit (((a * d : ℤ) - (b * c : ℤ) : ℤ) : ZMod q) := by p2m_exact_reverting @_root_.P2MW.S_Finset_exists_mem_and_not_mem_and_isUnit_sub_mul_of_card_eq_of_prime.solution

end
