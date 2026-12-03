import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecificLimits.RCLike
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_exists_norm_le_of_continuousOn_of_exp_eq_of_tendsto

set_option autoImplicit false

namespace P2mLogBranch

open Filter Topology Complex

theorem main {Λ ℓ : ℝ → ℂ} {a : ℝ} {c : ℂ} (hΛ : ContinuousOn Λ (Set.Ioi a))
    (hexp : ∀ s : ℝ, a < s → Complex.exp (Λ s) = ℓ s)
    (hlim : Filter.Tendsto ℓ (nhdsWithin a (Set.Ioi a)) (nhds c)) (hc : c ≠ 0) :
    ∃ C δ : ℝ, 0 < δ ∧ ∀ s : ℝ, a < s → s < a + δ → ‖Λ s‖ ≤ C := by

  have hcpos : 0 < ‖c‖ := norm_pos_iff.mpr hc
  obtain ⟨δ, hδ, hδball⟩ : ∃ δ > 0, ∀ s : ℝ, a < s → s < a + δ → ‖ℓ s - c‖ < ‖c‖ / 2 := by
    rw [Metric.tendsto_nhdsWithin_nhds] at hlim
    obtain ⟨δ, hδ, h⟩ := hlim (‖c‖ / 2) (half_pos hcpos)
    refine ⟨δ, hδ, fun s hs hsδ => ?_⟩
    have h' := h (Set.mem_Ioi.mpr hs) (by
      rw [Real.dist_eq, abs_of_pos (by linarith)]
      linarith)
    rwa [dist_eq_norm] at h'

  set w : ℝ → ℂ := fun s => ℓ s / c with hw
  set Λ' : ℝ → ℂ := fun s => Complex.log (w s) + Complex.log c with hΛ'
  have hwball : ∀ s : ℝ, a < s → s < a + δ → ‖w s - 1‖ < 1 / 2 := by
    intro s hs hsδ
    have h1 : w s - 1 = (ℓ s - c) / c := by
      rw [hw]
      field_simp
    rw [h1, norm_div, div_lt_iff₀ hcpos]
    have := hδball s hs hsδ
    linarith
  have hw0 : ∀ s : ℝ, a < s → s < a + δ → w s ≠ 0 := by
    intro s hs hsδ h0
    have := hwball s hs hsδ
    rw [h0, zero_sub, norm_neg, norm_one] at this
    linarith
  have hexp' : ∀ s : ℝ, a < s → s < a + δ → Complex.exp (Λ' s) = ℓ s := by
    intro s hs hsδ
    rw [hΛ', Complex.exp_add, Complex.exp_log (hw0 s hs hsδ), Complex.exp_log hc, hw]
    field_simp
  have hbound' : ∀ s : ℝ, a < s → s < a + δ → ‖Λ' s‖ ≤ 3 / 4 + ‖Complex.log c‖ := by
    intro s hs hsδ
    have h1 : ‖Complex.log (w s)‖ ≤ 3 / 4 := by
      have h2 := Complex.norm_log_one_add_half_le_self (z := w s - 1) (hwball s hs hsδ).le
      rw [add_sub_cancel] at h2
      have := hwball s hs hsδ
      linarith
    calc ‖Λ' s‖ ≤ ‖Complex.log (w s)‖ + ‖Complex.log c‖ := norm_add_le _ _
      _ ≤ 3 / 4 + ‖Complex.log c‖ := by linarith

  have hℓcont : ContinuousOn ℓ (Set.Ioi a) := by
    have : ContinuousOn (fun s => Complex.exp (Λ s)) (Set.Ioi a) := hΛ.cexp
    exact this.congr fun s hs => (hexp s hs).symm
  have hΛ'cont : ContinuousOn Λ' (Set.Ioo a (a + δ)) := by
    apply ContinuousOn.add _ continuousOn_const
    have hwcont : ContinuousOn w (Set.Ioo a (a + δ)) :=
      (hℓcont.mono Set.Ioo_subset_Ioi_self).div_const c
    refine ContinuousOn.comp (s := Set.Ioo a (a + δ)) (t := slitPlane) (g := Complex.log) ?_ hwcont ?_
    · intro z hz
      exact (continuousAt_clog hz).continuousWithinAt
    · intro s hs
      have h := Complex.mem_slitPlane_of_norm_lt_one (z := w s - 1)
        (by linarith [hwball s hs.1 hs.2])
      rwa [add_sub_cancel] at h

  set d : ℝ → ℂ := fun s => Λ s - Λ' s with hd
  have hdint : ∀ s : ℝ, a < s → s < a + δ → ∃ n : ℤ, d s = n * (2 * Real.pi * Complex.I) := by
    intro s hs hsδ
    have h1 : Complex.exp (d s) = 1 := by
      rw [hd]
      simp only
      rw [Complex.exp_sub, hexp s hs, hexp' s hs hsδ, div_self]
      rw [← hexp s hs]
      exact Complex.exp_ne_zero _
    exact Complex.exp_eq_one_iff.mp h1
  have hdcont : ContinuousOn d (Set.Ioo a (a + δ)) := (hΛ.mono Set.Ioo_subset_Ioi_self).sub hΛ'cont

  set f : ℝ → ℝ := fun s => (d s).im / (2 * Real.pi) with hf
  have hfcont : ContinuousOn f (Set.Ioo a (a + δ)) := by
    refine ContinuousOn.div_const ?_ _
    exact Complex.continuous_im.comp_continuousOn hdcont
  have hfint : ∀ s : ℝ, a < s → s < a + δ → ∃ n : ℤ, f s = n ∧ d s = n * (2 * Real.pi * Complex.I) := by
    intro s hs hsδ
    obtain ⟨n, hn⟩ := hdint s hs hsδ
    refine ⟨n, ?_, hn⟩
    rw [hf]
    simp only
    rw [hn]
    simp only [Complex.mul_im, Complex.intCast_re, Complex.intCast_im, Complex.mul_re,
      Complex.re_ofNat, Complex.ofReal_re, Complex.im_ofNat, Complex.ofReal_im, mul_zero, sub_zero,
      Complex.I_re, Complex.I_im, zero_mul, add_zero, mul_one]
    field_simp
  have hfconst : ∀ s₁ s₂ : ℝ, a < s₁ → s₁ < a + δ → a < s₂ → s₂ < a + δ → f s₁ = f s₂ := by
    intro s₁ s₂ h1 h1' h2 h2'
    obtain ⟨n₁, hn₁, -⟩ := hfint s₁ h1 h1'
    obtain ⟨n₂, hn₂, -⟩ := hfint s₂ h2 h2'
    by_contra hne
    rw [hn₁, hn₂] at hne
    have hne' : n₁ ≠ n₂ := fun h => hne (by rw [h])

    set y : ℝ := (min n₁ n₂ : ℤ) + 1 / 2 with hy
    have hymem : y ∈ Set.uIcc (f s₁) (f s₂) := by
      rw [hn₁, hn₂, Set.mem_uIcc]
      rcases lt_or_gt_of_ne hne' with h | h
      · left
        have : min n₁ n₂ = n₁ := min_eq_left h.le
        rw [hy, this]
        constructor
        · linarith
        · have : (n₁ : ℝ) + 1 ≤ n₂ := by exact_mod_cast h
          linarith
      · right
        have : min n₁ n₂ = n₂ := min_eq_right h.le
        rw [hy, this]
        constructor
        · linarith
        · have : (n₂ : ℝ) + 1 ≤ n₁ := by exact_mod_cast h
          linarith
    have hsub : Set.uIcc s₁ s₂ ⊆ Set.Ioo a (a + δ) := by
      intro t ht
      rw [Set.mem_uIcc] at ht
      constructor
      · rcases ht with h | h <;> linarith [h.1]
      · rcases ht with h | h <;> linarith [h.2]
    obtain ⟨t, ht, hft⟩ := intermediate_value_uIcc (hfcont.mono hsub) hymem
    obtain ⟨n, hn, -⟩ := hfint t (hsub ht).1 (hsub ht).2
    rw [hn, hy] at hft

    have h2 : (2 * n : ℤ) = 2 * min n₁ n₂ + 1 := by
      have : (2 : ℝ) * n = 2 * (min n₁ n₂ : ℤ) + 1 := by rw [hft]; ring
      exact_mod_cast this
    omega

  set s₀ : ℝ := a + δ / 2 with hs₀
  have hs₀a : a < s₀ := by rw [hs₀]; linarith
  have hs₀δ : s₀ < a + δ := by rw [hs₀]; linarith
  refine ⟨3 / 4 + ‖Complex.log c‖ + ‖d s₀‖, δ, hδ, fun s hs hsδ => ?_⟩
  have hds : d s = d s₀ := by
    obtain ⟨n, hn, hdn⟩ := hfint s hs hsδ
    obtain ⟨n₀, hn₀, hdn₀⟩ := hfint s₀ hs₀a hs₀δ
    have := hfconst s s₀ hs hsδ hs₀a hs₀δ
    rw [hn, hn₀] at this
    have hnn : n = n₀ := by exact_mod_cast this
    rw [hdn, hdn₀, hnn]
  have hΛeq : Λ s = Λ' s + d s := by rw [hd]; simp
  rw [hΛeq, hds]
  calc ‖Λ' s + d s₀‖ ≤ ‖Λ' s‖ + ‖d s₀‖ := norm_add_le _ _
    _ ≤ 3 / 4 + ‖Complex.log c‖ + ‖d s₀‖ := by linarith [hbound' s hs hsδ]

end P2mLogBranch

theorem solution
    {Λ ℓ : ℝ → ℂ} {a : ℝ} {c : ℂ} (hΛ : ContinuousOn Λ (Set.Ioi a))
    (hexp : ∀ s : ℝ, a < s → Complex.exp (Λ s) = ℓ s)
    (hlim : Filter.Tendsto ℓ (nhdsWithin a (Set.Ioi a)) (nhds c)) (hc : c ≠ 0) :
    ∃ C δ : ℝ, 0 < δ ∧ ∀ s : ℝ, a < s → s < a + δ → ‖Λ s‖ ≤ C :=
  P2mLogBranch.main hΛ hexp hlim hc

end S_Complex_exists_norm_le_of_continuousOn_of_exp_eq_of_tendsto
end P2MW

-- merged from Theorems/Thm_Complex_exists_norm_le_of_continuousOn_of_exp_eq_of_tendsto.lean
section
set_option autoImplicit false

theorem Complex.exists_norm_le_of_continuousOn_of_exp_eq_of_tendsto
    {Λ ℓ : ℝ → ℂ} {a : ℝ} {c : ℂ} (hΛ : ContinuousOn Λ (Set.Ioi a))
    (hexp : ∀ s : ℝ, a < s → Complex.exp (Λ s) = ℓ s)
    (hlim : Filter.Tendsto ℓ (nhdsWithin a (Set.Ioi a)) (nhds c)) (hc : c ≠ 0) :
    ∃ C δ : ℝ, 0 < δ ∧ ∀ s : ℝ, a < s → s < a + δ → ‖Λ s‖ ≤ C := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_norm_le_of_continuousOn_of_exp_eq_of_tendsto.solution

end
