import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.TaylorSeries
import Mathlib.Analysis.Complex.UpperHalfPlane.Exp
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.Ball.Action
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.ModularForms.Identities
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.PowerSeries.Basic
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
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_UpperHalfPlane_isBoundedAtImInfty_of_hasDerivAt_of_periodic

set_option autoImplicit false

namespace UpperHalfPlane
p2m_export "UpperHalfPlane" "cuspFunction isOpen_upperHalfPlaneSet ofComplex_apply_of_im_pos σ differentiableOn_cuspFunction_ball I ofComplex_apply im_pos isBoundedAtImInfty_iff eq_cuspFunction IsBoundedAtImInfty im coe_vadd ofComplex"
namespace PrimBddAux
p2m_open "UpperHalfPlane"

p2m_open "UpperHalfPlane P2MW.S_UpperHalfPlane_isBoundedAtImInfty_of_hasDerivAt_of_periodic.UpperHalfPlane Filter Topology Complex Function Metric"
open scoped Real Manifold

local notation "𝕢" => Function.Periodic.qParam

theorem hasDerivAt_qParam (h : ℝ) (z : ℂ) :
    HasDerivAt (𝕢 h) (2 * π * Complex.I / h * 𝕢 h z) z := by
  have h1 : HasDerivAt (fun w : ℂ => 2 * ↑π * Complex.I * w / ↑h)
      (2 * ↑π * Complex.I / ↑h) z := by
    simpa using ((hasDerivAt_id z).const_mul (2 * ↑π * Complex.I)).div_const (↑h : ℂ)
  have h2 := h1.cexp
  have hval : 2 * (π:ℂ) * Complex.I / ↑h * 𝕢 h z
      = cexp (2 * ↑π * Complex.I * z / ↑h) * (2 * ↑π * Complex.I / ↑h) := by
    simp only [Function.Periodic.qParam]
    ring
  rw [hval]
  exact h2

theorem qParam_add_period (h : ℝ) (hh : h ≠ 0) (z : ℂ) : 𝕢 h (z + h) = 𝕢 h z := by
  simp only [Function.Periodic.qParam]
  have hne : (h : ℂ) ≠ 0 := ofReal_ne_zero.mpr hh
  rw [show 2 * ↑π * Complex.I * (z + ↑h) / ↑h = 2 * ↑π * Complex.I * z / ↑h + 2 * ↑π * Complex.I by field_simp,
    Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]

theorem apply_eq_apply_of_hasDerivAt_zero {D : ℂ → ℂ}
    (hD : ∀ τ : ℍ, HasDerivAt D 0 ↑τ) (z w : ℍ) : D ↑z = D ↑w := by
  have hmem : ∀ σ : ℍ, (↑σ : ℂ) ∈ {c : ℂ | 0 < c.im} := fun σ => σ.2
  refine isOpen_upperHalfPlaneSet.is_const_of_fderiv_eq_zero
    ((convex_halfSpace_im_gt 0).isPreconnected)
    (fun x hx => ((hD ⟨x, hx⟩).differentiableAt).differentiableWithinAt)
    (fun x hx => ?_) (hmem z) (hmem w)
  have h0 := ((hD ⟨x, hx⟩).hasFDerivAt).fderiv
  rw [Pi.zero_apply, h0]
  ext1
  simp

theorem ofComplex_coe_add_real (τ : ℍ) (p : ℝ) : ofComplex ((τ : ℂ) + (p : ℂ)) = (p +ᵥ τ) := by
  have him : 0 < ((τ : ℂ) + (p : ℂ)).im := by simpa using τ.im_pos
  rw [ofComplex_apply_of_im_pos him]
  apply UpperHalfPlane.ext
  simp [UpperHalfPlane.coe_vadd, add_comm]

theorem isBoundedAtImInfty_of_hasDerivAt_of_periodic {h : ℝ} (hh : 0 < h) {u v : ℍ → ℂ}
    (hu_per : Periodic (u ∘ ofComplex) h) (hu_hol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) u)
    (hu_bdd : IsBoundedAtImInfty u)
    (hv : ∀ τ : ℍ, HasDerivAt (v ∘ ofComplex) (u τ) ↑τ) (hv_per : Periodic (v ∘ ofComplex) h) :
    IsBoundedAtImInfty v := by
  set Φ : ℂ → ℂ := cuspFunction h u with hΦ
  have hΦdiff : DifferentiableOn ℂ Φ (ball 0 1) :=
    differentiableOn_cuspFunction_ball hh hu_per hu_hol hu_bdd
  set L : ℂ := Φ 0 with hL
  set Φ₁ : ℂ → ℂ := dslope Φ 0 with hΦ₁
  have hΦ₁diff : DifferentiableOn ℂ Φ₁ (ball 0 1) :=
    (Complex.differentiableOn_dslope (ball_mem_nhds 0 one_pos)).mpr hΦdiff
  have hΦ₁mul : ∀ q : ℂ, q * Φ₁ q = Φ q - L := fun q => by
    have := sub_smul_dslope Φ 0 q
    simpa [smul_eq_mul] using this
  obtain ⟨Ψ, -, hΨ⟩ := (hΦ₁diff.isExactOn_ball).with_val_at 0 0
  have hnormq : ∀ τ : ℍ, ‖𝕢 h ↑τ‖ = Real.exp (-2 * π * τ.im / h) := fun τ => by
    rw [Function.Periodic.norm_qParam]; rfl
  have hqball : ∀ τ : ℍ, 𝕢 h ↑τ ∈ ball (0:ℂ) 1 := by
    intro τ
    rw [mem_ball_zero_iff, hnormq]
    calc Real.exp (-2 * π * τ.im / h) < Real.exp 0 :=
          Real.exp_lt_exp.mpr (by
            apply div_neg_of_neg_of_pos _ hh
            have := τ.im_pos
            nlinarith [Real.pi_pos])
      _ = 1 := Real.exp_zero

  set G : ℂ → ℂ := fun z => ↑h / (2 * π * Complex.I) * Ψ (𝕢 h z) with hGdef
  have hG : ∀ τ : ℍ, HasDerivAt G (u τ - L) ↑τ := by
    intro τ
    have h1 : HasDerivAt (fun z : ℂ => Ψ (𝕢 h z))
        (Φ₁ (𝕢 h ↑τ) * (2 * π * Complex.I / h * 𝕢 h ↑τ)) ↑τ :=
      (hΨ _ (hqball τ)).comp (↑τ : ℂ) (hasDerivAt_qParam h ↑τ)
    have h2 := h1.const_mul (↑h / (2 * π * Complex.I))
    convert h2 using 1
    · rfl
    · rfl
    have hne : (↑h : ℂ) ≠ 0 := ofReal_ne_zero.mpr hh.ne'
    have h3 : ↑h / (2 * ↑π * Complex.I) * (Φ₁ (𝕢 h ↑τ) * (2 * ↑π * Complex.I / ↑h * 𝕢 h ↑τ))
        = 𝕢 h ↑τ * Φ₁ (𝕢 h ↑τ) := by
      field_simp
    rw [h3, hΦ₁mul, hΦ]
    rw [eq_cuspFunction τ hh.ne' hu_per]
  have hGper : ∀ z : ℂ, G (z + h) = G z := fun z => by
    simp only [hGdef]
    rw [qParam_add_period h hh.ne' z]

  have hD : ∀ σ : ℍ, HasDerivAt (fun z : ℂ => (v ∘ ofComplex) z - G z - L * z) 0 ↑σ := by
    intro σ
    have := ((hv σ).sub (hG σ)).sub ((hasDerivAt_id (σ : ℂ)).const_mul L)
    convert this using 1
    all_goals first | rfl | simp | (funext z; simp)
  have hconst : ∀ τ : ℍ, v τ - G ↑τ - L * ↑τ = v I - G ↑I - L * ↑I := by
    intro τ
    have := apply_eq_apply_of_hasDerivAt_zero hD τ I
    simp only [Function.comp_apply, ofComplex_apply] at this
    exact this

  have hL0 : L = 0 := by
    have h1 := hconst ((h : ℝ) +ᵥ I)
    have hvper : v ((h : ℝ) +ᵥ I) = v I := by
      have := hv_per (I : ℂ)
      simp only [Function.comp_apply] at this
      rw [ofComplex_coe_add_real I h, ofComplex_apply] at this
      exact this
    have hGI : G ↑((h : ℝ) +ᵥ I) = G ↑I := by
      rw [coe_vadd, add_comm]
      exact hGper _
    rw [hvper, hGI, coe_vadd] at h1
    have : L * (h : ℂ) = 0 := by linear_combination -h1
    rcases mul_eq_zero.mp this with h0 | h0
    · exact h0
    · exact absurd (ofReal_eq_zero.mp h0) hh.ne'

  set r : ℝ := Real.exp (-2 * π) with hr
  have hr1 : r < 1 := by
    rw [hr]
    calc Real.exp (-2 * π) < Real.exp 0 := Real.exp_lt_exp.mpr (by nlinarith [Real.pi_pos])
      _ = 1 := Real.exp_zero
  have hΨcont : ContinuousOn Ψ (closedBall (0:ℂ) r) := by
    intro q hq
    have hq' : q ∈ ball (0:ℂ) 1 := by
      rw [mem_ball_zero_iff]; rw [mem_closedBall_zero_iff] at hq; linarith
    exact (hΨ q hq').continuousAt.continuousWithinAt
  obtain ⟨M, hM⟩ := (isCompact_closedBall (0:ℂ) r).exists_bound_of_continuousOn hΨcont

  rw [isBoundedAtImInfty_iff]
  refine ⟨‖(↑h / (2 * π * Complex.I) : ℂ)‖ * M + ‖v I - G ↑I‖, h, fun τ hτ => ?_⟩
  have hqr : 𝕢 h ↑τ ∈ closedBall (0:ℂ) r := by
    rw [mem_closedBall_zero_iff, hnormq, hr]
    apply Real.exp_le_exp.mpr
    have him : 0 < τ.im := τ.im_pos
    rw [neg_mul, neg_mul, neg_div, neg_le_neg_iff]
    rw [le_div_iff₀ hh]
    nlinarith [Real.pi_pos]
  have hvτ : v τ = G ↑τ + (v I - G ↑I) := by
    have := hconst τ
    rw [hL0] at this
    linear_combination this
  rw [hvτ]
  calc ‖G ↑τ + (v I - G ↑I)‖ ≤ ‖G ↑τ‖ + ‖v I - G ↑I‖ := norm_add_le _ _
    _ ≤ ‖(↑h / (2 * π * Complex.I) : ℂ)‖ * M + ‖v I - G ↑I‖ := by
        gcongr
        simp only [hGdef]
        rw [norm_mul]
        gcongr
        exact hM _ hqr

end UpperHalfPlane.PrimBddAux

open scoped Manifold in

theorem solution {h : ℝ} (hh : 0 < h) {u v : UpperHalfPlane → ℂ}
    (hu_per : Function.Periodic (u ∘ UpperHalfPlane.ofComplex) h) (hu_hol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) u)
    (hu_bdd : UpperHalfPlane.IsBoundedAtImInfty u)
    (hv : ∀ τ : UpperHalfPlane, HasDerivAt (v ∘ UpperHalfPlane.ofComplex) (u τ) ↑τ)
    (hv_per : Function.Periodic (v ∘ UpperHalfPlane.ofComplex) h) :
    UpperHalfPlane.IsBoundedAtImInfty v :=
  UpperHalfPlane.PrimBddAux.isBoundedAtImInfty_of_hasDerivAt_of_periodic hh hu_per hu_hol hu_bdd hv hv_per

end S_UpperHalfPlane_isBoundedAtImInfty_of_hasDerivAt_of_periodic
end P2MW

-- merged from Theorems/Thm_UpperHalfPlane_isBoundedAtImInfty_of_hasDerivAt_of_periodic.lean
section
set_option autoImplicit false

open scoped Manifold

theorem UpperHalfPlane.isBoundedAtImInfty_of_hasDerivAt_of_periodic {h : ℝ} (hh : 0 < h) {u v : UpperHalfPlane → ℂ}
    (hu_per : Function.Periodic (u ∘ UpperHalfPlane.ofComplex) h) (hu_hol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) u)
    (hu_bdd : UpperHalfPlane.IsBoundedAtImInfty u)
    (hv : ∀ τ : UpperHalfPlane, HasDerivAt (v ∘ UpperHalfPlane.ofComplex) (u τ) ↑τ)
    (hv_per : Function.Periodic (v ∘ UpperHalfPlane.ofComplex) h) :
    UpperHalfPlane.IsBoundedAtImInfty v := by p2m_exact_reverting @_root_.P2MW.S_UpperHalfPlane_isBoundedAtImInfty_of_hasDerivAt_of_periodic.solution

end
