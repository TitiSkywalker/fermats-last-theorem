import Definitions.Def_AutomorphicForm_HeckeEigensystem
import Definitions.Def_DedekindDomain_Completion_BaseChange
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.Analysis.Quaternion
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Definitions.Def_DedekindDomain_AdicValuation_InlineSpecific
import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_IsModuleTopology
import Definitions.Def_Mathlib_RightActionInstances
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
import P2M.Util
namespace P2MW.S_AutomorphicForm_exists_norm_one_sub_mul_inv_eq_zpow_neg_of_ne

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open NumberField IsDedekindDomain

noncomputable section

namespace P2mWInert

namespace G8

open AutomorphicForm

section Norms

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

abbrev qv : ℝ := (Ideal.absNorm v.asIdeal : ℝ)

theorem one_lt_qv : 1 < qv K v := by
  have := NumberField.HeightOneSpectrum.one_lt_absNorm v
  unfold qv
  exact_mod_cast this

theorem exists_norm_eq_zpow_and_v_eq {x : v.adicCompletion K} (hx : x ≠ 0) :
    ∃ k : ℤ, ‖x‖ = qv K v ^ k ∧ (Valued.v x : WithZero (Multiplicative ℤ)) = WithZero.exp k := by
  have hv0 : (Valued.v x : WithZero (Multiplicative ℤ)) ≠ 0 := (Valuation.ne_zero_iff _).2 hx
  refine ⟨Multiplicative.toAdd (WithZero.unzero hv0), ?_, ?_⟩
  · rw [NumberField.FinitePlace.norm_def, WithZeroMulInt.toNNReal_neg_apply _ hv0]
    push_cast
    rfl
  · conv_lhs => rw [← WithZero.coe_unzero hv0]
    rfl

end Norms

section Unramified

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w)

scoped instance isScalarTower_int : IsScalarTower (v.adicCompletionIntegers K) (w.1.adicCompletionIntegers L)
    (w.1.adicCompletion L) :=
  IsScalarTower.of_algebraMap_eq fun _ => rfl

variable (hw : Ideal.ramificationIdx' (HeightOneSpectrum.under (𝓞 K) w.1).asIdeal w.1.asIdeal = 1)
include hw

variable (θ : (w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L))

end Unramified

section Extraction

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L))

local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "Lw" => HeightOneSpectrum.adicCompletion L (Subtype.val w)

variable (hw : Ideal.ramificationIdx' (HeightOneSpectrum.under (𝓞 K) w.1).asIdeal w.1.asIdeal = 1)

omit L w in

theorem norm_div_eq_one_and_exists_of_norm_eq (a b : Kvˣ) (hab : a ≠ b) (h : ‖(a : Kv)‖ = ‖(b : Kv)‖) :
    ‖((b * a⁻¹ : Kvˣ) : Kv)‖ = 1 ∧
      ∃ d : ℕ, ‖1 - ((b * a⁻¹ : Kvˣ) : Kv)‖ = (Ideal.absNorm v.asIdeal : ℝ) ^ (-(d : ℤ)) := by
  have ha0 : ‖(a : Kv)‖ ≠ 0 := norm_ne_zero_iff.2 a.ne_zero
  have hn : ‖((b * a⁻¹ : Kvˣ) : Kv)‖ = 1 := by
    rw [Units.val_mul, Units.val_inv_eq_inv_val, norm_mul, norm_inv, ← h, mul_inv_cancel₀ ha0]
  refine ⟨hn, ?_⟩
  have hne : (1 : Kv) - ((b * a⁻¹ : Kvˣ) : Kv) ≠ 0 := by
    intro h0
    apply hab
    have h1 : ((b * a⁻¹ : Kvˣ) : Kv) = 1 := (sub_eq_zero.1 h0).symm
    have h2 : b * a⁻¹ = 1 := Units.ext h1
    rw [mul_inv_eq_one] at h2
    exact h2.symm
  obtain ⟨k, hk, -⟩ := exists_norm_eq_zpow_and_v_eq K v hne
  have hle : ‖(1 : Kv) - ((b * a⁻¹ : Kvˣ) : Kv)‖ ≤ 1 := by
    rw [sub_eq_add_neg]
    refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (by rw [norm_one]) ?_)
    rw [norm_neg]; exact hn.le
  have hk0 : k ≤ 0 := by
    by_contra hk0
    have h1 : (1 : ℝ) < qv K v ^ k := one_lt_zpow₀ (one_lt_qv K v) (by omega)
    rw [hk] at hle
    exact absurd (lt_of_lt_of_le h1 hle) (lt_irrefl _)
  refine ⟨(-k).toNat, ?_⟩
  rw [hk, Int.toNat_of_nonneg (by omega), neg_neg]

end Extraction

end G8
p2m_reactivate "P2MW.S_AutomorphicForm_exists_norm_one_sub_mul_inv_eq_zpow_neg_of_ne.P2mWInert.G8"

end P2mWInert
p2m_reactivate "P2MW.S_AutomorphicForm_exists_norm_one_sub_mul_inv_eq_zpow_neg_of_ne.P2mWInert.G8 P2MW.S_AutomorphicForm_exists_norm_one_sub_mul_inv_eq_zpow_neg_of_ne.P2mWInert"

end
p2m_reactivate "P2MW.S_AutomorphicForm_exists_norm_one_sub_mul_inv_eq_zpow_neg_of_ne.P2mWInert.G8 P2MW.S_AutomorphicForm_exists_norm_one_sub_mul_inv_eq_zpow_neg_of_ne.P2mWInert"

open P2mWInert.G8 in
theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (a b : (v.adicCompletion K)ˣ) (hab : a ≠ b) :
    ∃ d : ℕ, ‖(a : v.adicCompletion K)‖ = ‖(b : v.adicCompletion K)‖ →
      ‖1 - ((b * a⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K)‖ = (Ideal.absNorm v.asIdeal : ℝ) ^ (-(d : ℤ)) := by
  by_cases h : ‖(a : v.adicCompletion K)‖ = ‖(b : v.adicCompletion K)‖
  · obtain ⟨-, d, hd⟩ := P2mWInert.G8.norm_div_eq_one_and_exists_of_norm_eq K v a b hab h
    exact ⟨d, fun _ => hd⟩
  · exact ⟨0, fun h' => absurd h' h⟩
