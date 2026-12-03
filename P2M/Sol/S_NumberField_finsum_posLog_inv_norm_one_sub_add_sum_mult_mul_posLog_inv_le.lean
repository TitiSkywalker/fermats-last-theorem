import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_finsum_posLog_inv_norm_one_sub_add_sum_mult_mul_posLog_inv_le

set_option autoImplicit false

open NumberField IsDedekindDomain

namespace K42PF

open NumberField IsDedekindDomain

lemma mk_apply' {F : Type} [Field F] [NumberField F] (v : HeightOneSpectrum (𝓞 F)) (x : F) :
    ‖algebraMap F (v.adicCompletion F) x‖ = (FinitePlace.mk v) x := rfl

lemma mulSupport_mk_finite {F : Type} [Field F] [NumberField F] (x : F) (hx : x ≠ 0) :
    (Function.mulSupport fun v : HeightOneSpectrum (𝓞 F) => (FinitePlace.mk v) x).Finite := by
  have h := (FinitePlace.hasFiniteMulSupport hx).preimage
    (f := FinitePlace.mk) (fun a _ b _ hab => FinitePlace.mk_eq_iff.mp hab)
  rw [← Function.mulSupport_comp_eq_preimage] at h
  exact h

lemma posLog_inv_eq (t : ℝ) : Real.posLog t⁻¹ = Real.posLog t - Real.log t := by
  linarith [Real.posLog_sub_posLog_inv (x := t)]

lemma posLog_max_one (t : ℝ) (ht : 0 ≤ t) : Real.posLog (max 1 t) = Real.posLog t := by
  rw [Real.posLog_eq_log_max_one (le_trans zero_le_one (le_max_left 1 t)),
    Real.posLog_eq_log_max_one ht, ← max_assoc, max_self]

lemma key {ι κ : Type*} [Fintype κ] (S : Finset ι) (g h : ι → ℝ) (a b m : κ → ℝ)
    (hm : ∀ w, 0 ≤ m w)
    (hPF : ∑ v ∈ S, Real.log (g v) + ∑ w, m w * Real.log (a w) = 0)
    (hfin : ∀ v ∈ S, Real.posLog (g v) ≤ Real.posLog (h v))
    (hinf : ∀ w, Real.posLog (a w) ≤ Real.log 2 + Real.posLog (b w)) :
    ∑ v ∈ S, Real.posLog (g v)⁻¹ + ∑ w, m w * Real.posLog (a w)⁻¹ ≤
      ∑ v ∈ S, Real.posLog (h v) + ∑ w, m w * (Real.log 2 + Real.posLog (b w)) := by
  simp only [posLog_inv_eq, mul_sub, Finset.sum_sub_distrib]
  have h1 := Finset.sum_le_sum hfin
  have h2 : ∑ w, m w * Real.posLog (a w) ≤ ∑ w, m w * (Real.log 2 + Real.posLog (b w)) :=
    Finset.sum_le_sum fun w _ => mul_le_mul_of_nonneg_left (hinf w) (hm w)
  linarith

end K42PF

open NumberField in

theorem solution
    (F : Type) [Field F] [NumberField F] (c : F) :
    (∑ᶠ v : HeightOneSpectrum (𝓞 F), Real.posLog ‖algebraMap F (v.adicCompletion F) (1 - c)‖⁻¹) +
        ∑ w : InfinitePlace F, (w.mult : ℝ) * Real.posLog (w (1 - c))⁻¹ ≤
      (∑ᶠ v : HeightOneSpectrum (𝓞 F), Real.posLog ‖algebraMap F (v.adicCompletion F) c‖) +
        ∑ w : InfinitePlace F, (w.mult : ℝ) * (Real.log 2 + Real.posLog (w c)) := by
  classical
  by_cases hy : 1 - c = 0
  · simp only [hy, map_zero, norm_zero, inv_zero, Real.posLog_zero, finsum_zero, mul_zero,
      Finset.sum_const_zero, zero_add]
    have h1 : 0 ≤ ∑ᶠ v : HeightOneSpectrum (𝓞 F),
        Real.posLog ‖algebraMap F (v.adicCompletion F) c‖ :=
      finsum_nonneg fun _ => Real.posLog_nonneg
    have h2 : 0 ≤ ∑ w : InfinitePlace F, (w.mult : ℝ) * (Real.log 2 + Real.posLog (w c)) :=
      Finset.sum_nonneg fun w _ => mul_nonneg (by positivity)
        (add_nonneg (Real.log_nonneg (by norm_num)) Real.posLog_nonneg)
    linarith
  simp_rw [K42PF.mk_apply']
  have hgfin := K42PF.mulSupport_mk_finite (1 - c) hy
  have hhfin : (Function.support fun v : HeightOneSpectrum (𝓞 F) =>
      Real.posLog ((FinitePlace.mk v) c)).Finite := by
    by_cases hc : c = 0
    · refine Set.Finite.subset Set.finite_empty fun v hv => ?_
      rw [Function.mem_support, hc, map_zero, Real.posLog_zero] at hv
      exact (hv rfl).elim
    · refine (K42PF.mulSupport_mk_finite c hc).subset fun v hv => ?_
      rw [Function.mem_support] at hv
      rw [Function.mem_mulSupport]
      intro h1
      exact hv (by rw [h1, Real.posLog_one])
  set S : Finset (HeightOneSpectrum (𝓞 F)) := hgfin.toFinset ∪ hhfin.toFinset with hS
  have e_g : ∑ᶠ v : HeightOneSpectrum (𝓞 F), Real.posLog ((FinitePlace.mk v) (1 - c))⁻¹ =
      ∑ v ∈ S, Real.posLog ((FinitePlace.mk v) (1 - c))⁻¹ := by
    refine finsum_eq_sum_of_support_subset _ (fun v hv => ?_)
    rw [Function.mem_support] at hv
    simp only [hS, Finset.coe_union, Set.mem_union, Set.Finite.coe_toFinset, Function.mem_mulSupport]
    left
    intro h1
    exact hv (by rw [h1, inv_one, Real.posLog_one])
  have e_h : ∑ᶠ v : HeightOneSpectrum (𝓞 F), Real.posLog ((FinitePlace.mk v) c) =
      ∑ v ∈ S, Real.posLog ((FinitePlace.mk v) c) := by
    refine finsum_eq_sum_of_support_subset _ (fun v hv => ?_)
    simp only [hS, Finset.coe_union, Set.mem_union, Set.Finite.coe_toFinset]
    exact Or.inr hv
  rw [e_g, e_h]

  have pf := NumberField.prod_abs_eq_one hy
  have e_fp : ∏ᶠ w : FinitePlace F, w (1 - c) = ∏ v ∈ S, (FinitePlace.mk v) (1 - c) := by
    rw [finprod_eq_prod_of_mulSupport_subset (fun w : FinitePlace F => w (1 - c))
      (s := S.image FinitePlace.mk) ?_]
    · rw [Finset.prod_image (fun a _ b _ hab => FinitePlace.mk_eq_iff.mp hab)]
    · intro w hw
      rw [Function.mem_mulSupport] at hw
      rw [Finset.coe_image]
      refine ⟨w.maximalIdeal, ?_, FinitePlace.mk_maximalIdeal w⟩
      simp only [hS, Finset.coe_union, Set.mem_union, Set.Finite.coe_toFinset,
        Function.mem_mulSupport, FinitePlace.mk_maximalIdeal]
      exact Or.inl hw
  rw [e_fp] at pf
  have hpos_inf : ∀ w : InfinitePlace F, 0 < w (1 - c) := fun w => InfinitePlace.pos_iff.mpr hy
  have hpos_fin : ∀ v : HeightOneSpectrum (𝓞 F), 0 < (FinitePlace.mk v) (1 - c) :=
    fun v => FinitePlace.pos_iff.mpr hy
  have hPF : ∑ v ∈ S, Real.log ((FinitePlace.mk v) (1 - c)) +
      ∑ w : InfinitePlace F, (w.mult : ℝ) * Real.log (w (1 - c)) = 0 := by
    have := congrArg Real.log pf
    rw [Real.log_one, Real.log_mul
        (Finset.prod_ne_zero_iff.mpr fun w _ => pow_ne_zero _ (hpos_inf w).ne')
        (Finset.prod_ne_zero_iff.mpr fun v _ => (hpos_fin v).ne'),
      Real.log_prod (fun w _ => pow_ne_zero _ (hpos_inf w).ne'),
      Real.log_prod (fun v _ => (hpos_fin v).ne')] at this
    simp only [Real.log_pow] at this
    linarith
  refine K42PF.key S _ _ _ _ _ (fun w => by positivity) hPF ?_ ?_
  · intro v _
    have hle : (FinitePlace.mk v) (1 - c) ≤ max 1 ((FinitePlace.mk v) c) := by
      have := FinitePlace.add_le (FinitePlace.mk v) 1 (-c)
      rwa [← sub_eq_add_neg, map_one, map_neg_eq_map] at this
    calc Real.posLog ((FinitePlace.mk v) (1 - c))
        ≤ Real.posLog (max 1 ((FinitePlace.mk v) c)) :=
          Real.posLog_le_posLog (apply_nonneg _ _) hle
      _ = Real.posLog ((FinitePlace.mk v) c) := K42PF.posLog_max_one _ (apply_nonneg _ _)
  · intro w
    have hle : w (1 - c) ≤ 1 + w c := by
      have := AbsoluteValue.sub_le_add w.1 1 c
      rwa [map_one, ← InfinitePlace.coe_apply, ← InfinitePlace.coe_apply] at this
    calc Real.posLog (w (1 - c)) ≤ Real.posLog (1 + w c) :=
          Real.posLog_le_posLog (apply_nonneg _ _) hle
      _ ≤ Real.log 2 + Real.posLog 1 + Real.posLog (w c) := Real.posLog_add
      _ = Real.log 2 + Real.posLog (w c) := by rw [Real.posLog_one, add_zero]

end S_NumberField_finsum_posLog_inv_norm_one_sub_add_sum_mult_mul_posLog_inv_le
end P2MW

-- merged from Theorems/Thm_NumberField_finsum_posLog_inv_norm_one_sub_add_sum_mult_mul_posLog_inv_le.lean
section
set_option autoImplicit false

open NumberField IsDedekindDomain

theorem NumberField.finsum_posLog_inv_norm_one_sub_add_sum_mult_mul_posLog_inv_le
    (F : Type) [Field F] [NumberField F] (c : F) :
    (∑ᶠ v : HeightOneSpectrum (𝓞 F), Real.posLog ‖algebraMap F (v.adicCompletion F) (1 - c)‖⁻¹) +
        ∑ w : InfinitePlace F, (w.mult : ℝ) * Real.posLog (w (1 - c))⁻¹ ≤
      (∑ᶠ v : HeightOneSpectrum (𝓞 F), Real.posLog ‖algebraMap F (v.adicCompletion F) c‖) +
        ∑ w : InfinitePlace F, (w.mult : ℝ) * (Real.log 2 + Real.posLog (w c)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_finsum_posLog_inv_norm_one_sub_add_sum_mult_mul_posLog_inv_le.solution

end
