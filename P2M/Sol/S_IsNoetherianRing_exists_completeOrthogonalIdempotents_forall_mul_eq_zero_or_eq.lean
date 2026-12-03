import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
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
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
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

namespace P2MW.S_IsNoetherianRing_exists_completeOrthogonalIdempotents_forall_mul_eq_zero_or_eq

set_option autoImplicit false

universe u

namespace NoethIdem29

variable {B : Type u} [CommRing B]

structure Good (f : B) (s : Finset B) : Prop where
  idem : ∀ e ∈ s, IsIdempotentElem e
  ne : ∀ e ∈ s, e ≠ 0
  le : ∀ e ∈ s, e * f = e
  prim : ∀ e ∈ s, ∀ x : B, IsIdempotentElem x → x * e = 0 ∨ x * e = e
  ortho : ∀ e ∈ s, ∀ e' ∈ s, e ≠ e' → e * e' = 0
  sum : ∑ e ∈ s, e = f

theorem good_zero : Good (0 : B) ∅ :=
  ⟨by simp, by simp, by simp, by simp, by simp, by simp⟩

theorem good_prim {f : B} (hf : IsIdempotentElem f) (hf0 : f ≠ 0)
    (hprim : ∀ x : B, IsIdempotentElem x → x * f = 0 ∨ x * f = f) : Good f {f} :=
  ⟨by simpa using hf, by simpa using hf0, by simpa using hf.eq, by simpa using hprim,
    by simp, by simp⟩

theorem good_union [DecidableEq B] {f₁ f₂ : B} {s₁ s₂ : Finset B} (h₁ : Good f₁ s₁) (h₂ : Good f₂ s₂)
    (h12 : f₁ * f₂ = 0) : Good (f₁ + f₂) (s₁ ∪ s₂) := by
  have hcross : ∀ e ∈ s₁, ∀ e' ∈ s₂, e * e' = 0 := fun e he e' he' => by
    have : e * e' = (e * f₁) * (e' * f₂) := by rw [h₁.le e he, h₂.le e' he']
    rw [this]
    calc e * f₁ * (e' * f₂) = e * e' * (f₁ * f₂) := by ring
      _ = 0 := by rw [h12, mul_zero]
  have hdisj : Disjoint s₁ s₂ := by
    rw [Finset.disjoint_left]
    intro e he he'
    exact h₁.ne e he (by simpa [(h₁.idem e he).eq] using hcross e he e he')
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro e he; rcases Finset.mem_union.mp he with h | h; exacts [h₁.idem e h, h₂.idem e h]
  · intro e he; rcases Finset.mem_union.mp he with h | h; exacts [h₁.ne e h, h₂.ne e h]
  · intro e he
    rcases Finset.mem_union.mp he with h | h
    · rw [mul_add, h₁.le e h, ← h₂.sum, Finset.mul_sum, Finset.sum_eq_zero (fun e' he' => hcross e h e' he'), add_zero]
    · rw [mul_add, h₂.le e h, ← h₁.sum, Finset.mul_sum,
        Finset.sum_eq_zero (fun e' he' => by rw [mul_comm]; exact hcross e' he' e h), zero_add]
  · intro e he; rcases Finset.mem_union.mp he with h | h; exacts [h₁.prim e h, h₂.prim e h]
  · intro e he e' he' hne
    rcases Finset.mem_union.mp he with h | h <;> rcases Finset.mem_union.mp he' with h' | h'
    · exact h₁.ortho e h e' h' hne
    · exact hcross e h e' h'
    · rw [mul_comm]; exact hcross e' h' e h
    · exact h₂.ortho e h e' h' hne
  · rw [Finset.sum_union hdisj, h₁.sum, h₂.sum]

theorem exists_good [IsNoetherianRing B] (f : B) (hf : IsIdempotentElem f) : ∃ s : Finset B, Good f s := by
  classical

  suffices H : ∀ I : Ideal B, ∀ f : B, IsIdempotentElem f → Ideal.span {1 - f} = I → ∃ s : Finset B, Good f s from
    H _ f hf rfl
  intro I
  induction I using (wellFounded_gt (α := Ideal B)).induction with
  | _ I ih =>
  intro f hf hI
  by_cases hf0 : f = 0
  · exact ⟨∅, hf0 ▸ good_zero⟩
  by_cases hprim : ∀ x : B, IsIdempotentElem x → x * f = 0 ∨ x * f = f
  · exact ⟨{f}, good_prim hf hf0 hprim⟩
  push Not at hprim
  obtain ⟨x, hx, hx0, hxf⟩ := hprim

  set f₁ := x * f with hf₁
  set f₂ := f - x * f with hf₂
  have hf₁i : IsIdempotentElem f₁ := hx.mul hf
  have hf₁f : f₁ * f = f₁ := by rw [hf₁, mul_assoc, hf.eq]
  have hf₂i : IsIdempotentElem f₂ := by
    change f₂ * f₂ = f₂
    rw [hf₂, sub_mul, mul_sub, mul_sub, hf.eq, hf₁f, mul_comm f f₁, hf₁f, hf₁i.eq, sub_self, sub_zero]
  have hf₂f : f₂ * f = f₂ := by rw [hf₂, sub_mul, hf.eq, hf₁f]
  have h12 : f₁ * f₂ = 0 := by rw [hf₂, mul_sub, hf₁f, hf₁i.eq, sub_self]
  have hsum : f₁ + f₂ = f := by rw [hf₂]; ring

  have hgt : ∀ g : B, IsIdempotentElem g → g * f = g → g ≠ f → Ideal.span {1 - g} > I := by
    intro g hg hgf hgne
    rw [← hI]
    refine lt_of_le_of_ne ?_ ?_
    · rw [Ideal.span_singleton_le_iff_mem, Ideal.mem_span_singleton]
      exact ⟨1 - f, by rw [mul_sub, mul_one, sub_mul, one_mul, hgf]; ring⟩
    · intro heq
      have : (1 - g) ∈ Ideal.span {1 - f} := by rw [heq]; exact Ideal.mem_span_singleton_self _
      obtain ⟨y, hy⟩ := Ideal.mem_span_singleton'.mp this
      have := congrArg (· * f) hy
      simp only [mul_assoc, sub_mul, one_mul, hf.eq, sub_self, mul_zero] at this
      rw [hgf] at this
      exact hgne (sub_eq_zero.mp this.symm).symm
  have hf₂ne : f₂ ≠ f := fun h => hx0 (by rw [hf₂] at h; rw [hf₁]; linear_combination -h)
  obtain ⟨s₁, hs₁⟩ := ih _ (hgt f₁ hf₁i hf₁f hxf) f₁ hf₁i rfl
  obtain ⟨s₂, hs₂⟩ := ih _ (hgt f₂ hf₂i hf₂f hf₂ne) f₂ hf₂i rfl
  exact ⟨s₁ ∪ s₂, hsum ▸ good_union hs₁ hs₂ h12⟩

end NoethIdem29

open NoethIdem29 in
theorem solution
    (B : Type u) [CommRing B] [IsNoetherianRing B] :
    ∃ (n : ℕ) (e : Fin n → B), CompleteOrthogonalIdempotents e ∧
      ∀ i : Fin n, e i ≠ 0 ∧ ∀ x : B, IsIdempotentElem x → x * e i = 0 ∨ x * e i = e i := by
  classical
  obtain ⟨s, hs⟩ := exists_good (1 : B) IsIdempotentElem.one
  refine ⟨s.card, fun i => ((s.equivFin.symm i : s) : B), ⟨⟨fun i => hs.idem _ (s.equivFin.symm i).2, ?_⟩, ?_⟩, fun i => ⟨hs.ne _ (s.equivFin.symm i).2, hs.prim _ (s.equivFin.symm i).2⟩⟩
  · intro i j hij
    exact hs.ortho _ (s.equivFin.symm i).2 _ (s.equivFin.symm j).2
      (fun h => hij (s.equivFin.symm.injective (Subtype.ext h)))
  · rw [← hs.sum, ← Finset.sum_coe_sort s (fun e => e)]
    exact Fintype.sum_equiv s.equivFin.symm _ _ (fun i => rfl)

end S_IsNoetherianRing_exists_completeOrthogonalIdempotents_forall_mul_eq_zero_or_eq
end P2MW

-- merged from Theorems/Thm_IsNoetherianRing_exists_completeOrthogonalIdempotents_forall_mul_eq_zero_or_eq.lean
section
set_option autoImplicit false

universe u

theorem IsNoetherianRing.exists_completeOrthogonalIdempotents_forall_mul_eq_zero_or_eq
    (B : Type u) [CommRing B] [IsNoetherianRing B] :
    ∃ (n : ℕ) (e : Fin n → B), CompleteOrthogonalIdempotents e ∧
      ∀ i : Fin n, e i ≠ 0 ∧ ∀ x : B, IsIdempotentElem x → x * e i = 0 ∨ x * e i = e i := by p2m_exact_reverting @_root_.P2MW.S_IsNoetherianRing_exists_completeOrthogonalIdempotents_forall_mul_eq_zero_or_eq.solution

end
