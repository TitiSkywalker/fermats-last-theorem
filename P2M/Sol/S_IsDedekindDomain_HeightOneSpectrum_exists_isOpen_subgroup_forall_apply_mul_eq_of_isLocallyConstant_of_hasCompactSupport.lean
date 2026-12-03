import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.RingTheory.Bialgebra.Equiv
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

namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_exists_isOpen_subgroup_forall_apply_mul_eq_of_isLocallyConstant_of_hasCompactSupport

set_option autoImplicit false

open NumberField IsDedekindDomain

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (Φ : (v.adicCompletion K) × (v.adicCompletion K) → ℂ)
    (hΦ : IsLocallyConstant Φ) (hΦc : HasCompactSupport Φ) (hΦ0 : ∀ p, Φ p ≠ 0 → p.1 ≠ 0 ∧ p.2 ≠ 0) :
    ∃ U : Subgroup (v.adicCompletion K)ˣ, IsOpen (U : Set (v.adicCompletion K)ˣ) ∧
      ∀ t ∈ U, ∀ b z : v.adicCompletion K, Φ (b * (t : v.adicCompletion K), z) = Φ (b, z)  := by
  classical

  have hS : tsupport Φ = Function.support Φ := by
    rw [tsupport, closure_eq_iff_isClosed]
    have : Function.support Φ = {x | Φ x = 0}ᶜ := by ext x; simp [Function.mem_support]
    rw [this]
    exact (hΦ.isOpen_fiber 0).isClosed_compl

  have hK : IsCompact (tsupport Φ) := hΦc
  have hV : ∀ᶠ t : (v.adicCompletion K)ˣ in nhds 1, ∀ q ∈ tsupport Φ,
      Φ (q.1 * (t : v.adicCompletion K), q.2) = Φ q := by
    refine hK.eventually_forall_of_forall_eventually fun q _ => ?_

    have hc : Continuous fun w : (v.adicCompletion K)ˣ × ((v.adicCompletion K) × (v.adicCompletion K)) =>
        ((w.2.1 * (w.1 : v.adicCompletion K), w.2.2) : (v.adicCompletion K) × (v.adicCompletion K)) :=
      ((continuous_fst.comp continuous_snd).mul (Units.continuous_val.comp continuous_fst)).prodMk
        (continuous_snd.comp continuous_snd)
    have ht : Filter.Tendsto (fun w : (v.adicCompletion K)ˣ × ((v.adicCompletion K) × (v.adicCompletion K)) =>
        ((w.2.1 * (w.1 : v.adicCompletion K), w.2.2) : (v.adicCompletion K) × (v.adicCompletion K)))
        (nhds (1, q)) (nhds q) := by
      have := hc.tendsto (1, q); simpa using this
    have e1 := ht.eventually (((IsLocallyConstant.iff_eventually_eq Φ).1 hΦ) q)
    have e2 : ∀ᶠ w : (v.adicCompletion K)ˣ × ((v.adicCompletion K) × (v.adicCompletion K)) in nhds (1, q), Φ w.2 = Φ q :=
      (continuous_snd.tendsto (1, q)).eventually (((IsLocallyConstant.iff_eventually_eq Φ).1 hΦ) q)
    filter_upwards [e1, e2] with w h1 h2
    rw [h2]; exact h1

  rw [Units.isEmbedding_val₀.nhds_eq_comap, Units.val_one] at hV
  obtain ⟨W, hW, hWV⟩ := hV
  obtain ⟨r, hr0, hrW⟩ := Metric.mem_nhds_iff.1 hW
  set r' : ℝ := min r 1 with hr'
  have hr'0 : 0 < r' := lt_min hr0 one_pos
  have hr'1 : r' ≤ 1 := min_le_right _ _
  have hr'r : r' ≤ r := min_le_left _ _

  have hnorm1 : ∀ t : v.adicCompletion K, ‖t - 1‖ < r' → ‖t‖ = 1 := by
    intro t ht
    have h : ‖t - 1‖ < ‖(1 : v.adicCompletion K)‖ := by rw [norm_one]; exact ht.trans_le hr'1
    have := IsUltrametricDist.norm_add_eq_max_of_norm_ne_norm (x := t - 1) (y := (1 : v.adicCompletion K)) h.ne
    rw [sub_add_cancel, max_eq_right h.le, norm_one] at this
    exact this
  let U : Subgroup (v.adicCompletion K)ˣ :=
    { carrier := {t | ‖(t : v.adicCompletion K) - 1‖ < r'}
      one_mem' := by show ‖((1 : (v.adicCompletion K)ˣ) : v.adicCompletion K) - 1‖ < r'; simpa using hr'0
      mul_mem' := by
        intro s t hs ht
        show ‖((s * t : (v.adicCompletion K)ˣ) : v.adicCompletion K) - 1‖ < r'
        rw [Units.val_mul]
        have e : (s : v.adicCompletion K) * (t : v.adicCompletion K) - 1 =
            ((s : v.adicCompletion K) - 1) * (t : v.adicCompletion K) + ((t : v.adicCompletion K) - 1) := by ring
        rw [e]
        refine (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt ?_ ht)
        rw [norm_mul, hnorm1 _ ht, mul_one]; exact hs
      inv_mem' := by
        intro s hs
        show ‖((s⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) - 1‖ < r'
        have h1 : ‖(s : v.adicCompletion K)‖ = 1 := hnorm1 _ hs
        have e : ((s⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) - 1 =
            ((s⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) * (1 - (s : v.adicCompletion K)) := by
          rw [mul_sub, mul_one, ← Units.val_mul, inv_mul_cancel, Units.val_one]
        rw [e, norm_mul, ← norm_neg (1 - (s : v.adicCompletion K)), neg_sub]
        have h2 : ‖((s⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K)‖ = 1 := by
          have := congrArg (fun x : v.adicCompletion K => ‖x‖) (s.inv_mul)
          simp only [norm_mul, h1, mul_one, norm_one] at this
          exact this
        rw [h2, one_mul]; exact hs }
  have hUo : IsOpen (U : Set (v.adicCompletion K)ˣ) := by
    show IsOpen {t : (v.adicCompletion K)ˣ | ‖(t : v.adicCompletion K) - 1‖ < r'}
    exact isOpen_lt (continuous_norm.comp (Units.continuous_val.sub continuous_const)) continuous_const
  have hUV : ∀ t ∈ U, ∀ q ∈ tsupport Φ, Φ (q.1 * (t : v.adicCompletion K), q.2) = Φ q := by
    intro t ht
    apply hWV
    show (t : v.adicCompletion K) ∈ W
    apply hrW
    rw [Metric.mem_ball, dist_eq_norm]
    exact lt_of_lt_of_le ht hr'r

  refine ⟨U, hUo, fun t ht b z => ?_⟩
  by_cases hq : (b, z) ∈ tsupport Φ
  · exact hUV t ht (b, z) hq
  · have h0 : Φ (b, z) = 0 := image_eq_zero_of_notMem_tsupport hq
    rw [h0]
    by_contra hne
    have hq' : (b * (t : v.adicCompletion K), z) ∈ tsupport Φ := by rw [hS]; exact hne
    have := hUV t⁻¹ (U.inv_mem ht) _ hq'
    simp only at this
    rw [mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, mul_one, h0] at this
    exact hne this.symm

end S_IsDedekindDomain_HeightOneSpectrum_exists_isOpen_subgroup_forall_apply_mul_eq_of_isLocallyConstant_of_hasCompactSupport
end P2MW

-- merged from Theorems/Thm_IsDedekindDomain_HeightOneSpectrum_exists_isOpen_subgroup_forall_apply_mul_eq_of_isLocallyConstant_of_hasCompactSupport.lean
section
set_option autoImplicit false

open NumberField IsDedekindDomain

theorem IsDedekindDomain.HeightOneSpectrum.exists_isOpen_subgroup_forall_apply_mul_eq_of_isLocallyConstant_of_hasCompactSupport
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (Φ : (v.adicCompletion K) × (v.adicCompletion K) → ℂ)
    (hΦ : IsLocallyConstant Φ) (hΦc : HasCompactSupport Φ) (hΦ0 : ∀ p, Φ p ≠ 0 → p.1 ≠ 0 ∧ p.2 ≠ 0) :
    ∃ U : Subgroup (v.adicCompletion K)ˣ, IsOpen (U : Set (v.adicCompletion K)ˣ) ∧
      ∀ t ∈ U, ∀ b z : v.adicCompletion K, Φ (b * (t : v.adicCompletion K), z) = Φ (b, z) := by p2m_exact_reverting @_root_.P2MW.S_IsDedekindDomain_HeightOneSpectrum_exists_isOpen_subgroup_forall_apply_mul_eq_of_isLocallyConstant_of_hasCompactSupport.solution

end
