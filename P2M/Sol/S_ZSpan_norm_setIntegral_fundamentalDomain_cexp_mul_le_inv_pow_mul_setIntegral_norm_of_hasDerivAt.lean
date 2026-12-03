import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Dynamics.Ergodic.Action.Regular
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Torsor
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.RCLike.TangentCone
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
import Mathlib.Data.Bundle
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Dynamics.Ergodic.Action.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.HasGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Countable
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Function.L2Space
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ZSpan_norm_setIntegral_fundamentalDomain_cexp_mul_le_inv_pow_mul_setIntegral_norm_of_hasDerivAt

set_option autoImplicit false

open MeasureTheory

noncomputable section

namespace IBPLattice

set_option linter.unusedSectionVars false

open Set Filter Topology

variable {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

theorem periodic_of_generators (b : Module.Basis ι ℝ E) {F : E → ℂ} (hper : ∀ (x : E) (i : ι), F (x + b i) = F x) :
    ∀ (l : Submodule.span ℤ (Set.range b)) (x : E), F (l +ᵥ x) = F x := by
  have key : ∀ y ∈ Submodule.span ℤ (Set.range ⇑b), ∀ x : E, F (y + x) = F x := by
    intro y hy
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hy
    · rintro _ ⟨i, rfl⟩ x
      rw [add_comm]; exact hper x i
    · intro x; rw [zero_add]
    · intro y z _ _ hy hz x
      rw [add_assoc, hy, hz]
    · intro n y _ hy x
      have hup : ∀ (k : ℕ) (x : E), F ((k : ℤ) • y + x) = F x := by
        intro k
        induction k with
        | zero => intro x; simp
        | succ k ih =>
          intro x
          have : (((k + 1 : ℕ) : ℤ)) • y + x = y + ((k : ℤ) • y + x) := by
            push_cast; rw [add_smul, one_smul]; abel
          rw [this, hy, ih]
      have hdown : ∀ (k : ℕ) (x : E), F (-((k : ℤ) • y) + x) = F x := by
        intro k x
        have := hup k (-((k : ℤ) • y) + x)
        rw [← add_assoc, add_neg_cancel, zero_add] at this
        exact this.symm
      rcases Int.eq_nat_or_neg n with ⟨k, rfl | rfl⟩
      · exact hup k x
      · rw [neg_smul]; exact hdown k x
  intro l x
  rw [Submodule.vadd_def, vadd_eq_add]
  exact key l l.2 x

theorem integrableOn_fundamentalDomain (b : Module.Basis ι ℝ E) (μ : Measure E) [μ.IsAddHaarMeasure]
    {F : E → ℂ} (hF : Continuous F) : IntegrableOn F (ZSpan.fundamentalDomain b) μ :=
  (hF.continuousOn.integrableOn_compact (ZSpan.fundamentalDomain_isBounded b).isCompact_closure).mono_set
    subset_closure

theorem setIntegral_deriv_eq_zero (b : Module.Basis ι ℝ E) (μ : Measure E) [μ.IsAddHaarMeasure] (v : E)
    {G G' : E → ℂ} (hG : Continuous G) (hG' : Continuous G')
    (hper : ∀ (l : Submodule.span ℤ (Set.range b)) (x : E), G (l +ᵥ x) = G x)
    (hderiv : ∀ x : E, HasDerivAt (fun t : ℝ => G (x + t • v)) (G' x) 0) :
    ∫ x in ZSpan.fundamentalDomain b, G' x ∂μ = 0 := by
  set FD := ZSpan.fundamentalDomain b with hFD
  haveI : VAddInvariantMeasure (Submodule.span ℤ (Set.range ⇑b)) E μ :=
    inferInstanceAs <| VAddInvariantMeasure (Submodule.span ℤ (Set.range ⇑b)).toAddSubgroup E μ
  have hFDdom : IsAddFundamentalDomain (Submodule.span ℤ (Set.range b)) FD μ := ZSpan.isAddFundamentalDomain b μ

  have hderiv' : ∀ (x : E) (t : ℝ), HasDerivAt (fun s : ℝ => G (x + s • v)) (G' (x + t • v)) t := by
    intro x t
    have h0 : HasDerivAt (fun s' : ℝ => G (x + t • v + s' • v)) (G' (x + t • v)) (t + -t) := by
      rw [add_neg_cancel]; exact hderiv (x + t • v)
    have h1 := h0.comp_add_const t (-t)
    refine h1.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
    show G (x + s • v) = G (x + t • v + (s + -t) • v)
    congr 1
    rw [add_smul, neg_smul]; abel

  set I : ℝ → ℂ := fun t => ∫ x in FD, G (x + t • v) ∂μ with hI
  have hconst : ∀ t : ℝ, I t = I 0 := by
    intro t
    have hT : MeasurePreserving (fun x : E => t • v + x) μ μ := measurePreserving_add_left μ (t • v)
    have hTe : MeasurableEmbedding (fun x : E => t • v + x) := measurableEmbedding_addLeft (t • v)
    have h1 : I t = ∫ y in (fun x : E => t • v + x) '' FD, G y ∂μ := by
      have := hT.setIntegral_preimage_emb hTe G ((fun x : E => t • v + x) '' FD)
      rw [Set.preimage_image_eq _ (add_right_injective (t • v))] at this
      rw [← this]
      simp only [hI, add_comm _ (t • v)]
    have hdom' : IsAddFundamentalDomain (Submodule.span ℤ (Set.range b)) ((fun x : E => t • v + x) '' FD) μ := by
      have := hFDdom.image_of_equiv (Equiv.addLeft (t • v)) (by
          rw [Equiv.addLeft_symm]
          exact (measurePreserving_add_left μ (-(t • v))).quasiMeasurePreserving) (Equiv.refl _) (fun g x => by
          show t • v + (g +ᵥ x) = g +ᵥ (t • v + x)
          rw [Submodule.vadd_def, Submodule.vadd_def, vadd_eq_add, vadd_eq_add]
          abel)
      exact this
    have h2 : ∫ y in (fun x : E => t • v + x) '' FD, G y ∂μ = ∫ y in FD, G y ∂μ :=
      hdom'.setIntegral_eq hFDdom fun g x => hper g x
    have h0 : I 0 = ∫ y in FD, G y ∂μ := by simp [hI]
    rw [h1, h2, h0]

  have hFDfin : μ FD < ⊤ := (ZSpan.fundamentalDomain_isBounded b).measure_lt_top
  obtain ⟨B, hB⟩ : ∃ B : ℝ, ∀ p ∈ closure FD ×ˢ Metric.closedBall (0 : ℝ) 1, ‖G' (p.1 + p.2 • v)‖ ≤ B := by
    have hcpt : IsCompact (closure FD ×ˢ Metric.closedBall (0 : ℝ) 1) :=
      (ZSpan.fundamentalDomain_isBounded b).isCompact_closure.prod (isCompact_closedBall 0 1)
    exact hcpt.exists_bound_of_continuousOn
      ((hG'.comp (continuous_fst.add (continuous_snd.smul continuous_const))).continuousOn)
  have hderivI : HasDerivAt I (∫ x in FD, G' x ∂μ) 0 := by
    have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := μ.restrict FD) (x₀ := (0 : ℝ))
      (F := fun (t : ℝ) (x : E) => G (x + t • v)) (F' := fun (t : ℝ) (x : E) => G' (x + t • v))
      (bound := fun _ => B) (s := Metric.ball (0 : ℝ) 1) (Metric.ball_mem_nhds 0 zero_lt_one) ?_ ?_ ?_ ?_ ?_ ?_
    · simpa [hI] using key.2
    · exact Eventually.of_forall fun t =>
        (hG.comp (continuous_id.add continuous_const)).aestronglyMeasurable
    · have h__af := integrableOn_fundamentalDomain b μ hG
      simp at h__af ⊢
      exact h__af
    · exact (hG'.comp (continuous_id.add continuous_const)).aestronglyMeasurable
    · refine (ae_restrict_mem (ZSpan.fundamentalDomain_measurableSet b)).mono fun x hx t ht => ?_
      exact hB (x, t) ⟨subset_closure hx, Metric.ball_subset_closedBall ht⟩
    · exact integrableOn_const hFDfin.ne
    · exact Eventually.of_forall fun x t _ => hderiv' x t

  have hI' : I = fun _ => I 0 := funext hconst
  have hzero : HasDerivAt I 0 0 := by rw [hI']; exact hasDerivAt_const 0 _
  exact hderivI.unique hzero

def chr (ℓ : E →L[ℝ] ℝ) (x : E) : ℂ := Complex.exp (2 * Real.pi * Complex.I * ℓ x)

theorem norm_chr (ℓ : E →L[ℝ] ℝ) (x : E) : ‖chr ℓ x‖ = 1 := by
  rw [chr, show (2 * Real.pi * Complex.I * ℓ x : ℂ) = ((2 * Real.pi * ℓ x : ℝ) : ℂ) * Complex.I by push_cast; ring]
  exact Complex.norm_exp_ofReal_mul_I _

theorem continuous_chr (ℓ : E →L[ℝ] ℝ) : Continuous (chr ℓ) := by
  unfold chr; fun_prop

theorem hasDerivAt_chr (ℓ : E →L[ℝ] ℝ) (v x : E) :
    HasDerivAt (fun t : ℝ => chr ℓ (x + t • v)) (chr ℓ x * (2 * Real.pi * Complex.I * ℓ v)) 0 := by
  have hlin : ∀ t : ℝ, chr ℓ (x + t • v) = Complex.exp (2 * Real.pi * Complex.I * ℓ x + t * (2 * Real.pi * Complex.I * ℓ v)) := by
    intro t
    rw [chr, map_add, map_smul, smul_eq_mul]
    push_cast
    ring_nf
  simp_rw [hlin]
  have h1 : HasDerivAt (fun t : ℝ => (2 * Real.pi * Complex.I * ℓ x + t * (2 * Real.pi * Complex.I * ℓ v) : ℂ))
      (2 * Real.pi * Complex.I * ℓ v) 0 := by
    have := ((hasDerivAt_id (0 : ℝ)).ofReal_comp.mul_const (2 * Real.pi * Complex.I * ℓ v)).const_add
      (2 * Real.pi * Complex.I * ℓ x)
    simpa using this
  have h2 := h1.cexp
  simp only [Complex.ofReal_zero, zero_mul, add_zero] at h2
  rw [chr]
  exact h2

theorem step (b : Module.Basis ι ℝ E) (μ : Measure E) [μ.IsAddHaarMeasure] (ℓ : E →L[ℝ] ℝ) (v : E)
    {H H' : E → ℂ} (hH : Continuous H) (hH' : Continuous H')
    (hderiv : ∀ x : E, HasDerivAt (fun t : ℝ => H (x + t • v)) (H' x) 0)
    (hper : ∀ (x : E) (i : ι), chr ℓ (x + b i) * H (x + b i) = chr ℓ x * H x) :
    (2 * Real.pi * Complex.I * ℓ v) * ∫ x in ZSpan.fundamentalDomain b, chr ℓ x * H x ∂μ +
      ∫ x in ZSpan.fundamentalDomain b, chr ℓ x * H' x ∂μ = 0 := by
  set c : ℂ := 2 * Real.pi * Complex.I * ℓ v with hc
  have hG : Continuous fun x => chr ℓ x * H x := (continuous_chr ℓ).mul hH
  have hG' : Continuous fun x => chr ℓ x * c * H x + chr ℓ x * H' x :=
    (((continuous_chr ℓ).mul continuous_const).mul hH).add ((continuous_chr ℓ).mul hH')
  have hzero := setIntegral_deriv_eq_zero b μ v hG hG' (periodic_of_generators b (F := fun x => chr ℓ x * H x) hper) fun x => by
    have := (hasDerivAt_chr ℓ v x).mul (hderiv x)
    simp only [zero_smul, add_zero] at this
    exact this
  rw [integral_add] at hzero
  · rw [← hzero]
    congr 1
    rw [← integral_const_mul]
    refine setIntegral_congr_fun (ZSpan.fundamentalDomain_measurableSet b) fun x _ => ?_
    ring
  · exact integrableOn_fundamentalDomain b μ (((continuous_chr ℓ).mul continuous_const).mul hH)
  · exact integrableOn_fundamentalDomain b μ ((continuous_chr ℓ).mul hH')

end IBPLattice

end

open IBPLattice in
theorem solution
    {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (b : Module.Basis ι ℝ E) (μ : Measure E) [μ.IsAddHaarMeasure]
    (ℓ : E →L[ℝ] ℝ) (v : E) (hv : ℓ v ≠ 0)
    (Hs : ℕ → E → ℂ) (hcont : ∀ j, Continuous (Hs j))
    (hderiv : ∀ (j : ℕ) (x : E), HasDerivAt (fun t : ℝ => Hs j (x + t • v)) (Hs (j + 1) x) 0)
    (hper : ∀ (j : ℕ) (x : E) (i : ι),
      Complex.exp (2 * Real.pi * Complex.I * ℓ (x + b i)) * Hs j (x + b i) =
        Complex.exp (2 * Real.pi * Complex.I * ℓ x) * Hs j x)
    (M : ℕ) :
    ‖∫ x in ZSpan.fundamentalDomain b, Complex.exp (2 * Real.pi * Complex.I * ℓ x) * Hs 0 x ∂μ‖ ≤
      ((2 * Real.pi * |ℓ v|)⁻¹) ^ M * ∫ x in ZSpan.fundamentalDomain b, ‖Hs M x‖ ∂μ := by
  set c : ℂ := 2 * Real.pi * Complex.I * ℓ v with hc
  have hc0 : c ≠ 0 := by
    rw [hc]
    refine mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero ?_) Complex.I_ne_zero) ?_
    · exact_mod_cast Real.pi_pos.ne'
    · exact_mod_cast hv
  have hnormc : ‖c‖ = 2 * Real.pi * |ℓ v| := by
    rw [hc]
    simp [abs_of_pos Real.pi_pos]

  set A : ℕ → ℂ := fun j => ∫ x in ZSpan.fundamentalDomain b, chr ℓ x * Hs j x ∂μ with hA
  have hstep : ∀ j : ℕ, A j = -c⁻¹ * A (j + 1) := by
    intro j
    have h := step b μ ℓ v (hcont j) (hcont (j + 1)) (hderiv j) (hper j)

    have h' : c * A j = -A (j + 1) := eq_neg_of_add_eq_zero_left h
    field_simp
    linear_combination h'
  have hiter : ∀ M : ℕ, A 0 = (-c⁻¹) ^ M * A M := by
    intro M
    induction M with
    | zero => simp
    | succ M ih => rw [ih, hstep M, pow_succ, mul_assoc]

  have hA0 : (∫ x in ZSpan.fundamentalDomain b, Complex.exp (2 * Real.pi * Complex.I * ℓ x) * Hs 0 x ∂μ) = A 0 := rfl
  rw [hA0, hiter M, norm_mul, norm_pow, norm_neg, norm_inv, hnormc]
  gcongr
  calc ‖A M‖ ≤ ∫ x in ZSpan.fundamentalDomain b, ‖chr ℓ x * Hs M x‖ ∂μ := norm_integral_le_integral_norm _
    _ = ∫ x in ZSpan.fundamentalDomain b, ‖Hs M x‖ ∂μ := by
        refine setIntegral_congr_fun (ZSpan.fundamentalDomain_measurableSet b) fun x _ => ?_
        rw [norm_mul, norm_chr, one_mul]

end S_ZSpan_norm_setIntegral_fundamentalDomain_cexp_mul_le_inv_pow_mul_setIntegral_norm_of_hasDerivAt
end P2MW

-- merged from Theorems/Thm_ZSpan_norm_setIntegral_fundamentalDomain_cexp_mul_le_inv_pow_mul_setIntegral_norm_of_hasDerivAt.lean
section
set_option autoImplicit false

open MeasureTheory

theorem ZSpan.norm_setIntegral_fundamentalDomain_cexp_mul_le_inv_pow_mul_setIntegral_norm_of_hasDerivAt
    {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (b : Module.Basis ι ℝ E) (μ : Measure E) [μ.IsAddHaarMeasure]
    (ℓ : E →L[ℝ] ℝ) (v : E) (hv : ℓ v ≠ 0)
    (Hs : ℕ → E → ℂ) (hcont : ∀ j, Continuous (Hs j))
    (hderiv : ∀ (j : ℕ) (x : E), HasDerivAt (fun t : ℝ => Hs j (x + t • v)) (Hs (j + 1) x) 0)
    (hper : ∀ (j : ℕ) (x : E) (i : ι),
      Complex.exp (2 * Real.pi * Complex.I * ℓ (x + b i)) * Hs j (x + b i) =
        Complex.exp (2 * Real.pi * Complex.I * ℓ x) * Hs j x)
    (M : ℕ) :
    ‖∫ x in ZSpan.fundamentalDomain b, Complex.exp (2 * Real.pi * Complex.I * ℓ x) * Hs 0 x ∂μ‖ ≤
      ((2 * Real.pi * |ℓ v|)⁻¹) ^ M * ∫ x in ZSpan.fundamentalDomain b, ‖Hs M x‖ ∂μ := by p2m_exact_reverting @_root_.P2MW.S_ZSpan_norm_setIntegral_fundamentalDomain_cexp_mul_le_inv_pow_mul_setIntegral_norm_of_hasDerivAt.solution

end
