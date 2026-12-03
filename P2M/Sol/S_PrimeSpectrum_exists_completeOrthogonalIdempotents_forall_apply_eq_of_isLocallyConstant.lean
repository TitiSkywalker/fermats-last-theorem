import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Preadditive.Mat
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_of_isLocallyConstant

set_option autoImplicit false

namespace B29W8

open PrimeSpectrum

theorem exists_completeOrthogonalIdempotents_of_isLocallyConstant
    {T : Type*} [CommRing T] {Y : Type*} (f : PrimeSpectrum T → Y) (hf : IsLocallyConstant f) :
    ∃ (n : ℕ) (e : Fin n → T),
      CompleteOrthogonalIdempotents e ∧ Ideal.span (Set.range e) = ⊤ ∧
      ∀ k : Fin n, ∃ c : Y, ∀ x : PrimeSpectrum T, x ∈ basicOpen (e k) → f x = c := by
  classical
  obtain ⟨n, v, hv⟩ := hf.range_finite.fin_embedding
  have hclo : ∀ k : Fin n, IsClopen (f ⁻¹' {v k}) := fun k => hf.isClopen_fiber (v k)
  choose e he heq using fun k => PrimeSpectrum.isClopen_iff.1 (hclo k)
  have hmem : ∀ (k : Fin n) (x : PrimeSpectrum T), x ∈ basicOpen (e k) ↔ f x = v k := by
    intro k x
    rw [← SetLike.mem_coe, ← heq k]
    rfl
  have hcov : ∀ x : PrimeSpectrum T, ∃ k, f x = v k := fun x => by
    have hx : f x ∈ Set.range v := by rw [hv]; exact ⟨x, rfl⟩
    obtain ⟨k, hk⟩ := hx
    exact ⟨k, hk.symm⟩

  have hortho : ∀ k l : Fin n, k ≠ l → e k * e l = 0 := by
    intro k l hkl
    have hbot : basicOpen (e k * e l) = ⊥ := by
      rw [basicOpen_mul]
      ext x
      simp only [TopologicalSpace.Opens.coe_inf, Set.mem_inter_iff, SetLike.mem_coe, hmem,
        TopologicalSpace.Opens.coe_bot, Set.mem_empty_iff_false, iff_false, not_and]
      intro h1 h2
      exact hkl (v.injective (h1.symm.trans h2))
    obtain ⟨m, hm⟩ := (basicOpen_eq_bot_iff _).1 hbot
    have hid : IsIdempotentElem (e k * e l) := (he k).mul (he l)
    rw [← hid.pow_succ_eq m, pow_succ, hm, zero_mul]
  have hOI : OrthogonalIdempotents e := ⟨he, fun k l hkl => hortho k l hkl⟩

  have hspan : Ideal.span (Set.range e) = ⊤ := by
    rw [← iSup_basicOpen_eq_top_iff]
    refine top_unique fun x _ => ?_
    obtain ⟨k, hk⟩ := hcov x
    exact TopologicalSpace.Opens.mem_iSup.2 ⟨k, (hmem k x).2 hk⟩

  have hone : ∑ k, e k = 1 := by
    obtain ⟨a, ha⟩ := Ideal.mem_span_range_iff_exists_fun.1
      (show (1 : T) ∈ Ideal.span (Set.range e) from hspan.symm ▸ Submodule.mem_top)
    have hk : ∀ l, a l * e l = e l := fun l => by
      have h := congrArg (fun t => e l * t) ha
      simp only [mul_one, Finset.mul_sum] at h
      rw [Finset.sum_eq_single l] at h
      · rwa [mul_left_comm, (he l).eq] at h
      · intro k _ hkl
        rw [mul_left_comm, hortho l k (Ne.symm hkl), mul_zero]
      · intro hl; exact absurd (Finset.mem_univ l) hl
    calc ∑ k, e k = ∑ k, a k * e k := by simp_rw [hk]
      _ = 1 := ha
  refine ⟨n, e, ⟨hOI, hone⟩, hspan, fun k => ⟨v k, fun x hx => (hmem k x).1 hx⟩⟩

end B29W8

theorem solution
    {T : Type*} [CommRing T] {Y : Type*} (f : PrimeSpectrum T → Y) (hf : IsLocallyConstant f) :
    ∃ (n : ℕ) (e : Fin n → T),
      CompleteOrthogonalIdempotents e ∧ Ideal.span (Set.range e) = ⊤ ∧
      ∀ k : Fin n, ∃ c : Y, ∀ x : PrimeSpectrum T, x ∈ PrimeSpectrum.basicOpen (e k) → f x = c :=
  B29W8.exists_completeOrthogonalIdempotents_of_isLocallyConstant f hf

end S_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_of_isLocallyConstant
end P2MW

-- merged from Theorems/Thm_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_of_isLocallyConstant.lean
section
set_option autoImplicit false

theorem PrimeSpectrum.exists_completeOrthogonalIdempotents_forall_apply_eq_of_isLocallyConstant
    {T : Type*} [CommRing T] {Y : Type*} (f : PrimeSpectrum T → Y) (hf : IsLocallyConstant f) :
    ∃ (n : ℕ) (e : Fin n → T),
      CompleteOrthogonalIdempotents e ∧ Ideal.span (Set.range e) = ⊤ ∧
      ∀ k : Fin n, ∃ c : Y, ∀ x : PrimeSpectrum T, x ∈ PrimeSpectrum.basicOpen (e k) → f x = c := by p2m_exact_reverting @_root_.P2MW.S_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_of_isLocallyConstant.solution

end
