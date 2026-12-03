import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Complex
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Matrix.Hadamard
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_integral_normSq_det_div_mul_comp_moebius_complex

set_option autoImplicit false

open MeasureTheory

noncomputable section

namespace ARCHA3C

theorem volume_affine_zero (p q : ℂ) (h : p ≠ 0 ∨ q ≠ 0) : volume {z : ℂ | p + z * q = 0} = 0 := by
  rcases eq_or_ne q 0 with hq | hq
  · have hp : p ≠ 0 := h.resolve_right (not_not.mpr hq)
    exact measure_mono_null (fun z hz => (hp (by simpa [hq] using hz)).elim) measure_empty
  · refine measure_mono_null (fun z hz => ?_) (measure_singleton (-p / q))
    simp only [Set.mem_setOf_eq] at hz
    rw [Set.mem_singleton_iff, eq_div_iff hq]
    linear_combination hz

def D (l : ℂ) : ℂ →L[ℝ] ℂ := (ContinuousLinearMap.toSpanSingleton ℂ l).restrictScalars ℝ

theorem det_D (l : ℂ) : (D l).det = ‖l‖ ^ 2 := by
  simp [D, ContinuousLinearMap.det, LinearMap.det_restrictScalars, Algebra.norm_complex_eq, Complex.normSq_eq_norm_sq]

theorem main (a b c d : ℂ) (hdet : a * d - b * c ≠ 0) (G : ℂ → ℂ) :
    ∫ z : ℂ, ((‖a * d - b * c‖ ^ 2 / ‖a + z * c‖ ^ 4 : ℝ) : ℂ) * G ((b + z * d) / (a + z * c))
      = ∫ u : ℂ, G u := by
  set s : Set ℂ := {z | a + z * c ≠ 0} with hs_def
  set t : Set ℂ := {u | d - u * c ≠ 0} with ht_def
  have hac : a ≠ 0 ∨ c ≠ 0 := by
    by_contra h
    rw [not_or, not_not, not_not] at h
    apply hdet; rw [h.1, h.2]; ring
  have hdc : d ≠ 0 ∨ -c ≠ 0 := by
    by_contra h
    rw [not_or, not_not, not_not, neg_eq_zero] at h
    apply hdet; rw [h.1, h.2]; ring
  have hs : MeasurableSet s := (isOpen_ne_fun (by fun_prop) continuous_const).measurableSet
  have hderiv : ∀ z ∈ s, HasFDerivWithinAt (fun y : ℂ => (b + y * d) / (a + y * c))
      (D ((a * d - b * c) / (a + z * c) ^ 2)) s z := by
    intro z hz
    have h1 : HasDerivAt (fun y : ℂ => b + y * d) d z := by
      simpa using ((hasDerivAt_id z).mul_const d).const_add b
    have h2 : HasDerivAt (fun y : ℂ => a + y * c) c z := by
      simpa using ((hasDerivAt_id z).mul_const c).const_add a
    have h3 := h1.div h2 hz
    have h4 : HasDerivAt (fun y : ℂ => (b + y * d) / (a + y * c)) ((a * d - b * c) / (a + z * c) ^ 2) z := by
      refine h3.congr_deriv ?_
      congr 1; ring
    have h5 := h4.hasFDerivAt.restrictScalars ℝ
    exact h5.hasFDerivWithinAt
  have hinj : Set.InjOn (fun y : ℂ => (b + y * d) / (a + y * c)) s := by
    intro x hx y hy hxy
    dsimp only at hxy
    rw [div_eq_div_iff hx hy] at hxy
    have h0 : (x - y) * (a * d - b * c) = 0 := by linear_combination hxy
    rcases mul_eq_zero.mp h0 with h | h
    · exact sub_eq_zero.mp h
    · exact absurd h hdet
  have himage : (fun y : ℂ => (b + y * d) / (a + y * c)) '' s = t := by
    ext u
    constructor
    · rintro ⟨x, hx, rfl⟩
      change d - (b + x * d) / (a + x * c) * c ≠ 0
      have hx' : a + x * c ≠ 0 := hx
      rw [show d - (b + x * d) / (a + x * c) * c = (a * d - b * c) / (a + x * c) by field_simp; ring]
      exact div_ne_zero hdet hx'
    · intro hu
      change d - u * c ≠ 0 at hu
      have hden : a + (u * a - b) / (d - u * c) * c ≠ 0 := by
        rw [show a + (u * a - b) / (d - u * c) * c = (a * d - b * c) / (d - u * c) by field_simp; ring]
        exact div_ne_zero hdet hu
      refine ⟨(u * a - b) / (d - u * c), hden, ?_⟩
      change (b + (u * a - b) / (d - u * c) * d) / (a + (u * a - b) / (d - u * c) * c) = u
      rw [div_eq_iff hden]
      field_simp
      ring
  have key := integral_image_eq_integral_abs_det_fderiv_smul volume hs hderiv hinj G
  rw [himage] at key
  have hs_ae : s =ᵐ[volume] Set.univ := by
    rw [ae_eq_univ, hs_def, show {z : ℂ | a + z * c ≠ 0}ᶜ = {z | a + z * c = 0} by ext; simp]
    exact volume_affine_zero a c hac
  have ht_ae : t =ᵐ[volume] Set.univ := by
    rw [ae_eq_univ, ht_def, show {u : ℂ | d - u * c ≠ 0}ᶜ = {u | d + u * (-c) = 0} by
      ext u; simp only [Set.mem_compl_iff, Set.mem_setOf_eq, not_not]
      constructor <;> intro h <;> linear_combination h]
    exact volume_affine_zero d (-c) hdc
  rw [setIntegral_congr_set ht_ae, setIntegral_congr_set hs_ae, Measure.restrict_univ] at key
  rw [key]
  congr 1
  funext z
  rw [Complex.real_smul, det_D, abs_of_nonneg (sq_nonneg _), norm_div, norm_pow, div_pow, ← pow_mul]

end ARCHA3C

end

theorem solution
    (a b c d : ℂ) (_hdet : a * d - b * c ≠ 0) (G : ℂ → ℂ) :
    ∫ z : ℂ, ((‖a * d - b * c‖ ^ 2 / ‖a + z * c‖ ^ 4 : ℝ) : ℂ) * G ((b + z * d) / (a + z * c))
      = ∫ u : ℂ, G u := by
  exact ARCHA3C.main a b c d _hdet G

end S_MeasureTheory_integral_normSq_det_div_mul_comp_moebius_complex
end P2MW

-- merged from Theorems/Thm_MeasureTheory_integral_normSq_det_div_mul_comp_moebius_complex.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.integral_normSq_det_div_mul_comp_moebius_complex
    (a b c d : ℂ) (_hdet : a * d - b * c ≠ 0) (G : ℂ → ℂ) :
    ∫ z : ℂ, ((‖a * d - b * c‖ ^ 2 / ‖a + z * c‖ ^ 4 : ℝ) : ℂ) * G ((b + z * d) / (a + z * c))
      = ∫ u : ℂ, G u := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_integral_normSq_det_div_mul_comp_moebius_complex.solution

end
