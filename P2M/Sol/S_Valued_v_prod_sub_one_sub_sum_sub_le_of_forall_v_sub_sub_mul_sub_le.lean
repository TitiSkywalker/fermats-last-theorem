import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Homotopy.Contractible
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Valued_v_prod_sub_one_sub_sum_sub_le_of_forall_v_sub_sub_mul_sub_le

set_option autoImplicit false

namespace ProdTaylorCore

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

lemma v_one_add_le_one {x : K} {s : Γ₀} (hs : s ≤ 1) (hx : Valued.v x ≤ s) :
    Valued.v (1 + x) ≤ 1 :=
  Valuation.map_add_le _ (by simp) (hx.trans hs)

lemma v_prod_one_add_le_one {n : ℕ} (x : Fin n → K) {s : Γ₀} (hs : s ≤ 1)
    (hx : ∀ i, Valued.v (x i) ≤ s) : Valued.v (∏ i, (1 + x i)) ≤ 1 := by
  rw [map_prod]
  exact Finset.prod_le_one' (fun i _ => v_one_add_le_one hs (hx i))

lemma v_prod_one_add_sub_one_le : ∀ {n : ℕ} (x : Fin n → K) {s : Γ₀}, s ≤ 1 →
    (∀ i, Valued.v (x i) ≤ s) → Valued.v (∏ i, (1 + x i) - 1) ≤ s
  | 0, x, s, _, _ => by simp
  | n + 1, x, s, hs, hx => by
    rw [Fin.prod_univ_castSucc]
    set P := ∏ i : Fin n, (1 + x (Fin.castSucc i)) with hP
    have hP1 : Valued.v (P - 1) ≤ s :=
      v_prod_one_add_sub_one_le (fun i => x (Fin.castSucc i)) hs (fun i => hx _)
    have hy : Valued.v (x (Fin.last n)) ≤ s := hx _
    have : P * (1 + x (Fin.last n)) - 1 = (P - 1) + ((P - 1) * x (Fin.last n) + x (Fin.last n)) := by ring
    rw [this]
    refine Valuation.map_add_le _ hP1 (Valuation.map_add_le _ ?_ hy)
    rw [map_mul]
    calc Valued.v (P - 1) * Valued.v (x (Fin.last n)) ≤ s * 1 :=
          mul_le_mul' hP1 (hy.trans hs)
      _ = s := mul_one s

lemma v_prod_one_add_sub_prod_one_add_le : ∀ {n : ℕ} (x x' : Fin n → K) {s t : Γ₀}, s ≤ 1 →
    (∀ i, Valued.v (x i) ≤ s) → (∀ i, Valued.v (x' i) ≤ s) → (∀ i, Valued.v (x i - x' i) ≤ t) →
    Valued.v (∏ i, (1 + x i) - ∏ i, (1 + x' i)) ≤ t
  | 0, x, x', s, t, _, _, _, _ => by simp
  | n + 1, x, x', s, t, hs, hx, hx', hxx' => by
    rw [Fin.prod_univ_castSucc, Fin.prod_univ_castSucc]
    set P := ∏ i : Fin n, (1 + x (Fin.castSucc i)) with hP
    set P' := ∏ i : Fin n, (1 + x' (Fin.castSucc i)) with hP'
    have hPP' : Valued.v (P - P') ≤ t :=
      v_prod_one_add_sub_prod_one_add_le (fun i => x (Fin.castSucc i)) (fun i => x' (Fin.castSucc i)) hs
        (fun i => hx _) (fun i => hx' _) (fun i => hxx' _)
    have hP'1 : Valued.v P' ≤ 1 := v_prod_one_add_le_one (fun i => x' (Fin.castSucc i)) hs (fun i => hx' _)
    have h1y : Valued.v (1 + x (Fin.last n)) ≤ 1 := v_one_add_le_one hs (hx _)
    have : P * (1 + x (Fin.last n)) - P' * (1 + x' (Fin.last n)) =
        (P - P') * (1 + x (Fin.last n)) + P' * (x (Fin.last n) - x' (Fin.last n)) := by ring
    rw [this]
    refine Valuation.map_add_le _ ?_ ?_
    · rw [map_mul]
      calc Valued.v (P - P') * Valued.v (1 + x (Fin.last n)) ≤ t * 1 := mul_le_mul' hPP' h1y
        _ = t := mul_one t
    · rw [map_mul]
      calc Valued.v P' * Valued.v (x (Fin.last n) - x' (Fin.last n)) ≤ 1 * t := mul_le_mul' hP'1 (hxx' _)
        _ = t := one_mul t

lemma v_prodRem_sub_prodRem_le : ∀ {n : ℕ} (x x' : Fin n → K) {s t : Γ₀}, s ≤ 1 →
    (∀ i, Valued.v (x i) ≤ s) → (∀ i, Valued.v (x' i) ≤ s) → (∀ i, Valued.v (x i - x' i) ≤ t) →
    Valued.v ((∏ i, (1 + x i) - 1 - ∑ i, x i) - (∏ i, (1 + x' i) - 1 - ∑ i, x' i)) ≤ t * s
  | 0, x, x', s, t, _, _, _, _ => by simp
  | n + 1, x, x', s, t, hs, hx, hx', hxx' => by
    rw [Fin.prod_univ_castSucc, Fin.prod_univ_castSucc, Fin.sum_univ_castSucc, Fin.sum_univ_castSucc]
    set P := ∏ i : Fin n, (1 + x (Fin.castSucc i)) with hP
    set P' := ∏ i : Fin n, (1 + x' (Fin.castSucc i)) with hP'
    set S := ∑ i : Fin n, x (Fin.castSucc i) with hS
    set S' := ∑ i : Fin n, x' (Fin.castSucc i) with hS'
    set y := x (Fin.last n) with hy
    set y' := x' (Fin.last n) with hy'
    have IH : Valued.v ((P - 1 - S) - (P' - 1 - S')) ≤ t * s :=
      v_prodRem_sub_prodRem_le (fun i => x (Fin.castSucc i)) (fun i => x' (Fin.castSucc i)) hs
        (fun i => hx _) (fun i => hx' _) (fun i => hxx' _)
    have hPP' : Valued.v (P - P') ≤ t :=
      v_prod_one_add_sub_prod_one_add_le (fun i => x (Fin.castSucc i)) (fun i => x' (Fin.castSucc i)) hs
        (fun i => hx _) (fun i => hx' _) (fun i => hxx' _)
    have hP1 : Valued.v (P - 1) ≤ s :=
      v_prod_one_add_sub_one_le (fun i => x (Fin.castSucc i)) hs (fun i => hx _)
    have : (P * (1 + y) - 1 - (S + y)) - (P' * (1 + y') - 1 - (S' + y')) =
        ((P - 1 - S) - (P' - 1 - S')) + ((P - 1) * (y - y') + (P - P') * y') := by ring
    rw [this]
    refine Valuation.map_add_le _ IH (Valuation.map_add_le _ ?_ ?_)
    · rw [map_mul, mul_comm t s]
      exact mul_le_mul' hP1 (hxx' _)
    · rw [map_mul]
      exact mul_le_mul' hPP' (hx' _)

end ProdTaylorCore

theorem solution
    {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]
    {n r : ℕ} (F : Fin n → Fin r → K → K) (d : Fin n → Fin r → K)
    (hd : ∀ i j, Valued.v (d i j) ≤ 1)
    (hF0 : ∀ i j, F i j 0 = 1)
    (hF : ∀ (i : Fin n) (j : Fin r) (e e' : K) (s t : Γ₀), s < 1 → Valued.v e ≤ s → Valued.v e' ≤ s →
      Valued.v (e - e') ≤ t → Valued.v (F i j e - F i j e' - d i j * (e - e')) ≤ t * s) :
    (∀ j : Fin r, (∏ i, F i j ((0 : Fin n → K) i)) - 1 - ∑ i, d i j * (0 : Fin n → K) i = 0) ∧
    ∀ (ε ε' : Fin n → K) (s t : Γ₀), s < 1 → (∀ i, Valued.v (ε i) ≤ s) → (∀ i, Valued.v (ε' i) ≤ s) →
      (∀ i, Valued.v (ε i - ε' i) ≤ t) →
      ∀ j : Fin r, Valued.v (((∏ i, F i j (ε i)) - 1 - ∑ i, d i j * ε i) - ((∏ i, F i j (ε' i)) - 1 - ∑ i, d i j * ε' i))
        ≤ t * s := by
  classical
  refine ⟨fun j => by simp [hF0], ?_⟩
  intro ε ε' s t hs hε hε' hεε' j
  have hs1 : s ≤ 1 := le_of_lt hs

  have hxle : ∀ η : Fin n → K, (∀ i, Valued.v (η i) ≤ s) → ∀ i, Valued.v (F i j (η i) - 1) ≤ s := by
    intro η hη i
    have h1 := hF i j (η i) 0 s s hs (hη i) (by simp) (by simpa using hη i)
    rw [hF0] at h1
    have : F i j (η i) - 1 = (F i j (η i) - 1 - d i j * (η i - 0)) + d i j * η i := by ring
    rw [this]
    refine Valuation.map_add_le _ (h1.trans ?_) ?_
    · calc s * s ≤ 1 * s := mul_le_mul' hs1 le_rfl
        _ = s := one_mul s
    · rw [map_mul]
      calc Valued.v (d i j) * Valued.v (η i) ≤ 1 * s := mul_le_mul' (hd i j) (hη i)
        _ = s := one_mul s

  have hxx' : ∀ i, Valued.v ((F i j (ε i) - 1) - (F i j (ε' i) - 1)) ≤ t := by
    intro i
    have h1 := hF i j (ε i) (ε' i) s t hs (hε i) (hε' i) (hεε' i)
    have : (F i j (ε i) - 1) - (F i j (ε' i) - 1) =
        (F i j (ε i) - F i j (ε' i) - d i j * (ε i - ε' i)) + d i j * (ε i - ε' i) := by ring
    rw [this]
    refine Valuation.map_add_le _ (h1.trans ?_) ?_
    · calc t * s ≤ t * 1 := mul_le_mul' le_rfl hs1
        _ = t := mul_one t
    · rw [map_mul]
      calc Valued.v (d i j) * Valued.v (ε i - ε' i) ≤ 1 * t := mul_le_mul' (hd i j) (hεε' i)
        _ = t := one_mul t

  have hE := ProdTaylorCore.v_prodRem_sub_prodRem_le (fun i => F i j (ε i) - 1) (fun i => F i j (ε' i) - 1)
    hs1 (hxle ε hε) (hxle ε' hε') hxx'
  have hp : ∀ η : Fin n → K, (∏ i, (1 + (F i j (η i) - 1))) = ∏ i, F i j (η i) :=
    fun η => Finset.prod_congr rfl (fun i _ => by ring)
  rw [hp ε, hp ε'] at hE

  have hS : Valued.v (∑ i, (F i j (ε i) - F i j (ε' i) - d i j * (ε i - ε' i))) ≤ t * s :=
    Valuation.map_sum_le _ (fun i _ => hF i j (ε i) (ε' i) s t hs (hε i) (hε' i) (hεε' i))
  have key : ((∏ i, F i j (ε i)) - 1 - ∑ i, d i j * ε i) - ((∏ i, F i j (ε' i)) - 1 - ∑ i, d i j * ε' i) =
      (((∏ i, F i j (ε i)) - 1 - ∑ i, (F i j (ε i) - 1)) - ((∏ i, F i j (ε' i)) - 1 - ∑ i, (F i j (ε' i) - 1)))
        + ∑ i, (F i j (ε i) - F i j (ε' i) - d i j * (ε i - ε' i)) := by
    simp only [mul_sub, Finset.sum_sub_distrib]
    ring
  rw [key]
  exact Valuation.map_add_le _ hE hS

end S_Valued_v_prod_sub_one_sub_sum_sub_le_of_forall_v_sub_sub_mul_sub_le
end P2MW

-- merged from Theorems/Thm_Valued_v_prod_sub_one_sub_sum_sub_le_of_forall_v_sub_sub_mul_sub_le.lean
section
set_option autoImplicit false

theorem Valued.v_prod_sub_one_sub_sum_sub_le_of_forall_v_sub_sub_mul_sub_le
    {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]
    {n r : ℕ} (F : Fin n → Fin r → K → K) (d : Fin n → Fin r → K)
    (hd : ∀ i j, Valued.v (d i j) ≤ 1)
    (hF0 : ∀ i j, F i j 0 = 1)
    (hF : ∀ (i : Fin n) (j : Fin r) (e e' : K) (s t : Γ₀), s < 1 → Valued.v e ≤ s → Valued.v e' ≤ s →
      Valued.v (e - e') ≤ t → Valued.v (F i j e - F i j e' - d i j * (e - e')) ≤ t * s) :
    (∀ j : Fin r, (∏ i, F i j ((0 : Fin n → K) i)) - 1 - ∑ i, d i j * (0 : Fin n → K) i = 0) ∧
    ∀ (ε ε' : Fin n → K) (s t : Γ₀), s < 1 → (∀ i, Valued.v (ε i) ≤ s) → (∀ i, Valued.v (ε' i) ≤ s) →
      (∀ i, Valued.v (ε i - ε' i) ≤ t) →
      ∀ j : Fin r, Valued.v (((∏ i, F i j (ε i)) - 1 - ∑ i, d i j * ε i) - ((∏ i, F i j (ε' i)) - 1 - ∑ i, d i j * ε' i))
        ≤ t * s := by p2m_exact_reverting @_root_.P2MW.S_Valued_v_prod_sub_one_sub_sum_sub_le_of_forall_v_sub_sub_mul_sub_le.solution

end
