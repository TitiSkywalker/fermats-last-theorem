import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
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
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_InfiniteAdeleRing_exists_schwartzMap_apply_ringEquiv_mixedSpace_eq_prod_of_polynomial_mul_gaussian

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section

open scoped SchwartzMap ContDiff ComplexConjugate Classical
open NumberField NumberField.InfinitePlace

namespace R4Joint

section Gauss

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

def q (z : H) : ℝ := -Real.pi * ‖z‖ ^ 2

def ipB : H →L[ℝ] H →L[ℝ] ℝ :=
  (isBoundedBilinearMap_inner (𝕜 := ℝ) (E := H)).toContinuousLinearMap

theorem ipB_apply (z y : H) : ipB z y = inner ℝ z y :=
  (isBoundedBilinearMap_inner (𝕜 := ℝ) (E := H)).toContinuousLinearMap_apply z y

theorem norm_ipB_apply (z : H) : ‖(ipB : H →L[ℝ] H →L[ℝ] ℝ) z‖ ≤ ‖z‖ := by
  refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg z) fun y => ?_
  rw [ipB_apply]
  exact abs_real_inner_le_norm z y

def qDeriv : H →L[ℝ] (H →L[ℝ] ℝ) := (-(2 * Real.pi)) • (ipB : H →L[ℝ] H →L[ℝ] ℝ)

theorem contDiff_q {n : WithTop ℕ∞} : ContDiff ℝ n (q : H → ℝ) :=
  contDiff_const.mul (contDiff_norm_sq ℝ)

theorem fderiv_q : fderiv ℝ (q : H → ℝ) = ⇑(qDeriv : H →L[ℝ] (H →L[ℝ] ℝ)) := by
  funext z
  have h1 : (q : H → ℝ) = fun z => (-Real.pi) * ‖z‖ ^ 2 := rfl
  rw [h1, fderiv_const_mul ((contDiff_norm_sq ℝ (n := 1)).differentiable one_ne_zero z),
    fderiv_norm_sq_apply]
  ext y
  rw [ContinuousLinearMap.smul_apply, two_smul, ContinuousLinearMap.add_apply, innerSL_apply_apply,
    qDeriv, ContinuousLinearMap.smul_apply, ContinuousLinearMap.smul_apply, ipB_apply, smul_eq_mul,
    smul_eq_mul]
  ring

theorem norm_qDeriv_apply (z : H) : ‖(qDeriv : H →L[ℝ] (H →L[ℝ] ℝ)) z‖ ≤ 2 * Real.pi * ‖z‖ := by
  rw [qDeriv, ContinuousLinearMap.smul_apply, norm_smul, Real.norm_eq_abs, abs_neg,
    abs_of_pos (by positivity)]
  exact mul_le_mul_of_nonneg_left (norm_ipB_apply z) (by positivity)

theorem norm_qDeriv_le : ‖(qDeriv : H →L[ℝ] (H →L[ℝ] ℝ))‖ ≤ 2 * Real.pi := by
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun z => ?_
  exact norm_qDeriv_apply z

theorem norm_iteratedFDeriv_q_one (z : H) : ‖iteratedFDeriv ℝ 1 (q : H → ℝ) z‖ ≤ 2 * Real.pi * ‖z‖ := by
  rw [norm_iteratedFDeriv_one, fderiv_q]
  exact norm_qDeriv_apply z

theorem norm_iteratedFDeriv_q_two (z : H) : ‖iteratedFDeriv ℝ 2 (q : H → ℝ) z‖ ≤ 2 * Real.pi := by
  rw [← norm_iteratedFDeriv_fderiv, norm_iteratedFDeriv_one, fderiv_q, ContinuousLinearMap.fderiv]
  exact norm_qDeriv_le

theorem iteratedFDeriv_q_add_three (j : ℕ) (z : H) : ‖iteratedFDeriv ℝ (j + 3) (q : H → ℝ) z‖ = 0 := by
  rw [← norm_iteratedFDeriv_fderiv, fderiv_q, ← norm_iteratedFDeriv_fderiv]
  have h : fderiv ℝ (⇑(qDeriv : H →L[ℝ] (H →L[ℝ] ℝ))) = fun _ => (qDeriv : H →L[ℝ] (H →L[ℝ] ℝ)) := by
    funext z; exact ContinuousLinearMap.fderiv _
  rw [h, iteratedFDeriv_const_of_ne (by omega), Pi.zero_apply, norm_zero]

theorem norm_iteratedFDeriv_q_le (z : H) (i : ℕ) (hi : 1 ≤ i) :
    ‖iteratedFDeriv ℝ i (q : H → ℝ) z‖ ≤ (2 * Real.pi * ‖z‖ + 2 * Real.pi + 1) ^ i := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have hz : 0 ≤ ‖z‖ := norm_nonneg z
  rcases i with _ | _ | _ | j
  · omega
  · rw [pow_one]; refine (norm_iteratedFDeriv_q_one z).trans ?_; nlinarith
  · refine (norm_iteratedFDeriv_q_two z).trans ?_
    have h1 : (1 : ℝ) ≤ 2 * Real.pi * ‖z‖ + 2 * Real.pi + 1 := by nlinarith
    calc 2 * Real.pi ≤ 2 * Real.pi * ‖z‖ + 2 * Real.pi + 1 := by nlinarith
      _ ≤ (2 * Real.pi * ‖z‖ + 2 * Real.pi + 1) ^ (0 + 1 + 1) := by
          rw [show 0 + 1 + 1 = 2 from rfl]; nlinarith
  · rw [iteratedFDeriv_q_add_three]; positivity

theorem norm_iteratedFDeriv_exp (i : ℕ) (t : ℝ) : ‖iteratedFDeriv ℝ i Real.exp t‖ = Real.exp t := by
  rw [norm_iteratedFDeriv_eq_norm_iteratedDeriv, iteratedDeriv_eq_iterate, Real.iter_deriv_exp,
    Real.norm_eq_abs, Real.abs_exp]

def gauss (z : H) : ℝ := Real.exp (q z)

theorem gauss_eq_comp : (gauss : H → ℝ) = Real.exp ∘ q := rfl

theorem contDiff_gauss {n : WithTop ℕ∞} : ContDiff ℝ n (gauss : H → ℝ) :=
  Real.contDiff_exp.comp contDiff_q

theorem norm_iteratedFDeriv_gauss_le (n : ℕ) (z : H) :
    ‖iteratedFDeriv ℝ n (gauss : H → ℝ) z‖
      ≤ n.factorial * Real.exp (q z) * (2 * Real.pi * ‖z‖ + 2 * Real.pi + 1) ^ n := by
  rw [gauss_eq_comp]
  exact norm_iteratedFDeriv_comp_le (N := (n : WithTop ℕ∞)) Real.contDiff_exp contDiff_q le_rfl z
    (fun i _ => (norm_iteratedFDeriv_exp i (q z)).le) (fun i hi _ => norm_iteratedFDeriv_q_le z i hi)

theorem one_add_pow_mul_exp_le (m : ℕ) {r : ℝ} (hr : 0 ≤ r) :
    (1 + r) ^ m * Real.exp (-Real.pi * r ^ 2) ≤ Real.exp ((m : ℝ) ^ 2 / (4 * Real.pi)) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have h1 : (1 + r) ^ m ≤ Real.exp ((m : ℝ) * r) := by
    rw [Real.exp_nat_mul]
    exact pow_le_pow_left₀ (by positivity) (by linarith [Real.add_one_le_exp r]) m
  have h2 : (m : ℝ) * r ≤ Real.pi * r ^ 2 + (m : ℝ) ^ 2 / (4 * Real.pi) := by
    have h3 : 0 ≤ Real.pi * (r - m / (2 * Real.pi)) ^ 2 := by positivity
    have h4 : Real.pi * (r - m / (2 * Real.pi)) ^ 2
        = Real.pi * r ^ 2 - m * r + (m : ℝ) ^ 2 / (4 * Real.pi) := by
      field_simp
      ring
    linarith
  calc (1 + r) ^ m * Real.exp (-Real.pi * r ^ 2)
      ≤ Real.exp ((m : ℝ) * r) * Real.exp (-Real.pi * r ^ 2) :=
        mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
    _ = Real.exp ((m : ℝ) * r - Real.pi * r ^ 2) := by rw [← Real.exp_add]; ring_nf
    _ ≤ Real.exp ((m : ℝ) ^ 2 / (4 * Real.pi)) := Real.exp_le_exp.2 (by linarith)

theorem decay_gauss (k n : ℕ) (z : H) :
    ‖z‖ ^ k * ‖iteratedFDeriv ℝ n (gauss : H → ℝ) z‖
      ≤ n.factorial * (2 * Real.pi + 1) ^ n * Real.exp (((n + k : ℕ) : ℝ) ^ 2 / (4 * Real.pi)) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  set r := ‖z‖ with hr
  have hr0 : 0 ≤ r := norm_nonneg z
  have hD : 2 * Real.pi * r + 2 * Real.pi + 1 ≤ (2 * Real.pi + 1) * (1 + r) := by nlinarith
  have hDn : (2 * Real.pi * r + 2 * Real.pi + 1) ^ n ≤ (2 * Real.pi + 1) ^ n * (1 + r) ^ n := by
    rw [← mul_pow]; exact pow_le_pow_left₀ (by positivity) hD n
  have hrk : r ^ k ≤ (1 + r) ^ k := pow_le_pow_left₀ hr0 (by linarith) k
  have key := one_add_pow_mul_exp_le (n + k) hr0
  calc r ^ k * ‖iteratedFDeriv ℝ n (gauss : H → ℝ) z‖
      ≤ r ^ k * (n.factorial * Real.exp (q z) * (2 * Real.pi * r + 2 * Real.pi + 1) ^ n) :=
        mul_le_mul_of_nonneg_left (norm_iteratedFDeriv_gauss_le n z) (by positivity)
    _ ≤ (1 + r) ^ k * (n.factorial * Real.exp (q z) * ((2 * Real.pi + 1) ^ n * (1 + r) ^ n)) := by
        gcongr
    _ = n.factorial * (2 * Real.pi + 1) ^ n * ((1 + r) ^ (n + k) * Real.exp (-Real.pi * r ^ 2)) := by
        simp only [q, pow_add]; ring
    _ ≤ n.factorial * (2 * Real.pi + 1) ^ n * Real.exp (((n + k : ℕ) : ℝ) ^ 2 / (4 * Real.pi)) :=
        mul_le_mul_of_nonneg_left key (by positivity)

variable (H) in

def gaussSchwartz : 𝓢(H, ℝ) where
  toFun := gauss
  smooth' := contDiff_gauss
  decay' k n := ⟨_, fun z => decay_gauss k n z⟩

end Gauss

section Coord

variable (F : Type) [Field F] [NumberField F]

abbrev RPl := {w : InfinitePlace F // IsReal w}

abbrev CPl := {w : InfinitePlace F // IsComplex w}

abbrev E2 := Fin 2 → mixedEmbedding.mixedSpace F

abbrev Idx := Fin 2 × (RPl F ⊕ (CPl F ⊕ CPl F))

abbrev Euc := EuclideanSpace ℝ (Idx F)

def coordFun (x : E2 F) : Idx F → ℝ := fun j =>
  match j with
  | (i, Sum.inl w) => (x i).1 w
  | (i, Sum.inr (Sum.inl w)) => ((x i).2 w).re
  | (i, Sum.inr (Sum.inr w)) => ((x i).2 w).im

def coordInv (f : Idx F → ℝ) : E2 F := fun i =>
  (fun w => f (i, Sum.inl w), fun w => ⟨f (i, Sum.inr (Sum.inl w)), f (i, Sum.inr (Sum.inr w))⟩)

def coordLinearEquiv : E2 F ≃ₗ[ℝ] (Idx F → ℝ) where
  toFun := coordFun F
  map_add' x y := by
    funext j
    rcases j with ⟨i, w | w | w⟩ <;> simp [coordFun]
  map_smul' c x := by
    funext j
    rcases j with ⟨i, w | w | w⟩ <;> simp [coordFun]
  invFun := coordInv F
  left_inv x := by
    funext i
    refine Prod.ext (funext fun w => rfl) (funext fun w => ?_)
    exact Complex.ext rfl rfl
  right_inv f := by
    funext j
    rcases j with ⟨i, w | w | w⟩ <;> rfl

def coordEquiv : E2 F ≃L[ℝ] Euc F :=
  ((coordLinearEquiv F).trans (EuclideanSpace.equiv (Idx F) ℝ).symm.toLinearEquiv).toContinuousLinearEquiv

theorem coordEquiv_apply (x : E2 F) (j : Idx F) : coordEquiv F x j = coordFun F x j := rfl

theorem norm_coordEquiv_sq (x : E2 F) :
    ‖coordEquiv F x‖ ^ 2 = ∑ i : Fin 2, ((∑ w : RPl F, ((x i).1 w) ^ 2) + ∑ w : CPl F, ‖(x i).2 w‖ ^ 2) := by
  rw [EuclideanSpace.real_norm_sq_eq, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Fintype.sum_sum_type, Fintype.sum_sum_type]
  simp only [coordEquiv_apply, coordFun]
  rw [← Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [Complex.sq_norm, Complex.normSq_apply]
  ring

def cCLM (w : InfinitePlace F) (i : Fin 2) : E2 F →L[ℝ] ℂ :=
  if hw : IsReal w then
    Complex.ofRealCLM.comp
      ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : RPl F => ℝ) ⟨w, hw⟩).comp
        ((ContinuousLinearMap.fst ℝ (RPl F → ℝ) (CPl F → ℂ)).comp
          (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => mixedEmbedding.mixedSpace F) i)))
  else
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : CPl F => ℂ) ⟨w, not_isReal_iff_isComplex.mp hw⟩).comp
      ((ContinuousLinearMap.snd ℝ (RPl F → ℝ) (CPl F → ℂ)).comp
        (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => mixedEmbedding.mixedSpace F) i))

theorem cCLM_apply_of_isReal {w : InfinitePlace F} (hw : IsReal w) (i : Fin 2) (x : E2 F) :
    cCLM F w i x = (((x i).1 ⟨w, hw⟩ : ℝ) : ℂ) := by
  simp [cCLM, hw]

theorem cCLM_apply_of_isComplex {w : InfinitePlace F} (hw : IsComplex w) (i : Fin 2) (x : E2 F) :
    cCLM F w i x = (x i).2 ⟨w, hw⟩ := by
  have hw' : ¬ IsReal w := not_isReal_iff_isComplex.mpr hw
  simp [cCLM, hw']

theorem cCLM_ringEquiv (w : InfinitePlace F) (i : Fin 2) (y : Fin 2 → InfiniteAdeleRing F) :
    cCLM F w i (fun i => InfiniteAdeleRing.ringEquiv_mixedSpace F (y i))
      = Completion.extensionEmbedding w (y i w) := by
  by_cases hw : IsReal w
  · rw [cCLM_apply_of_isReal F hw]
    simp only [InfiniteAdeleRing.ringEquiv_mixedSpace_apply]
    exact Completion.extensionEmbeddingOfIsReal_apply hw _
  · rw [cCLM_apply_of_isComplex F (not_isReal_iff_isComplex.mp hw)]
    simp only [InfiniteAdeleRing.ringEquiv_mixedSpace_apply]

theorem norm_coordEquiv_ringEquiv_sq (y : Fin 2 → InfiniteAdeleRing F) :
    ‖coordEquiv F (fun i => InfiniteAdeleRing.ringEquiv_mixedSpace F (y i))‖ ^ 2
      = ∑ i : Fin 2, ∑ w : InfinitePlace F, ‖y i w‖ ^ 2 := by
  rw [norm_coordEquiv_sq]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [NumberField.InfinitePlace.sum_eq_sum_add_sum (fun w : InfinitePlace F => ‖y i w‖ ^ 2)]
  congr 1
  · refine Finset.sum_congr rfl fun w _ => ?_
    simp only [InfiniteAdeleRing.ringEquiv_mixedSpace_apply]
    rw [← (Completion.isometry_extensionEmbeddingOfIsReal w.2).norm_map_of_map_zero (map_zero _) (y i w.1),
      Real.norm_eq_abs, sq_abs]
  · refine Finset.sum_congr rfl fun w _ => ?_
    simp only [InfiniteAdeleRing.ringEquiv_mixedSpace_apply]
    rw [(Completion.isometry_extensionEmbedding w.1).norm_map_of_map_zero (map_zero _) (y i w.1)]

end Coord

section Poly

variable (F : Type) [Field F] [NumberField F]

def evalPt (w : InfinitePlace F) (x : E2 F) : Fin 2 ⊕ Fin 2 → ℂ :=
  Sum.elim (fun i => cCLM F w i x) (fun i => conj (cCLM F w i x))

theorem hasTemperateGrowth_evalPt (w : InfinitePlace F) (j : Fin 2 ⊕ Fin 2) :
    Function.HasTemperateGrowth (fun x : E2 F => evalPt F w x j) := by
  rcases j with i | i
  · simp only [evalPt, Sum.elim_inl]
    exact (cCLM F w i).hasTemperateGrowth
  · simp only [evalPt, Sum.elim_inr]
    exact (Complex.conjCLE.toContinuousLinearMap.comp (cCLM F w i)).hasTemperateGrowth

theorem hasTemperateGrowth_eval (w : InfinitePlace F) (P : MvPolynomial (Fin 2 ⊕ Fin 2) ℂ) :
    Function.HasTemperateGrowth (fun x : E2 F => MvPolynomial.eval (evalPt F w x) P) := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    simp only [MvPolynomial.eval_C]
    exact Function.HasTemperateGrowth.const a
  | add p q hp hq =>
    simp only [map_add]
    exact hp.add hq
  | mul_X p j hp =>
    simp only [map_mul, MvPolynomial.eval_X]
    exact hp.mul (hasTemperateGrowth_evalPt F w j)

def polyFn (P : (w : InfinitePlace F) → MvPolynomial (Fin 2 ⊕ Fin 2) ℂ) (x : E2 F) : ℂ :=
  ∏ w, MvPolynomial.eval (evalPt F w x) (P w)

theorem hasTemperateGrowth_finset_prod {ι : Type*} (s : Finset ι) (f : ι → E2 F → ℂ)
    (hf : ∀ i ∈ s, Function.HasTemperateGrowth (f i)) :
    Function.HasTemperateGrowth (fun x => ∏ i ∈ s, f i x) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.prod_empty]
    exact Function.HasTemperateGrowth.const 1
  | insert a s ha ih =>
    simp only [Finset.prod_insert ha]
    exact (hf a (Finset.mem_insert_self a s)).mul
      (ih fun i hi => hf i (Finset.mem_insert_of_mem hi))

theorem hasTemperateGrowth_polyFn (P : (w : InfinitePlace F) → MvPolynomial (Fin 2 ⊕ Fin 2) ℂ) :
    Function.HasTemperateGrowth (polyFn F P) :=
  hasTemperateGrowth_finset_prod F Finset.univ (fun w x => MvPolynomial.eval (evalPt F w x) (P w))
    fun w _ => hasTemperateGrowth_eval F w (P w)

end Poly

section Assembly

variable (F : Type) [Field F] [NumberField F]

def gaussE : 𝓢(E2 F, ℂ) :=
  SchwartzMap.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM
    (SchwartzMap.compCLMOfContinuousLinearEquiv ℝ (coordEquiv F) (gaussSchwartz (Euc F)))

theorem gaussE_apply (x : E2 F) :
    gaussE F x = ((Real.exp (-Real.pi * ‖coordEquiv F x‖ ^ 2) : ℝ) : ℂ) := rfl

def jointS (P : (w : InfinitePlace F) → MvPolynomial (Fin 2 ⊕ Fin 2) ℂ) : 𝓢(E2 F, ℂ) :=
  SchwartzMap.smulLeftCLM ℂ (polyFn F P) (gaussE F)

theorem jointS_apply (P : (w : InfinitePlace F) → MvPolynomial (Fin 2 ⊕ Fin 2) ℂ) (x : E2 F) :
    jointS F P x = polyFn F P x * ((Real.exp (-Real.pi * ‖coordEquiv F x‖ ^ 2) : ℝ) : ℂ) := by
  rw [jointS, SchwartzMap.smulLeftCLM_apply_apply (hasTemperateGrowth_polyFn F P), gaussE_apply,
    smul_eq_mul]

theorem main (Φ : (w : InfinitePlace F) → (Fin 2 → w.Completion) → ℂ)
    (hΦ : ∀ w : InfinitePlace F, ∃ P : MvPolynomial (Fin 2 ⊕ Fin 2) ℂ, ∀ y : Fin 2 → w.Completion,
        Φ w y = MvPolynomial.eval
              (Sum.elim (fun i => Completion.extensionEmbedding w (y i))
                (fun i => starRingEnd ℂ (Completion.extensionEmbedding w (y i)))) P
            * Complex.exp (-(Real.pi : ℂ) * ∑ i, (((‖y i‖ ^ 2 : ℝ)) : ℂ))) :
    ∃ g : 𝓢((Fin 2 → mixedEmbedding.mixedSpace F), ℂ),
      ∀ y : Fin 2 → InfiniteAdeleRing F,
        g (fun i => InfiniteAdeleRing.ringEquiv_mixedSpace F (y i)) = ∏ w, Φ w (fun i => y i w) := by
  choose P hP using hΦ
  refine ⟨jointS F P, fun y => ?_⟩
  rw [jointS_apply]
  simp_rw [hP]
  rw [Finset.prod_mul_distrib, ← Complex.exp_sum]
  congr 1
  · unfold polyFn
    refine Finset.prod_congr rfl fun w _ => ?_
    congr 2
    funext j
    rcases j with i | i
    · simp only [evalPt, Sum.elim_inl, cCLM_ringEquiv]
    · simp only [evalPt, Sum.elim_inr, cCLM_ringEquiv]
  · rw [Complex.ofReal_exp]
    congr 1
    rw [norm_coordEquiv_ringEquiv_sq, Finset.sum_comm]
    push_cast
    rw [Finset.mul_sum]

end Assembly

end R4Joint

end

open NumberField NumberField.InfinitePlace
open scoped SchwartzMap

open scoped Classical in
theorem solution
    (F : Type) [Field F] [NumberField F]
    (Φ : (w : InfinitePlace F) → (Fin 2 → w.Completion) → ℂ)
    (_hΦ : ∀ w : InfinitePlace F, ∃ P : MvPolynomial (Fin 2 ⊕ Fin 2) ℂ, ∀ y : Fin 2 → w.Completion,
        Φ w y = MvPolynomial.eval
              (Sum.elim (fun i => Completion.extensionEmbedding w (y i))
                (fun i => starRingEnd ℂ (Completion.extensionEmbedding w (y i)))) P
            * Complex.exp (-(Real.pi : ℂ) * ∑ i, (((‖y i‖ ^ 2 : ℝ)) : ℂ))) :
    ∃ g : 𝓢((Fin 2 → mixedEmbedding.mixedSpace F), ℂ),
      ∀ y : Fin 2 → InfiniteAdeleRing F,
        g (fun i => InfiniteAdeleRing.ringEquiv_mixedSpace F (y i)) = ∏ w, Φ w (fun i => y i w) :=
  R4Joint.main F Φ _hΦ

end S_NumberField_InfiniteAdeleRing_exists_schwartzMap_apply_ringEquiv_mixedSpace_eq_prod_of_polynomial_mul_gaussian
end P2MW

-- merged from Theorems/Thm_NumberField_InfiniteAdeleRing_exists_schwartzMap_apply_ringEquiv_mixedSpace_eq_prod_of_polynomial_mul_gaussian.lean
section
set_option autoImplicit false

open NumberField NumberField.InfinitePlace
open scoped SchwartzMap

open scoped Classical in

theorem NumberField.InfiniteAdeleRing.exists_schwartzMap_apply_ringEquiv_mixedSpace_eq_prod_of_polynomial_mul_gaussian
    (F : Type) [Field F] [NumberField F]
    (Φ : (w : InfinitePlace F) → (Fin 2 → w.Completion) → ℂ)
    (_hΦ : ∀ w : InfinitePlace F, ∃ P : MvPolynomial (Fin 2 ⊕ Fin 2) ℂ, ∀ y : Fin 2 → w.Completion,
        Φ w y = MvPolynomial.eval
              (Sum.elim (fun i => Completion.extensionEmbedding w (y i))
                (fun i => starRingEnd ℂ (Completion.extensionEmbedding w (y i)))) P
            * Complex.exp (-(Real.pi : ℂ) * ∑ i, (((‖y i‖ ^ 2 : ℝ)) : ℂ))) :
    ∃ g : 𝓢((Fin 2 → mixedEmbedding.mixedSpace F), ℂ),
      ∀ y : Fin 2 → InfiniteAdeleRing F,
        g (fun i => InfiniteAdeleRing.ringEquiv_mixedSpace F (y i)) = ∏ w, Φ w (fun i => y i w) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfiniteAdeleRing_exists_schwartzMap_apply_ringEquiv_mixedSpace_eq_prod_of_polynomial_mul_gaussian.solution

end
