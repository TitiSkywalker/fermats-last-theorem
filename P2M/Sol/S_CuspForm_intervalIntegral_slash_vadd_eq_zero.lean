import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.PowerSeries.Basic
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

namespace P2MW.S_CuspForm_intervalIntegral_slash_vadd_eq_zero

set_option autoImplicit false

noncomputable section

open scoped MatrixGroups ModularForm UpperHalfPlane Manifold
open UpperHalfPlane

namespace Ws41
namespace L5a

theorem gamma_le_gamma1_of_level (n : ℕ) : CongruenceSubgroup.Gamma n ≤ CongruenceSubgroup.Gamma1 n := by
  intro γ hγ
  rw [CongruenceSubgroup.Gamma_mem] at hγ
  exact (CongruenceSubgroup.Gamma1_mem n γ).mpr ⟨hγ.1, hγ.2.2.2, hγ.2.2.1⟩

theorem slash_vadd_natCast {n : ℕ} {k : ℤ} (f : ℍ → ℂ)
    (hf : ∀ ε : SL(2, ℤ), ε ∈ CongruenceSubgroup.Gamma1 n → f ∣[k] (ε : GL (Fin 2) ℝ) = f)
    (ρ : SL(2, ℤ)) (w : ℍ) :
    (f ∣[k] (ρ : GL (Fin 2) ℝ)) ((n : ℝ) +ᵥ w) = (f ∣[k] (ρ : GL (Fin 2) ℝ)) w := by
  have hT : ModularGroup.T ^ (n : ℤ) ∈ CongruenceSubgroup.Gamma n := by
    simpa using CongruenceSubgroup.ModularGroup_T_pow_mem_Gamma (n : ℤ) (n : ℤ) dvd_rfl
  have hκ : ρ * ModularGroup.T ^ (n : ℤ) * ρ⁻¹ ∈ CongruenceSubgroup.Gamma1 n :=
    gamma_le_gamma1_of_level n ((CongruenceSubgroup.Gamma_normal n).conj_mem _ hT ρ)
  have hfκ : f ∣[k] (ρ * ModularGroup.T ^ (n : ℤ) * ρ⁻¹) = f := hf _ hκ
  have hslash : (f ∣[k] ρ) ∣[k] (ModularGroup.T ^ (n : ℤ)) = f ∣[k] ρ := by
    rw [← SlashAction.slash_mul,
      show ρ * ModularGroup.T ^ (n : ℤ) = (ρ * ModularGroup.T ^ (n : ℤ) * ρ⁻¹) * ρ by group,
      SlashAction.slash_mul, hfκ]
  have h := congr_fun hslash w
  have hden : denom ((ModularGroup.T ^ (n : ℤ) : SL(2, ℤ)) : GL (Fin 2) ℝ) w = 1 := by
    rw [ModularGroup.denom_apply, ModularGroup.coe_T_zpow]
    simp
  rw [ModularForm.SL_slash_apply, modular_T_zpow_smul, hden, _root_.one_zpow, mul_one, Int.cast_natCast] at h
  exact h

theorem intervalIntegral_slash_vadd_eq_zero {n : ℕ} (hn : n ≠ 0) {k : ℤ} (f : ℍ → ℂ)
    (hf_hol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f)
    (hf : ∀ ε : SL(2, ℤ), ε ∈ CongruenceSubgroup.Gamma1 n → f ∣[k] (ε : GL (Fin 2) ℝ) = f)
    (ρ : SL(2, ℤ)) (hρ : IsZeroAtImInfty (f ∣[k] (ρ : GL (Fin 2) ℝ))) (z : ℍ) :
    ∫ s in (0 : ℝ)..(n : ℝ), (f ∣[k] (ρ : GL (Fin 2) ℝ)) (s +ᵥ z) = 0 := by
  have hnpos : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hFper : ∀ w : ℍ, (f ∣[k] (ρ : GL (Fin 2) ℝ)) ((n : ℝ) +ᵥ w)
      = (f ∣[k] (ρ : GL (Fin 2) ℝ)) w := fun w => slash_vadd_natCast f hf ρ w
  set F : ℍ → ℂ := f ∣[k] (ρ : GL (Fin 2) ℝ) with hFdef
  have hper : Function.Periodic (F ∘ UpperHalfPlane.ofComplex) (n : ℝ) := by
    intro w
    by_cases hw : 0 < w.im
    · have hw' : 0 < (w + (n : ℝ)).im := by simpa using hw
      simp only [Function.comp_apply, UpperHalfPlane.ofComplex_apply_of_im_pos hw',
        UpperHalfPlane.ofComplex_apply_of_im_pos hw]
      rw [← hFper ⟨w, hw⟩]
      congr 1
      apply UpperHalfPlane.ext
      simp [add_comm]
    · have hw₀ : w.im ≤ 0 := not_lt.mp hw
      have hw' : (w + (n : ℝ)).im ≤ 0 := by simpa using hw₀
      simp only [Function.comp_apply, UpperHalfPlane.ofComplex_apply_of_im_nonpos hw',
        UpperHalfPlane.ofComplex_apply_of_im_nonpos hw₀]
  have hhol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) F := hf_hol.slash k _
  have hbdd : IsBoundedAtImInfty F := hρ.isBoundedAtImInfty
  have h0 := UpperHalfPlane.qExpansion_coeff_eq_intervalIntegral hnpos hper hhol hbdd 0 z.im_pos
  rw [UpperHalfPlane.qExpansion_coeff_zero hnpos
      (UpperHalfPlane.analyticAt_cuspFunction_zero hnpos hper hhol hbdd) hper,
    hρ.valueAtInfty_eq_zero] at h0
  simp only [pow_zero, div_one, one_mul] at h0
  set G : ℝ → ℂ := fun u => F ⟨(u : ℂ) + z.im * Complex.I, by simpa using z.im_pos⟩ with hGdef
  have hint : ∫ u in (0 : ℝ)..(n : ℝ), G u = 0 := by
    have hn' : (1 : ℂ) / ((n : ℝ) : ℂ) ≠ 0 := one_div_ne_zero (by exact_mod_cast hn)
    rcases mul_eq_zero.mp h0.symm with h | h
    · exact absurd h hn'
    · exact h
  have hGper : Function.Periodic G (n : ℝ) := by
    intro u
    simp only [hGdef]
    conv_rhs => rw [← hFper]
    congr 1
    apply UpperHalfPlane.ext
    simp only [coe_vadd]
    push_cast
    ring
  have hshift : ∀ s : ℝ, F (s +ᵥ z) = G (s + z.re) := by
    intro s
    simp only [hGdef]
    congr 1
    apply UpperHalfPlane.ext
    simp only [coe_vadd]
    push_cast
    rw [add_assoc, UpperHalfPlane.re_add_im]
  simp_rw [hshift]
  rw [intervalIntegral.integral_comp_add_right G z.re, zero_add, add_comm (n : ℝ) z.re,
    hGper.intervalIntegral_add_eq z.re 0, zero_add, hint]

end Ws41.L5a

end

open scoped MatrixGroups ModularForm Manifold

theorem solution
    {M : ℕ} [NeZero M] {k : ℤ} (h : CuspForm (CongruenceSubgroup.Gamma1 M) k) (ρ : SL(2, ℤ))
    (z : UpperHalfPlane) :
    ∫ s in (0 : ℝ)..(M : ℝ), ((⇑h) ∣[k] (ρ : GL (Fin 2) ℝ)) (s +ᵥ z) = 0 := by
  have hhol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (⇑h) := ModularFormClass.holo h
  have hinv : ∀ ε : SL(2, ℤ), ε ∈ CongruenceSubgroup.Gamma1 M →
      (⇑h) ∣[k] (ε : GL (Fin 2) ℝ) = ⇑h := fun ε hε =>
    SlashInvariantForm.slash_action_eqn h _ (Subgroup.mem_map_of_mem _ hε)
  have hρ : UpperHalfPlane.IsZeroAtImInfty ((⇑h) ∣[k] (ρ : GL (Fin 2) ℝ)) := by
    rw [← ModularForm.SL_slash]
    exact CuspFormClass.zero_at_infty_slash h ρ
  exact Ws41.L5a.intervalIntegral_slash_vadd_eq_zero (NeZero.ne M) (⇑h) hhol hinv ρ hρ z

end S_CuspForm_intervalIntegral_slash_vadd_eq_zero
end P2MW

-- merged from Theorems/Thm_CuspForm_intervalIntegral_slash_vadd_eq_zero.lean
section
set_option autoImplicit false

open scoped MatrixGroups ModularForm

theorem CuspForm.intervalIntegral_slash_vadd_eq_zero
    {M : ℕ} [NeZero M] {k : ℤ} (h : CuspForm (CongruenceSubgroup.Gamma1 M) k) (ρ : SL(2, ℤ))
    (z : UpperHalfPlane) :
    ∫ s in (0 : ℝ)..(M : ℝ), ((⇑h) ∣[k] (ρ : GL (Fin 2) ℝ)) (s +ᵥ z) = 0 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_intervalIntegral_slash_vadd_eq_zero.solution

end
