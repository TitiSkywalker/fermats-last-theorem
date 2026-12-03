import Mathlib.Algebra.Category.Ring.FilteredColimits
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_MvPolynomial_exists_quotient_span_quotient_span_singleton_algEquiv_of_isIdempotentElem

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

universe u

theorem solution
    (R : Type u) [CommRing R] (N : ℕ) (f : Fin N → MvPolynomial (Fin N) R)
    (e : MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f)) (he : IsIdempotentElem e) :
    ∃ f' : Fin (N + 1) → MvPolynomial (Fin (N + 1)) R,
      Nonempty ((MvPolynomial (Fin (N + 1)) R ⧸ Ideal.span (Set.range f')) ≃ₐ[R]
        ((MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f)) ⧸ Ideal.span {e})) := by
  classical

  obtain ⟨et, het⟩ := Ideal.Quotient.mk_surjective e
  let ι : MvPolynomial (Fin N) R →ₐ[R] MvPolynomial (Fin (N + 1)) R := MvPolynomial.rename Fin.castSucc
  let Y : MvPolynomial (Fin (N + 1)) R := MvPolynomial.X (Fin.last N)
  let f' : Fin (N + 1) → MvPolynomial (Fin (N + 1)) R :=
    fun j => Fin.lastCases (motive := fun _ => MvPolynomial (Fin (N + 1)) R) (Y * (1 - ι et) - 1) (fun i => ι (f i)) j
  have hf'last : f' (Fin.last N) = Y * (1 - ι et) - 1 := Fin.lastCases_last
  have hf'cast : ∀ i, f' (Fin.castSucc i) = ι (f i) := fun i => Fin.lastCases_castSucc (i := i)
  refine ⟨f', ⟨?_⟩⟩

  let mkA := Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))
  let mkB := Ideal.Quotient.mkₐ R (Ideal.span ({e} : Set (MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f))))
  let mkQ := Ideal.Quotient.mkₐ R (Ideal.span (Set.range f'))

  let φ : MvPolynomial (Fin (N + 1)) R →ₐ[R] (MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f)) ⧸
      Ideal.span ({e} : Set (MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f))) :=
    MvPolynomial.aeval fun j => Fin.lastCases (motive := fun _ => _) 1 (fun i => mkB (mkA (MvPolynomial.X i))) j
  have hφι : φ.comp ι = mkB.comp mkA := by
    refine MvPolynomial.algHom_ext fun i => ?_
    rw [AlgHom.comp_apply, AlgHom.comp_apply]
    change MvPolynomial.aeval _ (MvPolynomial.rename Fin.castSucc (MvPolynomial.X i)) = _
    rw [MvPolynomial.rename_X, MvPolynomial.aeval_X]
    exact Fin.lastCases_castSucc (i := i)
  have hφι' : ∀ p, φ (ι p) = mkB (mkA p) := fun p => AlgHom.congr_fun hφι p
  have hφY : φ Y = 1 := by
    change MvPolynomial.aeval _ (MvPolynomial.X (Fin.last N)) = 1
    rw [MvPolynomial.aeval_X]
    exact Fin.lastCases_last
  have hBe : mkB (mkA et) = 0 := by
    change Ideal.Quotient.mk _ (Ideal.Quotient.mk (Ideal.span (Set.range f)) et) = 0
    rw [het]
    exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span rfl)
  have hφI' : ∀ a ∈ Ideal.span (Set.range f'), φ a = 0 := by
    suffices h : Ideal.span (Set.range f') ≤ RingHom.ker φ from fun a ha => h ha
    rw [Ideal.span_le]
    rintro _ ⟨j, rfl⟩
    rw [SetLike.mem_coe, RingHom.mem_ker]
    refine Fin.lastCases ?_ (fun i => ?_) j
    · change φ (f' (Fin.last N)) = 0
      rw [hf'last, map_sub, map_mul, map_sub, map_one, hφY, hφι', hBe]; ring
    · change φ (f' (Fin.castSucc i)) = 0
      rw [hf'cast, hφι']
      change mkB (Ideal.Quotient.mk (Ideal.span (Set.range f)) (f i)) = 0
      rw [Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Set.mem_range_self i)), map_zero]
  let φbar := Ideal.Quotient.liftₐ (Ideal.span (Set.range f')) φ hφI'

  let ψ₀ : MvPolynomial (Fin N) R →ₐ[R] MvPolynomial (Fin (N + 1)) R ⧸ Ideal.span (Set.range f') := mkQ.comp ι
  have hψ₀I : ∀ a ∈ Ideal.span (Set.range f), ψ₀ a = 0 := by
    suffices h : Ideal.span (Set.range f) ≤ RingHom.ker ψ₀ from fun a ha => h ha
    rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    rw [SetLike.mem_coe, RingHom.mem_ker]
    change Ideal.Quotient.mk (Ideal.span (Set.range f')) (ι (f i)) = 0
    rw [← hf'cast]
    exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Set.mem_range_self _))
  let ψ₁ := Ideal.Quotient.liftₐ (Ideal.span (Set.range f)) ψ₀ hψ₀I

  have hεY : mkQ Y * (1 - mkQ (ι et)) = 1 := by
    have h : mkQ (f' (Fin.last N)) = 0 := Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Set.mem_range_self _))
    rw [hf'last, map_sub, map_one, sub_eq_zero, map_mul, map_sub, map_one] at h
    exact h
  have hε2 : mkQ (ι et) * mkQ (ι et) = mkQ (ι et) := by
    have h1 : Ideal.Quotient.mk (Ideal.span (Set.range f)) (et * et - et) = 0 := by
      rw [map_sub, map_mul, het, sub_eq_zero]; exact he.eq
    have h2 : ψ₁ (Ideal.Quotient.mk (Ideal.span (Set.range f)) (et * et - et)) = 0 := by rw [h1, map_zero]
    have h3 : ψ₁ (Ideal.Quotient.mk (Ideal.span (Set.range f)) (et * et - et)) = ψ₀ (et * et - et) := Ideal.Quotient.liftₐ_apply _ _ _ _
    rw [h3, map_sub, map_mul, sub_eq_zero] at h2
    exact h2
  have hε0 : mkQ (ι et) = 0 := by
    calc mkQ (ι et) = mkQ (ι et) * (mkQ Y * (1 - mkQ (ι et))) := by rw [hεY, mul_one]
      _ = mkQ Y * (mkQ (ι et) - mkQ (ι et) * mkQ (ι et)) := by ring
      _ = 0 := by rw [hε2, sub_self, mul_zero]
  have hY1 : mkQ Y = 1 := by rw [← hεY, hε0, sub_zero, mul_one]
  have hψ₁e : ∀ a ∈ Ideal.span ({e} : Set (MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f))), ψ₁ a = 0 := by
    suffices h : Ideal.span ({e} : Set (MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f))) ≤ RingHom.ker ψ₁ from fun a ha => h ha
    rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, RingHom.mem_ker, ← het]
    change ψ₁ (Ideal.Quotient.mk (Ideal.span (Set.range f)) et) = 0
    rw [Ideal.Quotient.liftₐ_apply]
    exact hε0
  let ψ := Ideal.Quotient.liftₐ _ ψ₁ hψ₁e

  refine AlgEquiv.ofAlgHom φbar ψ ?_ ?_
  · refine Ideal.Quotient.algHom_ext _ (Ideal.Quotient.algHom_ext _ (MvPolynomial.algHom_ext fun i => ?_))
    change φbar (ψ (mkB (mkA (MvPolynomial.X i)))) = mkB (mkA (MvPolynomial.X i))
    change φbar (ψ₁ (mkA (MvPolynomial.X i))) = _
    change φbar (ψ₀ (MvPolynomial.X i)) = _
    change φ (ι (MvPolynomial.X i)) = _
    exact hφι' _
  · refine Ideal.Quotient.algHom_ext _ (MvPolynomial.algHom_ext fun j => ?_)
    change ψ (φbar (mkQ (MvPolynomial.X j))) = mkQ (MvPolynomial.X j)
    change ψ (φ (MvPolynomial.X j)) = _
    refine Fin.lastCases ?_ (fun i => ?_) j
    · rw [hφY, map_one]
      exact hY1.symm
    · have hx : MvPolynomial.X (Fin.castSucc i) = ι (MvPolynomial.X i) := (MvPolynomial.rename_X _ _).symm
      rw [hx, hφι']
      rfl

end S_MvPolynomial_exists_quotient_span_quotient_span_singleton_algEquiv_of_isIdempotentElem
end P2MW

-- merged from Theorems/Thm_MvPolynomial_exists_quotient_span_quotient_span_singleton_algEquiv_of_isIdempotentElem.lean
section
set_option autoImplicit false

universe u v

theorem MvPolynomial.exists_quotient_span_quotient_span_singleton_algEquiv_of_isIdempotentElem
    (R : Type u) [CommRing R] (N : ℕ) (f : Fin N → MvPolynomial (Fin N) R)
    (e : MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f)) (he : IsIdempotentElem e) :
    ∃ f' : Fin (N + 1) → MvPolynomial (Fin (N + 1)) R,
      Nonempty ((MvPolynomial (Fin (N + 1)) R ⧸ Ideal.span (Set.range f')) ≃ₐ[R]
        ((MvPolynomial (Fin N) R ⧸ Ideal.span (Set.range f)) ⧸ Ideal.span {e})) := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_exists_quotient_span_quotient_span_singleton_algEquiv_of_isIdempotentElem.solution

end
