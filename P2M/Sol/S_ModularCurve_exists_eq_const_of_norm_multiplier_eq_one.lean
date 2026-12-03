import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.OfNorm
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Modular
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.ScottTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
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
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Module.Extr
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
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
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Order.ExtrClosure
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularCurve_exists_eq_const_of_norm_multiplier_eq_one

open scoped MatrixGroups Real Manifold ModularForm
open UpperHalfPlane Filter Topology Complex Function Metric

namespace ModularCurve
namespace UnitaryAutomorphicUnit

local notation "𝕢" => Function.Periodic.qParam

theorem hasDerivAt_smul_ofComplex (γ : SL(2, ℤ)) (τ : ℍ) :
    HasDerivAt (fun z : ℂ => ((γ • ofComplex z : ℍ) : ℂ))
      (denom (Matrix.SpecialLinearGroup.mapGL ℝ γ) ↑τ ^ (-2 : ℤ)) ↑τ := by
  set G : GL (Fin 2) ℝ := Matrix.SpecialLinearGroup.mapGL ℝ γ with hG
  have hdet : (G : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := by
    rw [← Matrix.GeneralLinearGroup.val_det_apply, hG, Matrix.SpecialLinearGroup.det_mapGL,
      Units.val_one]
  have hpos : (0:ℝ) < (G : Matrix (Fin 2) (Fin 2) ℝ).det := by rw [hdet]; norm_num
  have h1 := (UpperHalfPlane.hasStrictDerivAt_smul hpos τ).hasDerivAt
  have h2 : (fun z : ℂ => ((G • ofComplex z : ℍ) : ℂ))
      = fun z : ℂ => ((γ • ofComplex z : ℍ) : ℂ) := by
    funext z
    rw [MulAction.compHom_smul_def]
  rw [h2] at h1
  convert h1 using 1 <;> try rfl
  rw [hdet]
  push_cast
  rw [zpow_neg, one_div]
  norm_cast

theorem tendsto_vadd_atImInfty (x : ℝ) :
    Tendsto (fun z : ℍ => x +ᵥ z) atImInfty atImInfty := by
  simp only [atImInfty, tendsto_comap_iff, Function.comp_def]
  exact tendsto_comap.congr fun z => (vadd_im x z).symm

theorem conj_T_zpow_mem_Gamma0 (N : ℕ) (δ : SL(2, ℤ)) :
    δ * ModularGroup.T ^ (N : ℤ) * δ⁻¹ ∈ CongruenceSubgroup.Gamma0 N := by
  have hTmem : ModularGroup.T ^ (N : ℤ) ∈ CongruenceSubgroup.Gamma N := by
    simpa using CongruenceSubgroup.ModularGroup_T_pow_mem_Gamma (N : ℤ) (N : ℤ) dvd_rfl
  have hconj : δ * ModularGroup.T ^ (N : ℤ) * δ⁻¹ ∈ CongruenceSubgroup.Gamma N :=
    (CongruenceSubgroup.Gamma_normal N).conj_mem _ hTmem δ
  exact CongruenceSubgroup.Gamma0_mem.mpr (CongruenceSubgroup.Gamma_mem.mp hconj).2.2.1

section Main

variable {N : ℕ} [NeZero N] {F : ℍ → ℂ} {χ : CongruenceSubgroup.Gamma0 N → ℂ}

local notation "Γ" => CongruenceSubgroup.Gamma0 N

structure Hyp (F : ℍ → ℂ) (χ : CongruenceSubgroup.Gamma0 N → ℂ) : Prop where
  holo : DifferentiableOn ℂ (fun z : ℂ => F (ofComplex z)) {z : ℂ | 0 < z.im}
  mult : ∀ (γ : CongruenceSubgroup.Gamma0 N) (τ : ℍ), F ((γ : SL(2, ℤ)) • τ) = χ γ * F τ
  unit : ∀ γ : CongruenceSubgroup.Gamma0 N, ‖χ γ‖ = 1
  cusp : ∀ σ : SL(2, ℤ), ∃ L : ℂ, L ≠ 0 ∧ Tendsto (fun τ : ℍ => F (σ • τ)) atImInfty (𝓝 L)

omit [NeZero N] in

theorem norm_apply_smul (h : Hyp F χ) {γ : SL(2, ℤ)} (hγ : γ ∈ Γ) (z : ℍ) :
    ‖F (γ • z)‖ = ‖F z‖ := by
  have := h.mult ⟨γ, hγ⟩ z
  rw [show ((⟨γ, hγ⟩ : Γ) : SL(2, ℤ)) = γ from rfl] at this
  rw [this, norm_mul, h.unit, one_mul]

omit [NeZero N] in

theorem apply_smul_T_zpow_smul (h : Hyp F χ) (δ : SL(2, ℤ)) (w : ℍ) :
    F (δ • (ModularGroup.T ^ (N : ℤ) • w)) = F (δ • w) := by
  obtain ⟨L, hL0, hL⟩ := h.cusp δ
  set γ₀ : Γ := ⟨δ * ModularGroup.T ^ (N : ℤ) * δ⁻¹, conj_T_zpow_mem_Gamma0 N δ⟩ with hγ₀
  have hkey : ∀ w : ℍ, (γ₀ : SL(2, ℤ)) • ((δ : SL(2, ℤ)) • w)
      = δ • (ModularGroup.T ^ (N : ℤ) • w) := by
    intro w
    rw [hγ₀]
    change (δ * ModularGroup.T ^ (N : ℤ) * δ⁻¹ : SL(2, ℤ)) • ((δ : SL(2, ℤ)) • w) = _
    rw [← mul_smul, ← mul_smul]
    congr 1
    group
  have hc' : ∀ w : ℍ, F (δ • (ModularGroup.T ^ (N : ℤ) • w)) = χ γ₀ * F (δ • w) := by
    intro w
    rw [← hkey]
    exact h.mult γ₀ (δ • w)

  have hlim1 : Tendsto (fun w : ℍ => F (δ • (ModularGroup.T ^ (N : ℤ) • w))) atImInfty (𝓝 L) := by
    have hfun : (fun w : ℍ => F (δ • (ModularGroup.T ^ (N : ℤ) • w)))
        = (fun w : ℍ => F (δ • w)) ∘ fun w : ℍ => (((N : ℤ) : ℤ) : ℝ) +ᵥ w := by
      funext w
      simp only [Function.comp_apply, UpperHalfPlane.modular_T_zpow_smul]
    rw [hfun]
    exact hL.comp (tendsto_vadd_atImInfty _)
  have hlim2 : Tendsto (fun w : ℍ => F (δ • (ModularGroup.T ^ (N : ℤ) • w))) atImInfty
      (𝓝 (χ γ₀ * L)) := by
    have : (fun w : ℍ => F (δ • (ModularGroup.T ^ (N : ℤ) • w))) = fun w => χ γ₀ * F (δ • w) :=
      funext hc'
    rw [this]
    exact hL.const_mul _
  have hχ1 : χ γ₀ = 1 := by
    have hEq : L = χ γ₀ * L := tendsto_nhds_unique hlim1 hlim2
    have : (χ γ₀ - 1) * L = 0 := by rw [sub_mul, one_mul, ← hEq, sub_self]
    rcases mul_eq_zero.mp this with h1 | h1
    · exact sub_eq_zero.mp h1
    · exact absurd h1 hL0
  rw [hc' w, hχ1, one_mul]

noncomputable def K (F : ℍ → ℂ) (ρ : SL(2, ℤ)) : ℍ → ℂ := fun w => F (ρ⁻¹ • w)

omit [NeZero N] in
theorem K_periodic (h : Hyp F χ) (ρ : SL(2, ℤ)) :
    Periodic (K F ρ ∘ ofComplex) (N : ℝ) := by
  intro z
  by_cases hz : 0 < z.im
  · have hz' : 0 < (z + (N : ℝ)).im := by simpa using hz
    simp only [Function.comp_apply, K]
    rw [ofComplex_apply_of_im_pos hz', ofComplex_apply_of_im_pos hz]
    have hT : (⟨z + (N : ℝ), hz'⟩ : ℍ) = ModularGroup.T ^ (N : ℤ) • (⟨z, hz⟩ : ℍ) := by
      rw [UpperHalfPlane.modular_T_zpow_smul]
      ext1
      simp [UpperHalfPlane.coe_vadd, add_comm]
    rw [hT, apply_smul_T_zpow_smul h ρ⁻¹]
  · have hz : z.im ≤ 0 := not_lt.mp hz
    have hz' : (z + (N : ℝ)).im ≤ 0 := by simpa using hz
    simp only [Function.comp_apply, ofComplex_apply_eq_of_im_nonpos hz' hz]

omit [NeZero N] in
theorem K_mdifferentiable (h : Hyp F χ) (ρ : SL(2, ℤ)) : MDiff (K F ρ) := by
  intro τ
  rw [UpperHalfPlane.mdifferentiableAt_iff]
  have h1 : DifferentiableAt ℂ (fun z : ℂ => ((ρ⁻¹ • ofComplex z : ℍ) : ℂ)) ↑τ :=
    (hasDerivAt_smul_ofComplex ρ⁻¹ τ).differentiableAt
  have h2 : DifferentiableAt ℂ (fun z : ℂ => F (ofComplex z)) ((ρ⁻¹ • τ : ℍ) : ℂ) :=
    h.holo.differentiableAt (isOpen_upperHalfPlaneSet.mem_nhds (ρ⁻¹ • τ).im_pos)
  have h3 : ((ρ⁻¹ • τ : ℍ) : ℂ) = (fun z : ℂ => ((ρ⁻¹ • ofComplex z : ℍ) : ℂ)) ↑τ := by
    simp only [ofComplex_apply]
  rw [h3] at h2
  have h4 := h2.comp (↑τ : ℂ) h1
  have hfun : K F ρ ∘ ofComplex
      = (fun z : ℂ => F (ofComplex z)) ∘ (fun z : ℂ => ((ρ⁻¹ • ofComplex z : ℍ) : ℂ)) := by
    funext z
    simp only [Function.comp_apply, K, ofComplex_apply]
  rw [hfun]
  exact h4

omit [NeZero N] in
theorem K_tendsto (h : Hyp F χ) (ρ : SL(2, ℤ)) :
    ∃ M : ℂ, Tendsto (K F ρ) atImInfty (𝓝 M) := by
  obtain ⟨L, -, hL⟩ := h.cusp ρ⁻¹
  exact ⟨L, hL⟩

omit [NeZero N] in
theorem K_bounded (h : Hyp F χ) (ρ : SL(2, ℤ)) :
    IsBoundedAtImInfty (K F ρ) := by
  obtain ⟨M, hM⟩ := K_tendsto h ρ
  have := hM.isBigO_one ℝ
  exact this

noncomputable def Φ (N : ℕ) (F : ℍ → ℂ) (ρ : SL(2, ℤ)) : ℂ → ℂ :=
  UpperHalfPlane.cuspFunction (N : ℝ) (K F ρ)

theorem hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)

theorem Φ_differentiableOn (h : Hyp F χ) (ρ : SL(2, ℤ)) :
    DifferentiableOn ℂ (Φ N F ρ) (ball 0 1) :=
  differentiableOn_cuspFunction_ball hNpos (K_periodic h ρ) (K_mdifferentiable h ρ)
    (K_bounded h ρ)

theorem Φ_qParam (h : Hyp F χ) (ρ : SL(2, ℤ)) (w : ℍ) :
    Φ N F ρ (𝕢 (N : ℝ) ↑w) = F (ρ⁻¹ • w) :=
  UpperHalfPlane.eq_cuspFunction w (hNpos (N := N)).ne' (K_periodic h ρ)

omit [NeZero N] in
theorem qParam_mem_ball (w : ℍ) : 𝕢 (N : ℝ) ↑w ∈ ball (0 : ℂ) 1 ∨ (N : ℝ) ≤ 0 := by
  by_cases hN : (0 : ℝ) < N
  · left
    rw [mem_ball_zero_iff, Function.Periodic.norm_qParam]
    have him : (0:ℝ) < Complex.im ↑w := w.2
    calc Real.exp (-2 * π * Complex.im ↑w / N) < Real.exp 0 :=
          Real.exp_lt_exp.mpr (by
            apply div_neg_of_neg_of_pos _ hN
            nlinarith [Real.pi_pos])
      _ = 1 := Real.exp_zero
  · right; exact not_lt.mp hN

theorem qParam_mem_ball' (w : ℍ) : 𝕢 (N : ℝ) ↑w ∈ ball (0 : ℂ) 1 := by
  rcases qParam_mem_ball (N := N) w with h | h
  · exact h
  · exact absurd hNpos (not_lt.mpr h)

theorem qParam_mem_closedBall {w : ℍ} (hw : 1 / 2 ≤ w.im) :
    𝕢 (N : ℝ) ↑w ∈ closedBall (0 : ℂ) (Real.exp (-π / N)) := by
  rw [mem_closedBall_zero_iff, Function.Periodic.norm_qParam, Real.exp_le_exp, UpperHalfPlane.coe_im]
  rw [div_le_div_iff_of_pos_right hNpos]
  nlinarith [Real.pi_pos]

theorem F_const (h : Hyp F χ) : ∃ c : ℂ, ∀ z : ℍ, F z = c := by
  classical
  haveI : Fintype (SL(2, ℤ) ⧸ Γ) := Subgroup.fintypeQuotientOfFiniteIndex
  set r : ℝ := Real.exp (-π / N) with hr
  have hr0 : 0 ≤ r := (Real.exp_pos _).le
  have hr1 : r < 1 := by
    rw [hr, Real.exp_lt_one_iff]
    exact div_neg_of_neg_of_pos (neg_lt_zero.mpr Real.pi_pos) hNpos

  have hmax : ∀ j : SL(2, ℤ) ⧸ Γ, ∃ q ∈ closedBall (0 : ℂ) r,
      IsMaxOn (norm ∘ Φ N F j.out) (closedBall (0 : ℂ) r) q := fun j =>
    (isCompact_closedBall (0 : ℂ) r).exists_isMaxOn (nonempty_closedBall.mpr hr0)
      (((Φ_differentiableOn h j.out).continuousOn.mono (closedBall_subset_ball hr1)).norm)
  choose q hq hqmax using hmax
  set m : SL(2, ℤ) ⧸ Γ → ℝ := fun j => ‖Φ N F j.out (q j)‖ with hm
  obtain ⟨j₀, -, hj₀⟩ := Finset.exists_max_image Finset.univ m ⟨(1 : SL(2, ℤ)), Finset.mem_univ _⟩
  set B : ℝ := m j₀ with hB

  have hbound : ∀ z : ℍ, ‖F z‖ ≤ B := by
    intro z
    obtain ⟨g, hg⟩ := ModularGroup.exists_one_half_le_im_smul z
    obtain ⟨g0, hg0⟩ := QuotientGroup.mk_out_eq_mul Γ g
    set j : SL(2, ℤ) ⧸ Γ := QuotientGroup.mk g with hj
    have h1 : ‖F z‖ = ‖Φ N F j.out (𝕢 (N : ℝ) ↑(g • z))‖ := by
      rw [Φ_qParam h, hg0, mul_inv_rev, mul_smul, inv_smul_smul]
      exact (norm_apply_smul h (inv_mem g0.2) z).symm
    rw [h1]
    exact (hqmax j (qParam_mem_closedBall hg)).trans (hj₀ j (Finset.mem_univ _))

  set ρ₀ : SL(2, ℤ) := j₀.out with hρ₀
  have hΦd : DifferentiableOn ℂ (Φ N F ρ₀) (ball 0 1) := Φ_differentiableOn h ρ₀
  have hnonzero : ∀ p ∈ ball (0 : ℂ) 1, p ≠ 0 → ‖Φ N F ρ₀ p‖ ≤ B := by
    intro p hp hp0
    have him : 0 < (Function.Periodic.invQParam (N : ℝ) p).im :=
      Function.Periodic.im_invQParam_pos_of_norm_lt_one hNpos (mem_ball_zero_iff.mp hp) hp0
    have : Φ N F ρ₀ p = F (ρ₀⁻¹ • ⟨_, him⟩) := by
      rw [Φ, UpperHalfPlane.cuspFunction, Function.Periodic.cuspFunction_eq_of_nonzero _ _ hp0,
        Function.comp_apply, K, ofComplex_apply_of_im_pos him]
    rw [this]
    exact hbound _
  have hall : ∀ p ∈ ball (0 : ℂ) 1, ‖Φ N F ρ₀ p‖ ≤ B := by
    intro p hp
    rcases eq_or_ne p 0 with rfl | hp0
    · have hcont : ContinuousAt (Φ N F ρ₀) 0 :=
        (hΦd.differentiableAt (ball_mem_nhds 0 one_pos)).continuousAt
      have ht : Tendsto (fun p => ‖Φ N F ρ₀ p‖) (𝓝[≠] 0) (𝓝 ‖Φ N F ρ₀ 0‖) :=
        (hcont.tendsto.mono_left nhdsWithin_le_nhds).norm
      refine le_of_tendsto ht ?_
      filter_upwards [self_mem_nhdsWithin,
        mem_nhdsWithin_of_mem_nhds (ball_mem_nhds (0 : ℂ) one_pos)] with p hp0 hp1
      exact hnonzero p hp1 hp0
    · exact hnonzero p hp hp0
  have hq₀ball : q j₀ ∈ ball (0 : ℂ) 1 := closedBall_subset_ball hr1 (hq j₀)
  have hismax : IsMaxOn (norm ∘ Φ N F ρ₀) (ball 0 1) (q j₀) := by
    intro p hp
    exact hall p hp
  have hconst := Complex.eq_const_of_exists_max hΦd hq₀ball hismax

  refine ⟨Φ N F ρ₀ (q j₀), fun z => ?_⟩
  have h1 : F z = Φ N F ρ₀ (𝕢 (N : ℝ) ↑(ρ₀ • z)) := by
    rw [Φ_qParam h, inv_smul_smul]
  rw [h1]
  exact hconst (qParam_mem_ball' _)

end Main

end ModularCurve.UnitaryAutomorphicUnit

open UpperHalfPlane in
open scoped MatrixGroups Topology in
theorem solution
    {N : ℕ} [NeZero N] (F : ℍ → ℂ) (χ : CongruenceSubgroup.Gamma0 N → ℂ)
    (hF : DifferentiableOn ℂ (fun z : ℂ => F (ofComplex z)) {z : ℂ | 0 < z.im})
    (hχ : ∀ (γ : CongruenceSubgroup.Gamma0 N) (τ : ℍ), F ((γ : SL(2, ℤ)) • τ) = χ γ * F τ)
    (hunit : ∀ γ : CongruenceSubgroup.Gamma0 N, ‖χ γ‖ = 1)
    (hcusp : ∀ σ : SL(2, ℤ), ∃ L : ℂ, L ≠ 0 ∧
      Filter.Tendsto (fun τ : ℍ => F (σ • τ)) atImInfty (𝓝 L)) :
    ∃ C : ℂ, ∀ τ : ℍ, F τ = C :=
  ModularCurve.UnitaryAutomorphicUnit.F_const ⟨hF, hχ, hunit, hcusp⟩

end S_ModularCurve_exists_eq_const_of_norm_multiplier_eq_one
end P2MW

-- merged from Theorems/Thm_ModularCurve_exists_eq_const_of_norm_multiplier_eq_one.lean
section
open UpperHalfPlane
open scoped MatrixGroups Topology

theorem ModularCurve.exists_eq_const_of_norm_multiplier_eq_one
    {N : ℕ} [NeZero N] (F : ℍ → ℂ) (χ : CongruenceSubgroup.Gamma0 N → ℂ)
    (hF : DifferentiableOn ℂ (fun z : ℂ => F (ofComplex z)) {z : ℂ | 0 < z.im})
    (hχ : ∀ (γ : CongruenceSubgroup.Gamma0 N) (τ : ℍ), F ((γ : SL(2, ℤ)) • τ) = χ γ * F τ)
    (hunit : ∀ γ : CongruenceSubgroup.Gamma0 N, ‖χ γ‖ = 1)
    (hcusp : ∀ σ : SL(2, ℤ), ∃ L : ℂ, L ≠ 0 ∧
      Filter.Tendsto (fun τ : ℍ => F (σ • τ)) atImInfty (𝓝 L)) :
    ∃ C : ℂ, ∀ τ : ℍ, F τ = C := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_eq_const_of_norm_multiplier_eq_one.solution

end
