module
public import Mathlib.NumberTheory.NumberField.Basic
public import Mathlib.RingTheory.DedekindDomain.AdicValuation
public import Mathlib.RingTheory.Ideal.Norm.AbsNorm
public import Mathlib.NumberTheory.SumPrimeReciprocals
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import P2M.Util
public import P2M.Sol.S_NumberField_summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField

theorem NumberField.summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat
    (θ C : ℝ) (hθ : 1 < θ) (hC : 0 ≤ C) (k : ℕ) :
    (∀ v : HeightOneSpectrum (𝓞 ℚ),
        Summable (fun m : ℕ => ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ))) ∧
      Summable (fun v : HeightOneSpectrum (𝓞 ℚ) =>
        C * ∑' m : ℕ, ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat.solution
