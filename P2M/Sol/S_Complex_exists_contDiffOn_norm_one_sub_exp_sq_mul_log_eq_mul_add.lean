import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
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

namespace P2MW.S_Complex_exists_contDiffOn_norm_one_sub_exp_sq_mul_log_eq_mul_add

set_option autoImplicit false

open Complex

namespace K2Struct

noncomputable def zmap (p : ℝ × ℝ) : ℂ :=
  ((p.1 / 2 : ℝ) : ℂ) + 2 * Real.pi * Complex.I * (p.2 : ℝ)

noncomputable def Φ : ℂ → ℂ := dslope Complex.exp 0

lemma mul_Φ (z : ℂ) : z * Φ z = Complex.exp z - 1 := by
  have h := sub_smul_dslope Complex.exp 0 z
  simpa [Φ, smul_eq_mul] using h

lemma one_sub_exp_eq (z : ℂ) : (1 : ℂ) - Complex.exp z = -(z * Φ z) := by
  rw [mul_Φ]; ring

lemma differentiable_Φ : Differentiable ℂ Φ := by
  have h : DifferentiableOn ℂ (dslope Complex.exp 0) Set.univ :=
    (Complex.differentiableOn_dslope (Filter.univ_mem)).2
      Complex.differentiable_exp.differentiableOn
  exact differentiableOn_univ.1 h

lemma contDiff_Φ : ContDiff ℝ (⊤ : ℕ∞) Φ :=
  ((differentiable_Φ).contDiff (n := ((⊤ : ℕ∞) : WithTop ℕ∞))).restrict_scalars ℝ

lemma Φ_zero : Φ 0 = 1 := by
  simp [Φ, dslope_same]

lemma contDiff_zmap : ContDiff ℝ (⊤ : ℕ∞) zmap := by
  unfold zmap
  apply ContDiff.add
  · exact Complex.ofRealCLM.contDiff.comp ((contDiff_fst).div_const 2)
  · exact contDiff_const.mul (Complex.ofRealCLM.contDiff.comp contDiff_snd)

lemma zmap_re (p : ℝ × ℝ) : (zmap p).re = p.1 / 2 := by
  simp [zmap]

lemma zmap_im (p : ℝ × ℝ) : (zmap p).im = 2 * Real.pi * p.2 := by
  simp [zmap]

lemma normSq_zmap (p : ℝ × ℝ) :
    ‖zmap p‖ ^ 2 = p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_apply, zmap_re, zmap_im]
  ring

lemma exp_zmap_eq_one_iff (p : ℝ × ℝ) :
    Complex.exp (zmap p) = 1 ↔ p.1 = 0 ∧ ∃ k : ℤ, p.2 = k := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 h
    have hre := congrArg Complex.re hn
    have him := congrArg Complex.im hn
    rw [zmap_re] at hre
    rw [zmap_im] at him
    simp at hre him
    refine ⟨by linarith, n, ?_⟩
    have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
    have : 2 * Real.pi * p.2 = 2 * Real.pi * n := by linarith
    have h2π : (2 * Real.pi) ≠ 0 := by positivity
    exact mul_left_cancel₀ h2π this
  · rintro ⟨h1, k, hk⟩
    have : zmap p = k * (2 * Real.pi * Complex.I) := by
      apply Complex.ext
      · simp [zmap_re, h1]
      · simp [zmap_im, hk]; ring
    rw [this]
    exact Complex.exp_eq_one_iff.2 ⟨k, rfl⟩

lemma Φ_zmap_ne_zero (p : ℝ × ℝ) (hp : |p.2| < 1 / 2) : Φ (zmap p) ≠ 0 := by
  intro h
  by_cases hz : zmap p = 0
  · rw [hz, Φ_zero] at h; exact one_ne_zero h
  · have h1 : Complex.exp (zmap p) = 1 := by
      have := mul_Φ (zmap p)
      rw [h, mul_zero] at this
      have : Complex.exp (zmap p) - 1 = 0 := this.symm
      exact sub_eq_zero.1 this
    obtain ⟨h0, k, hk⟩ := (exp_zmap_eq_one_iff p).1 h1
    rw [hk] at hp
    have hk0 : k = 0 := by
      have : |(k : ℝ)| < 1 := by linarith
      have : |k| < (1 : ℤ) := by exact_mod_cast this
      exact Int.abs_lt_one_iff.mp this
    apply hz
    apply Complex.ext
    · simp [zmap_re, h0]
    · simp [zmap_im, hk, hk0]

noncomputable def γ (p : ℝ × ℝ) : ℝ :=
  ‖(1 : ℂ) - Complex.exp (zmap p)‖ ^ 2 * Real.log ‖(1 : ℂ) - Complex.exp (zmap p)‖

noncomputable def acoef (p : ℝ × ℝ) : ℝ := ‖Φ (zmap p)‖ ^ 2 / 2

noncomputable def bcoef (p : ℝ × ℝ) : ℝ :=
  ‖Φ (zmap p)‖ ^ 2 * (Real.log (‖Φ (zmap p)‖ ^ 2) / 2)

lemma contDiff_acoef : ContDiff ℝ (⊤ : ℕ∞) acoef := by
  unfold acoef
  exact ((contDiff_Φ.comp contDiff_zmap).norm_sq (𝕜 := ℂ)).div_const 2

lemma contDiffOn_bcoef : ContDiffOn ℝ (⊤ : ℕ∞) bcoef {p : ℝ × ℝ | |p.2| < 1 / 2} := by
  unfold bcoef
  have hn : ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × ℝ => ‖Φ (zmap p)‖ ^ 2) :=
    (contDiff_Φ.comp contDiff_zmap).norm_sq (𝕜 := ℂ)
  have hlog : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : ℝ × ℝ => Real.log (‖Φ (zmap p)‖ ^ 2))
      {p : ℝ × ℝ | |p.2| < 1 / 2} := by
    apply hn.contDiffOn.log
    intro p hp
    exact pow_ne_zero 2 (norm_ne_zero_iff.2 (Φ_zmap_ne_zero p hp))
  exact hn.contDiffOn.mul (hlog.div_const 2)

lemma acoef_pos (p : ℝ × ℝ) (hp : |p.2| < 1 / 2) : 0 < acoef p := by
  unfold acoef
  have : 0 < ‖Φ (zmap p)‖ := norm_pos_iff.2 (Φ_zmap_ne_zero p hp)
  positivity

lemma γ_eq (p : ℝ × ℝ) (hp : |p.2| < 1 / 2) :
    γ p = acoef p * ((p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2) *
      Real.log (p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2)) +
      (p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2) * bcoef p := by
  have hΦ : ‖Φ (zmap p)‖ ≠ 0 := norm_ne_zero_iff.2 (Φ_zmap_ne_zero p hp)
  unfold γ acoef bcoef
  rw [← normSq_zmap, one_sub_exp_eq, norm_neg, norm_mul]
  set u : ℝ := ‖zmap p‖ with hu
  set v : ℝ := ‖Φ (zmap p)‖ with hv
  by_cases hu0 : u = 0
  · simp [hu0]
  · have hlogmul : Real.log (u * v) = Real.log u + Real.log v := Real.log_mul hu0 hΦ
    have hlogu2 : Real.log (u ^ 2) = 2 * Real.log u := by
      rw [Real.log_pow]; norm_num
    have hlogv2 : Real.log (v ^ 2) = 2 * Real.log v := by
      rw [Real.log_pow]; norm_num
    rw [hlogmul, hlogu2, hlogv2]
    ring

lemma contDiffOn_γ : ContDiffOn ℝ (⊤ : ℕ∞) γ {p : ℝ × ℝ | Complex.exp (zmap p) ≠ 1} := by
  have hw : ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × ℝ => (1 : ℂ) - Complex.exp (zmap p)) :=
    contDiff_const.sub ((Complex.contDiff_exp (𝕜 := ℝ)).comp contDiff_zmap)
  have hn : ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × ℝ => ‖(1 : ℂ) - Complex.exp (zmap p)‖ ^ 2) :=
    hw.norm_sq (𝕜 := ℂ)
  have hne : ∀ p ∈ {p : ℝ × ℝ | Complex.exp (zmap p) ≠ 1},
      ‖(1 : ℂ) - Complex.exp (zmap p)‖ ^ 2 ≠ 0 := by
    intro p hp
    have : (1 : ℂ) - Complex.exp (zmap p) ≠ 0 := by
      intro h; exact hp (sub_eq_zero.1 h).symm
    positivity
  have hlog : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : ℝ × ℝ => Real.log (‖(1 : ℂ) - Complex.exp (zmap p)‖ ^ 2))
      {p : ℝ × ℝ | Complex.exp (zmap p) ≠ 1} := hn.contDiffOn.log hne
  have h : ContDiffOn ℝ (⊤ : ℕ∞)
      (fun p : ℝ × ℝ => ‖(1 : ℂ) - Complex.exp (zmap p)‖ ^ 2 *
        (Real.log (‖(1 : ℂ) - Complex.exp (zmap p)‖ ^ 2) / 2))
      {p : ℝ × ℝ | Complex.exp (zmap p) ≠ 1} := hn.contDiffOn.mul (hlog.div_const 2)
  refine h.congr ?_
  intro p _
  unfold γ
  rw [Real.log_pow]
  push_cast
  ring

end K2Struct

open K2Struct in
theorem solution :
    ∃ a b : ℝ × ℝ → ℝ,
      ContDiffOn ℝ (⊤ : ℕ∞) a {p : ℝ × ℝ | |p.2| < 1 / 2} ∧
      ContDiffOn ℝ (⊤ : ℕ∞) b {p : ℝ × ℝ | |p.2| < 1 / 2} ∧
      (∀ p : ℝ × ℝ, |p.2| < 1 / 2 → 0 < a p) ∧
      (∀ p : ℝ × ℝ, |p.2| < 1 / 2 →
        ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖ ^ 2 *
            Real.log ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖ =
          a p * ((p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2) *
              Real.log (p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2)) +
            (p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2) * b p) ∧
      (∀ p : ℝ × ℝ,
        Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ)) = 1 ↔
          p.1 = 0 ∧ ∃ k : ℤ, p.2 = k) ∧
      ContDiffOn ℝ (⊤ : ℕ∞)
        (fun p : ℝ × ℝ =>
          ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖ ^ 2 *
            Real.log ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖)
        {p : ℝ × ℝ | Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ)) ≠ 1} := by
  refine ⟨acoef, bcoef, contDiff_acoef.contDiffOn, contDiffOn_bcoef, acoef_pos, ?_, ?_, ?_⟩
  · intro p hp
    exact γ_eq p hp
  · intro p
    exact exp_zmap_eq_one_iff p
  · exact contDiffOn_γ

end S_Complex_exists_contDiffOn_norm_one_sub_exp_sq_mul_log_eq_mul_add
end P2MW

-- merged from Theorems/Thm_Complex_exists_contDiffOn_norm_one_sub_exp_sq_mul_log_eq_mul_add.lean
section
set_option autoImplicit false

theorem Complex.exists_contDiffOn_norm_one_sub_exp_sq_mul_log_eq_mul_add :
    ∃ a b : ℝ × ℝ → ℝ,
      ContDiffOn ℝ (⊤ : ℕ∞) a {p : ℝ × ℝ | |p.2| < 1 / 2} ∧
      ContDiffOn ℝ (⊤ : ℕ∞) b {p : ℝ × ℝ | |p.2| < 1 / 2} ∧
      (∀ p : ℝ × ℝ, |p.2| < 1 / 2 → 0 < a p) ∧
      (∀ p : ℝ × ℝ, |p.2| < 1 / 2 →
        ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖ ^ 2 *
            Real.log ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖ =
          a p * ((p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2) *
              Real.log (p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2)) +
            (p.1 ^ 2 / 4 + 4 * Real.pi ^ 2 * p.2 ^ 2) * b p) ∧
      (∀ p : ℝ × ℝ,
        Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ)) = 1 ↔
          p.1 = 0 ∧ ∃ k : ℤ, p.2 = k) ∧
      ContDiffOn ℝ (⊤ : ℕ∞)
        (fun p : ℝ × ℝ =>
          ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖ ^ 2 *
            Real.log ‖(1 : ℂ) - Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ))‖)
        {p : ℝ × ℝ | Complex.exp ((p.1 / 2 : ℝ) + 2 * Real.pi * Complex.I * (p.2 : ℝ)) ≠ 1} := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_contDiffOn_norm_one_sub_exp_sq_mul_log_eq_mul_add.solution

end
