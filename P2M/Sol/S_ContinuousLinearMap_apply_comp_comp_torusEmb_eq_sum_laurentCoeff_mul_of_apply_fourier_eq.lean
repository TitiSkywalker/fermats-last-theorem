import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Function.ContinuousMapDense
import Mathlib.MeasureTheory.Function.L2Space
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
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ContinuousLinearMap_apply_comp_comp_torusEmb_eq_sum_laurentCoeff_mul_of_apply_fourier_eq

set_option autoImplicit false

open MeasureTheory

open scoped Pointwise in
open LaurentPolynomial in

private lemma support_TT_pow (k : ℕ) :
    (((T 1 + T (-1)) ^ k : LaurentPolynomial ℂ)).coeff.support ⊆ Finset.Icc (-(k : ℤ)) k := by
  classical
  induction k with
  | zero =>
    intro m hm
    rw [pow_zero, AddMonoidAlgebra.one_def, AddMonoidAlgebra.coeff_single,
      Finsupp.support_single_ne_zero _ one_ne_zero, Finset.mem_singleton] at hm
    subst hm
    simp
  | succ k ih =>
    intro m hm
    rw [pow_succ] at hm
    have h := AddMonoidAlgebra.support_coeff_mul_subset _ _ hm
    rw [Finset.mem_add] at h
    obtain ⟨a, ha, b, hb, rfl⟩ := h
    have ha' := ih ha
    have hb' : b = 1 ∨ b = -1 := by
      rw [AddMonoidAlgebra.coeff_add] at hb
      have hb2 := Finsupp.support_add hb
      rw [Finset.mem_union] at hb2
      rcases hb2 with h1 | h1
      · exact Or.inl (Finset.mem_singleton.mp
          (Finsupp.support_single_subset (h1 : b ∈ (Finsupp.single (1 : ℤ) (1 : ℂ)).support)))
      · exact Or.inr (Finset.mem_singleton.mp
          (Finsupp.support_single_subset (h1 : b ∈ (Finsupp.single (-1 : ℤ) (1 : ℂ)).support)))
    rw [Finset.mem_Icc] at ha' ⊢
    push_cast
    rcases hb' with rfl | rfl <;> omega

open LaurentPolynomial in

private lemma TT_pow_eval (k : ℕ) (θ : AddCircle (1 : ℝ)) :
    ((fourier 1 θ : ℂ) + fourier (-1) θ) ^ k =
      ∑ m ∈ Finset.Icc (-(k : ℤ)) k, ((T 1 + T (-1)) ^ k : LaurentPolynomial ℂ).coeff m * fourier m θ := by
  classical
  let χ : Multiplicative ℤ →* ℂ :=
    { toFun := fun m => fourier (Multiplicative.toAdd m) θ
      map_one' := by simp
      map_mul' := fun a b => by simp }
  let φ : LaurentPolynomial ℂ →ₐ[ℂ] ℂ := AddMonoidAlgebra.lift ℂ ℂ ℤ χ
  have hφT : ∀ n : ℤ, φ (T n) = fourier n θ := by
    intro n
    show AddMonoidAlgebra.lift ℂ ℂ ℤ χ (AddMonoidAlgebra.single n 1) = _
    rw [AddMonoidAlgebra.lift_single, one_smul]
    rfl
  have hφf : ∀ f : LaurentPolynomial ℂ, φ f = ∑ m ∈ f.coeff.support, f.coeff m * fourier m θ := by
    intro f
    show AddMonoidAlgebra.lift ℂ ℂ ℤ χ f = _
    rw [AddMonoidAlgebra.lift_apply]
    simp only [Finsupp.sum, smul_eq_mul]
    rfl
  calc ((fourier 1 θ : ℂ) + fourier (-1) θ) ^ k = φ ((T 1 + T (-1)) ^ k) := by
          rw [map_pow, map_add, hφT, hφT]
    _ = ∑ m ∈ ((T 1 + T (-1)) ^ k : LaurentPolynomial ℂ).coeff.support,
          ((T 1 + T (-1)) ^ k : LaurentPolynomial ℂ).coeff m * fourier m θ := hφf _
    _ = _ := Finset.sum_subset (support_TT_pow k) (fun m _ hm => by
          have : ((T 1 + T (-1)) ^ k : LaurentPolynomial ℂ).coeff m = 0 := by simpa using hm
          rw [this, zero_mul])

theorem solution
    {ιL : Type} (d : ℕ) (XK : Set (Fin d → ℂ × ℂ)) (X : Set (ιL → ℂ × ℂ))
    (emb : C((Fin d → AddCircle (1 : ℝ)), XK))
    (hemb : ∀ (θ : Fin d → AddCircle (1 : ℝ)) (i : Fin d),
      ((emb θ : XK) : Fin d → ℂ × ℂ) i = ((fourier 1 (θ i) : ℂ), (fourier (-1) (θ i) : ℂ)))
    (w' : Fin d → ιL) (ρ s ζ N : Fin d → ℂ) (hN : ∀ i : Fin d, N i ≠ 0)
    (bc : C(XK, X))
    (hbc1 : ∀ (x : XK) (i : Fin d), (((bc x : X) : ιL → ℂ × ℂ) (w' i)).1 =
      ρ i * s i * ((((x : XK) : Fin d → ℂ × ℂ) i).1 + (((x : XK) : Fin d → ℂ × ℂ) i).2))
    (hbc2 : ∀ (x : XK) (i : Fin d), (((bc x : X) : ιL → ℂ × ℂ) (w' i)).2 =
      N i * ζ i + ((((x : XK) : Fin d → ℂ × ℂ) i).1 * (((x : XK) : Fin d → ℂ × ℂ) i).2 - 1))
    (μ : C((Fin d → AddCircle (1 : ℝ)), ℂ) →L[ℂ] ℂ) (c : (Fin d → ℤ) → ℂ)
    (hc : ∀ (n : Fin d → ℤ) (e : C((Fin d → AddCircle (1 : ℝ)), ℂ)),
        (∀ θ, e θ = ∏ i, fourier (n i) (θ i)) → μ e = c n)
    (ks js : Fin d → ℕ) (g : C(X, ℂ))
    (hg : ∀ x : X, g x = ∏ i : Fin d,
      (((x : X) : ιL → ℂ × ℂ) (w' i)).1 ^ ks i * ((N i)⁻¹ * (((x : X) : ιL → ℂ × ℂ) (w' i)).2) ^ js i) :
    μ ((g.comp bc).comp emb) =
      ∑ n ∈ Fintype.piFinset (fun i : Fin d => Finset.Icc (-(ks i : ℤ)) (ks i)),
        (∏ i : Fin d, (ρ i * s i) ^ ks i * ζ i ^ js i *
          ((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ ks i : LaurentPolynomial ℂ).coeff (n i)) * c n := by
  classical

  let e : (Fin d → ℤ) → C((Fin d → AddCircle (1 : ℝ)), ℂ) := fun n =>
    ⟨fun θ => ∏ i, fourier (n i) (θ i),
      continuous_finsetProd _ fun i _ => (fourier (n i)).continuous.comp (continuous_apply i)⟩
  have he : ∀ (n : Fin d → ℤ) (θ : Fin d → AddCircle (1 : ℝ)), e n θ = ∏ i, fourier (n i) (θ i) :=
    fun n θ => rfl

  have hfun : (g.comp bc).comp emb =
      ∑ n ∈ Fintype.piFinset (fun i : Fin d => Finset.Icc (-(ks i : ℤ)) (ks i)),
        (∏ i : Fin d, (ρ i * s i) ^ ks i * ζ i ^ js i *
          ((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ ks i : LaurentPolynomial ℂ).coeff (n i)) • e n := by
    ext θ
    rw [ContinuousMap.comp_apply, ContinuousMap.comp_apply, hg, ContinuousMap.coe_sum, Finset.sum_apply]
    simp only [ContinuousMap.coe_smul, Pi.smul_apply, smul_eq_mul, he]
    have h1 : ∀ i : Fin d, ((((bc (emb θ)) : X) : ιL → ℂ × ℂ) (w' i)).1 =
        ρ i * s i * ((fourier 1 (θ i) : ℂ) + fourier (-1) (θ i)) := by
      intro i; rw [hbc1, hemb]
    have h2 : ∀ i : Fin d, (N i)⁻¹ * ((((bc (emb θ)) : X) : ιL → ℂ × ℂ) (w' i)).2 = ζ i := by
      intro i
      rw [hbc2, hemb]
      have h12 : (fourier 1 (θ i) : ℂ) * fourier (-1) (θ i) = 1 := by
        rw [← fourier_add]; simp
      simp only [h12, sub_self, add_zero]
      rw [← mul_assoc, inv_mul_cancel₀ (hN i), one_mul]
    simp_rw [h1, h2]
    calc ∏ i : Fin d, (ρ i * s i * ((fourier 1 (θ i) : ℂ) + fourier (-1) (θ i))) ^ ks i * ζ i ^ js i
        = ∏ i : Fin d, ∑ m ∈ Finset.Icc (-(ks i : ℤ)) (ks i),
            (ρ i * s i) ^ ks i * ζ i ^ js i *
              (((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ ks i : LaurentPolynomial ℂ).coeff m *
                fourier m (θ i)) := by
          refine Finset.prod_congr rfl fun i _ => ?_
          rw [mul_pow, TT_pow_eval, Finset.mul_sum, Finset.sum_mul]
          exact Finset.sum_congr rfl fun m _ => by ring
      _ = ∑ n ∈ Fintype.piFinset (fun i : Fin d => Finset.Icc (-(ks i : ℤ)) (ks i)),
            ∏ i : Fin d, (ρ i * s i) ^ ks i * ζ i ^ js i *
              (((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ ks i : LaurentPolynomial ℂ).coeff (n i) *
                fourier (n i) (θ i)) := Finset.prod_univ_sum _ _
      _ = _ := by
          refine Finset.sum_congr rfl fun n _ => ?_
          rw [← Finset.prod_mul_distrib]
          exact Finset.prod_congr rfl fun i _ => by ring
  rw [hfun, map_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [map_smul, hc n (e n) (he n), smul_eq_mul]

end S_ContinuousLinearMap_apply_comp_comp_torusEmb_eq_sum_laurentCoeff_mul_of_apply_fourier_eq
end P2MW

-- merged from Theorems/Thm_ContinuousLinearMap_apply_comp_comp_torusEmb_eq_sum_laurentCoeff_mul_of_apply_fourier_eq.lean
section
set_option autoImplicit false

open MeasureTheory

theorem ContinuousLinearMap.apply_comp_comp_torusEmb_eq_sum_laurentCoeff_mul_of_apply_fourier_eq
    {ιL : Type} (d : ℕ) (XK : Set (Fin d → ℂ × ℂ)) (X : Set (ιL → ℂ × ℂ))
    (emb : C((Fin d → AddCircle (1 : ℝ)), XK))
    (hemb : ∀ (θ : Fin d → AddCircle (1 : ℝ)) (i : Fin d),
      ((emb θ : XK) : Fin d → ℂ × ℂ) i = ((fourier 1 (θ i) : ℂ), (fourier (-1) (θ i) : ℂ)))
    (w' : Fin d → ιL) (ρ s ζ N : Fin d → ℂ) (hN : ∀ i : Fin d, N i ≠ 0)
    (bc : C(XK, X))
    (hbc1 : ∀ (x : XK) (i : Fin d), (((bc x : X) : ιL → ℂ × ℂ) (w' i)).1 =
      ρ i * s i * ((((x : XK) : Fin d → ℂ × ℂ) i).1 + (((x : XK) : Fin d → ℂ × ℂ) i).2))
    (hbc2 : ∀ (x : XK) (i : Fin d), (((bc x : X) : ιL → ℂ × ℂ) (w' i)).2 =
      N i * ζ i + ((((x : XK) : Fin d → ℂ × ℂ) i).1 * (((x : XK) : Fin d → ℂ × ℂ) i).2 - 1))
    (μ : C((Fin d → AddCircle (1 : ℝ)), ℂ) →L[ℂ] ℂ) (c : (Fin d → ℤ) → ℂ)
    (hc : ∀ (n : Fin d → ℤ) (e : C((Fin d → AddCircle (1 : ℝ)), ℂ)),
        (∀ θ, e θ = ∏ i, fourier (n i) (θ i)) → μ e = c n)
    (ks js : Fin d → ℕ) (g : C(X, ℂ))
    (hg : ∀ x : X, g x = ∏ i : Fin d,
      (((x : X) : ιL → ℂ × ℂ) (w' i)).1 ^ ks i * ((N i)⁻¹ * (((x : X) : ιL → ℂ × ℂ) (w' i)).2) ^ js i) :
    μ ((g.comp bc).comp emb) =
      ∑ n ∈ Fintype.piFinset (fun i : Fin d => Finset.Icc (-(ks i : ℤ)) (ks i)),
        (∏ i : Fin d, (ρ i * s i) ^ ks i * ζ i ^ js i *
          ((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ ks i : LaurentPolynomial ℂ).coeff (n i)) * c n := by p2m_exact_reverting @_root_.P2MW.S_ContinuousLinearMap_apply_comp_comp_torusEmb_eq_sum_laurentCoeff_mul_of_apply_fourier_eq.solution

end
