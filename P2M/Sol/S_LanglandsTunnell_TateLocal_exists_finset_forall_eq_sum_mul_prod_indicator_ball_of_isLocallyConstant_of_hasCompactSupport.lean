import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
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
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.Haar.DistribChar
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LanglandsTunnell_TateLocalZeta
import P2M.Util

namespace P2MW.S_LanglandsTunnell_TateLocal_exists_finset_forall_eq_sum_mul_prod_indicator_ball_of_isLocallyConstant_of_hasCompactSupport

set_option autoImplicit false
set_option maxHeartbeats 1600000

open IsDedekindDomain NumberField MeasureTheory LanglandsTunnell.TateLocal

namespace SBBox

open Metric

theorem exists_uniform_of_isLocallyConstant {X : Type*} [MetricSpace X] [IsUltrametricDist X] {f : X → ℂ}
    (hf : IsLocallyConstant f) (hK : HasCompactSupport f) : ∃ r > 0, ∀ x y, dist x y < r → f x = f y := by
  classical
  have hball : ∀ x, ∃ ε > 0, ∀ y, dist y x < ε → f y = f x := fun x => by
    have ho : IsOpen {y | f y = f x} := hf.isOpen_fiber (f x)
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp ho x rfl
    exact ⟨ε, hε, fun y hy => hsub (Metric.mem_ball.mpr hy)⟩
  choose ε hε hεf using hball
  obtain ⟨t, -, hcover⟩ := (hK : IsCompact (tsupport f)).elim_nhds_subcover (fun x => Metric.ball x (ε x))
    (fun x _ => Metric.ball_mem_nhds x (hε x))
  by_cases ht : t.Nonempty
  · set r := t.inf' ht ε with hr
    have hrpos : 0 < r := (Finset.lt_inf'_iff ht).mpr fun x _ => hε x
    have hrle : ∀ z ∈ t, r ≤ ε z := fun z hz => Finset.inf'_le _ hz
    refine ⟨r, hrpos, fun x y hxy => ?_⟩
    by_cases hx : ∃ z ∈ t, dist x z < ε z
    · obtain ⟨z, hz, hxz⟩ := hx
      have hyz : dist y z < ε z :=
        calc dist y z ≤ max (dist y x) (dist x z) := dist_triangle_max y x z
          _ < ε z := max_lt (by rw [dist_comm]; exact lt_of_lt_of_le hxy (hrle z hz)) hxz
      rw [hεf z x hxz, hεf z y hyz]
    · push_neg at hx
      have hxK : x ∉ tsupport f := fun hxK => by
        obtain ⟨z, hz, hxz⟩ : ∃ z ∈ t, x ∈ Metric.ball z (ε z) := by
          simpa only [Set.mem_iUnion, exists_prop] using hcover hxK
        exact absurd (Metric.mem_ball.mp hxz) (not_lt.mpr (hx z hz))
      have hyK : y ∉ tsupport f := fun hyK => by
        obtain ⟨z, hz, hyz⟩ : ∃ z ∈ t, y ∈ Metric.ball z (ε z) := by
          simpa only [Set.mem_iUnion, exists_prop] using hcover hyK
        have hxz : dist x z < ε z :=
          calc dist x z ≤ max (dist x y) (dist y z) := dist_triangle_max x y z
            _ < ε z := max_lt (lt_of_lt_of_le hxy (hrle z hz)) (Metric.mem_ball.mp hyz)
        exact absurd hxz (not_lt.mpr (hx z hz))
      rw [image_eq_zero_of_notMem_tsupport hxK, image_eq_zero_of_notMem_tsupport hyK]
  · have hK0 : tsupport f ⊆ ∅ := by
      intro z hz
      have := hcover hz
      rw [Finset.not_nonempty_iff_eq_empty.mp ht] at this
      simp at this
    refine ⟨1, one_pos, fun x y _ => ?_⟩
    rw [image_eq_zero_of_notMem_tsupport (fun h => hK0 h), image_eq_zero_of_notMem_tsupport (fun h => hK0 h)]

variable (p : HeightOneSpectrum (𝓞 ℚ))

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)

private theorem _root_.SBBox.one_lt_absNorm : (1 : ℝ) < (Ideal.absNorm p.asIdeal : ℝ) := by
  exact_mod_cast NumberField.HeightOneSpectrum.one_lt_absNorm p

p2m_export "SBBox" "one_lt_absNorm"

theorem norm_le_zpow_iff (y : F) (N : ℤ) :
    ‖y‖ ≤ (Ideal.absNorm p.asIdeal : ℝ) ^ N ↔ Valued.v y ≤ WithZero.exp N := by
  have hb : (1 : NNReal) < (Ideal.absNorm p.asIdeal : NNReal) := by
    exact_mod_cast NumberField.HeightOneSpectrum.one_lt_absNorm p
  have hb0 : (Ideal.absNorm p.asIdeal : NNReal) ≠ 0 := ne_of_gt (lt_trans zero_lt_one hb)
  rw [NumberField.FinitePlace.norm_def]
  have hmono := WithZeroMulInt.toNNReal_strictMono hb
  have hexp : (WithZeroMulInt.toNNReal hb0) (WithZero.exp N) = (Ideal.absNorm p.asIdeal : NNReal) ^ N := by
    rw [WithZeroMulInt.toNNReal_neg_apply hb0 (WithZero.exp_ne_zero)]
    simp [WithZero.exp]
  rw [← hmono.le_iff_le, hexp]
  push_cast
  rfl

end SBBox

open SBBox Metric in
theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ)) (n : ℕ)
    (Φ : (Fin n → p.adicCompletion ℚ) → ℂ) (hΦ : IsLocallyConstant Φ) (hΦc : HasCompactSupport Φ) :
    ∃ (N : ℤ) (S : Finset (Fin n → p.adicCompletion ℚ)),
      (∀ c ∈ S, ∀ c' ∈ S, c ≠ c' →
        Disjoint {v : Fin n → p.adicCompletion ℚ | ∀ j, Valued.v (v j - c j) ≤ WithZero.exp N}
                 {v : Fin n → p.adicCompletion ℚ | ∀ j, Valued.v (v j - c' j) ≤ WithZero.exp N}) ∧
      ∀ v : Fin n → p.adicCompletion ℚ,
        Φ v = ∑ c ∈ S, Φ c * ∏ j : Fin n,
          ({x : p.adicCompletion ℚ | Valued.v (x - c j) ≤ WithZero.exp N}.indicator (fun _ => (1 : ℂ)) (v j)) := by
  classical
  set q : ℝ := (Ideal.absNorm p.asIdeal : ℝ) with hq
  have hq1 : 1 < q := by rw [hq]; exact one_lt_absNorm p
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  obtain ⟨r, hr, hunif⟩ := exists_uniform_of_isLocallyConstant hΦ hΦc
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hr (inv_lt_one_of_one_lt₀ hq1)
  refine ⟨-(m : ℤ), ?_⟩
  set ρ : ℝ := q ^ (-(m : ℤ)) with hρdef
  have hρ : ρ = (q⁻¹) ^ m := by rw [hρdef, zpow_neg, zpow_natCast, inv_pow]
  have hρr : ρ < r := by rw [hρ]; exact hm
  have hρ0 : 0 < ρ := by rw [hρdef]; exact zpow_pos hq0 _

  have hball : ∀ (c x : p.adicCompletion ℚ),
      x ∈ {y : p.adicCompletion ℚ | Valued.v (y - c) ≤ WithZero.exp (-(m : ℤ))} ↔ dist x c ≤ ρ := by
    intro c x
    rw [Set.mem_setOf_eq, dist_eq_norm, hρdef, hq, norm_le_zpow_iff]
  have hbox : ∀ c : Fin n → p.adicCompletion ℚ,
      {v : Fin n → p.adicCompletion ℚ | ∀ j, Valued.v (v j - c j) ≤ WithZero.exp (-(m : ℤ))} = closedBall c ρ := by
    intro c; ext v
    rw [Set.mem_setOf_eq, mem_closedBall, dist_pi_le_iff hρ0.le]
    exact forall_congr' (fun j => hball (c j) (v j))
  have hprod : ∀ (c v : Fin n → p.adicCompletion ℚ),
      (∏ j : Fin n, ({x : p.adicCompletion ℚ | Valued.v (x - c j) ≤ WithZero.exp (-(m : ℤ))}.indicator
          (fun _ => (1 : ℂ)) (v j))) = (closedBall c ρ).indicator (fun _ => (1 : ℂ)) v := by
    intro c v
    by_cases hv : v ∈ closedBall c ρ
    · rw [Set.indicator_of_mem hv]
      refine Finset.prod_eq_one (fun j _ => ?_)
      rw [Set.indicator_of_mem ((hball (c j) (v j)).2 ((dist_pi_le_iff hρ0.le).1 (mem_closedBall.1 hv) j))]
    · rw [Set.indicator_of_notMem hv]
      have : ∃ j, ¬ dist (v j) (c j) ≤ ρ := by
        by_contra h
        push_neg at h
        exact hv (mem_closedBall.2 ((dist_pi_le_iff hρ0.le).2 h))
      obtain ⟨j, hj⟩ := this
      exact Finset.prod_eq_zero (Finset.mem_univ j) (Set.indicator_of_notMem (fun h => hj ((hball (c j) (v j)).1 h)) _)

  obtain ⟨t, -, hcover⟩ := (hΦc : IsCompact (tsupport Φ)).elim_nhds_subcover (fun x => closedBall x ρ)
    (fun x _ => closedBall_mem_nhds x hρ0)
  set T : Finset (Set (Fin n → p.adicCompletion ℚ)) := t.image (fun x => closedBall x ρ) with hT
  let ctr : Set (Fin n → p.adicCompletion ℚ) → (Fin n → p.adicCompletion ℚ) := fun B =>
    if h : ∃ x, closedBall x ρ = B then h.choose else 0
  have hctr : ∀ B ∈ T, closedBall (ctr B) ρ = B := by
    intro B hB
    obtain ⟨x, -, hx⟩ := Finset.mem_image.1 hB
    have h : ∃ x, closedBall x ρ = B := ⟨x, hx⟩
    simp only [ctr, dif_pos h]
    exact h.choose_spec
  refine ⟨T.image ctr, ?_, ?_⟩
  ·
    intro c hc c' hc' hne
    rw [hbox, hbox]
    obtain ⟨B, hB, rfl⟩ := Finset.mem_image.1 hc
    obtain ⟨B', hB', rfl⟩ := Finset.mem_image.1 hc'
    rcases IsUltrametricDist.closedBall_eq_or_disjoint (ctr B) (ctr B') ρ with h | h
    · exfalso
      apply hne
      have hBB : B = B' := by rw [← hctr B hB, ← hctr B' hB', h]
      subst hBB
      rfl
    · exact h
  · intro v
    simp_rw [hprod]
    by_cases hv : ∃ c ∈ T.image ctr, v ∈ closedBall c ρ
    · obtain ⟨c₀, hc₀, hv₀⟩ := hv
      rw [Finset.sum_eq_single_of_mem c₀ hc₀]
      · rw [Set.indicator_of_mem hv₀, mul_one]
        exact (hunif v c₀ (lt_of_le_of_lt (mem_closedBall.1 hv₀) hρr)).symm ▸ rfl
      · intro c hc hne
        obtain ⟨B, hB, rfl⟩ := Finset.mem_image.1 hc
        obtain ⟨B₀, hB₀, rfl⟩ := Finset.mem_image.1 hc₀
        rcases IsUltrametricDist.closedBall_eq_or_disjoint (ctr B) (ctr B₀) ρ with h | h
        · exfalso
          apply hne
          have hBB : B = B₀ := by rw [← hctr B hB, ← hctr B₀ hB₀, h]
          subst hBB
          rfl
        · rw [Set.indicator_of_notMem (Set.disjoint_right.1 h hv₀), mul_zero]
    · push_neg at hv
      have hzero : ∀ c ∈ T.image ctr, Φ c * (closedBall c ρ).indicator (fun _ => (1 : ℂ)) v = 0 := by
        intro c hc
        rw [Set.indicator_of_notMem (hv c hc), mul_zero]
      rw [Finset.sum_eq_zero hzero]
      apply image_eq_zero_of_notMem_tsupport
      intro hvs
      obtain ⟨x, hx, hvx⟩ : ∃ x ∈ t, v ∈ closedBall x ρ := by
        simpa only [Set.mem_iUnion, exists_prop] using hcover hvs
      have hB : closedBall x ρ ∈ T := Finset.mem_image.2 ⟨x, hx, rfl⟩
      apply hv (ctr (closedBall x ρ)) (Finset.mem_image.2 ⟨_, hB, rfl⟩)
      rw [hctr _ hB]
      exact hvx

end S_LanglandsTunnell_TateLocal_exists_finset_forall_eq_sum_mul_prod_indicator_ball_of_isLocallyConstant_of_hasCompactSupport
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_TateLocal_exists_finset_forall_eq_sum_mul_prod_indicator_ball_of_isLocallyConstant_of_hasCompactSupport.lean
section
set_option autoImplicit false

open IsDedekindDomain NumberField MeasureTheory LanglandsTunnell.TateLocal

theorem LanglandsTunnell.TateLocal.exists_finset_forall_eq_sum_mul_prod_indicator_ball_of_isLocallyConstant_of_hasCompactSupport
    (p : HeightOneSpectrum (𝓞 ℚ)) (n : ℕ)
    (Φ : (Fin n → p.adicCompletion ℚ) → ℂ) (hΦ : IsLocallyConstant Φ) (hΦc : HasCompactSupport Φ) :
    ∃ (N : ℤ) (S : Finset (Fin n → p.adicCompletion ℚ)),
      (∀ c ∈ S, ∀ c' ∈ S, c ≠ c' →
        Disjoint {v : Fin n → p.adicCompletion ℚ | ∀ j, Valued.v (v j - c j) ≤ WithZero.exp N}
                 {v : Fin n → p.adicCompletion ℚ | ∀ j, Valued.v (v j - c' j) ≤ WithZero.exp N}) ∧
      ∀ v : Fin n → p.adicCompletion ℚ,
        Φ v = ∑ c ∈ S, Φ c * ∏ j : Fin n,
          ({x : p.adicCompletion ℚ | Valued.v (x - c j) ≤ WithZero.exp N}.indicator (fun _ => (1 : ℂ)) (v j)) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_TateLocal_exists_finset_forall_eq_sum_mul_prod_indicator_ball_of_isLocallyConstant_of_hasCompactSupport.solution

end
