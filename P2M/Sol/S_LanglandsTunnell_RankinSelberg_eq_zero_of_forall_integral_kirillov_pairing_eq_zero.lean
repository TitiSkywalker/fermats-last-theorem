module
public import Definitions.Def_LanglandsTunnell_CubicInduction_GodementSection
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import Definitions.Def_AdelicDock_LocalEmbedding
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_RatIdele_Normalizer
public import Theorems.Thm_AutomorphicForm_WhittakerModel_eq_zero_of_forall_apply_diagOne_eq_zero_of_mem_span_of_localLevelOne
public import Theorems.Thm_AutomorphicForm_LocalFunctionSpace_eq_zero_of_forall_apply_diagOne_eq_zero_of_irreducible_of_admissible
public import Theorems.Thm_AutomorphicForm_WhittakerModel_exists_mem_span_forall_diagOne_eq_of_shell_window_of_localLevelOne
public import Theorems.Thm_LanglandsTunnell_TateLocal_isHaarMeasure_comap_val_mulMeasure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section

open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel LanglandsTunnell.TateLocal UnramifiedWhittaker Topology Filter
open scoped NNReal ENNReal Classical Pointwise

namespace TorusShellSumEngine

theorem borelSpace_units {G₀ : Type*} [GroupWithZero G₀] [TopologicalSpace G₀] [ContinuousInv₀ G₀]
    [MeasurableSpace G₀] [BorelSpace G₀] : BorelSpace G₀ˣ := by
  refine ⟨?_⟩
  have hind : (inferInstance : TopologicalSpace G₀ˣ) = TopologicalSpace.induced Units.val inferInstance :=
    (Units.isEmbedding_val₀ (G₀ := G₀)).eq_induced
  show MeasurableSpace.comap Units.val (inferInstance : MeasurableSpace G₀) = borel G₀ˣ
  rw [BorelSpace.measurable_eq (α := G₀), ← borel_comap, ← hind]

section Kv

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem valued_uniformizerUnit_zpow (m : ℤ) :
    Valued.v ((uniformizerUnit K v ^ m : (v.adicCompletion K)ˣ) : (v.adicCompletion K)) = WithZero.exp (-m) := by
  rw [Units.val_zpow_eq_zpow_val, map_zpow₀, valued_uniformizerUnit, ← WithZero.exp_zsmul]
  congr 1
  simp

theorem isClosed_ball (k : ℤ) : IsClosed {x : (v.adicCompletion K) | Valued.v x ≤ WithZero.exp k} := by
  have ht : ((uniformizerUnit K v ^ (-k) : (v.adicCompletion K)ˣ) : (v.adicCompletion K)) ≠ 0 := Units.ne_zero _
  have h := isClosed_setOf_valued_le v _ ht
  rw [valued_uniformizerUnit_zpow, neg_neg] at h
  exact h

theorem isOpen_ball (k : ℤ) : IsOpen {x : (v.adicCompletion K) | Valued.v x ≤ WithZero.exp k} := by
  have ht : ((uniformizerUnit K v ^ (-k) : (v.adicCompletion K)ˣ) : (v.adicCompletion K)) ≠ 0 := Units.ne_zero _
  have h := isOpen_setOf_valued_le v _ ht
  rw [valued_uniformizerUnit_zpow, neg_neg] at h
  exact h

theorem sphere_eq_diff (k : ℤ) :
    {u : (v.adicCompletion K) | Valued.v u = WithZero.exp k}
      = {y : (v.adicCompletion K) | Valued.v y ≤ WithZero.exp k} \
          {y : (v.adicCompletion K) | Valued.v y ≤ WithZero.exp (k - 1)} := by
  ext y
  simp only [Set.mem_setOf_eq, Set.mem_diff]
  constructor
  · intro hy
    refine ⟨hy.le, fun h => ?_⟩
    rw [hy, WithZero.exp_le_exp] at h
    omega
  · rintro ⟨h1, h2⟩
    have hne : Valued.v y ≠ 0 := fun h0 => h2 (by rw [h0]; exact zero_le')
    obtain ⟨m, hm⟩ : ∃ m : ℤ, Valued.v y = WithZero.exp m := ⟨_, (WithZero.exp_log hne).symm⟩
    rw [hm, WithZero.exp_le_exp] at h1 h2
    rw [hm]
    congr 1
    omega

theorem isClosed_sphere (k : ℤ) : IsClosed {u : (v.adicCompletion K) | Valued.v u = WithZero.exp k} := by
  rw [sphere_eq_diff]
  exact (isClosed_ball v _).sdiff (isOpen_ball v _)

theorem coe_integers_eq :
    (v.adicCompletionIntegers K : Set (v.adicCompletion K)) = {x | Valued.v x ≤ WithZero.exp 0} := by
  ext x
  rw [WithZero.exp_zero]
  exact HeightOneSpectrum.mem_adicCompletionIntegers (𝓞 K) K v

theorem isCompact_ball_zero : IsCompact {x : (v.adicCompletion K) | Valued.v x ≤ WithZero.exp 0} := by
  rw [← coe_integers_eq]
  exact isCompact_iff_compactSpace.mpr (show CompactSpace (v.adicCompletionIntegers K) from inferInstance)

theorem isCompact_units_setF : IsCompact {u : (v.adicCompletion K) | Valued.v u = 1} := by
  refine (isCompact_ball_zero v).of_isClosed_subset ?_ ?_
  · have := isClosed_sphere v 0
    rwa [WithZero.exp_zero] at this
  · intro u hu
    have hu' : Valued.v u = 1 := hu
    show Valued.v u ≤ WithZero.exp 0
    rw [hu', WithZero.exp_zero]

def USet : Set (v.adicCompletion K)ˣ := {u : (v.adicCompletion K)ˣ | Valued.v (u : (v.adicCompletion K)) = 1}

theorem image_val_USet : Units.val '' USet v = {u : (v.adicCompletion K) | Valued.v u = 1} := by
  ext x
  simp only [Set.mem_image, Set.mem_setOf_eq]
  constructor
  · rintro ⟨u, hu, rfl⟩; exact hu
  · intro hx
    have hx0 : x ≠ 0 := (Valuation.ne_zero_iff _).mp (by rw [hx]; exact one_ne_zero)
    exact ⟨Units.mk0 x hx0, hx, rfl⟩

theorem isCompact_USet : IsCompact (USet v) := by
  rw [Units.isEmbedding_val₀.isCompact_iff, image_val_USet]
  exact isCompact_units_setF v

variable [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]

scoped instance borelSpace_unitsKv : BorelSpace (v.adicCompletion K)ˣ := borelSpace_units

scoped instance measurableMul_unitsKv : MeasurableMul (v.adicCompletion K)ˣ := by infer_instance

variable (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure]

def mulHaar : Measure (v.adicCompletion K)ˣ := Measure.comap Units.val (mulMeasure μ)

scoped instance isHaarMeasure_mulHaar : (mulHaar v μ).IsHaarMeasure :=
  isHaarMeasure_comap_val_mulMeasure K v μ

end Kv

theorem isAddHaarMeasure_selfDualHaarAt (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    letI := localBorel K v
    (selfDualHaarAt K v).IsAddHaarMeasure := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  set c : ℝ≥0 := (Ideal.absNorm v.asIdeal : ℝ≥0) ^ (-(addCharLevel (NumberField.StandardAddChar.psiLocal K v) : ℝ) / 2)
    with hc
  have hc0 : c ≠ 0 := by
    rw [hc]
    exact (NNReal.rpow_pos
      (by exact_mod_cast Nat.pos_of_ne_zero (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot))).ne'
  have hdef : selfDualHaarAt K v = (c : ℝ≥0∞) • Measure.addHaarMeasure (integersPositiveCompacts K v) := rfl
  rw [hdef]
  exact Measure.IsAddHaarMeasure.smul _ (by exact_mod_cast hc0) ENNReal.coe_ne_top

end TorusShellSumEngine
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

namespace TorusMultOne

open Rat.HeightOneSpectrum

section Span

variable {G : Type*} [Group G]

abbrev cyc (W₀ : G → ℂ) : Submodule ℂ (G → ℂ) :=
  Submodule.span ℂ (Set.range fun h : G => fun g : G => W₀ (g * h))

variable [TopologicalSpace G] [IsTopologicalGroup G]

theorem smooth_of_mem_cyc (W₀ : G → ℂ) (K₀ : Subgroup G) (hK₀ : IsOpen (K₀ : Set G))
    (hfix : ∀ k ∈ K₀, ∀ g : G, W₀ (g * k) = W₀ g) :
    ∀ W ∈ cyc W₀, ∃ U : Subgroup G, IsOpen (U : Set G) ∧ ∀ k ∈ U, ∀ g : G, W (g * k) = W g := by
  intro W hW
  induction hW using Submodule.span_induction with
  | mem W' hW' =>
    obtain ⟨h, rfl⟩ := hW'
    refine ⟨K₀.comap (MulAut.conj h⁻¹).toMonoidHom, ?_, ?_⟩
    · rw [Subgroup.coe_comap]
      refine hK₀.preimage ?_
      show Continuous fun k : G => (MulAut.conj h⁻¹) k
      simp only [MulAut.conj_apply]
      fun_prop
    · intro k hk g
      rw [Subgroup.mem_comap] at hk
      have hk' : h⁻¹ * k * h ∈ K₀ := by
        simpa only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv] using hk
      show W₀ (g * k * h) = W₀ (g * h)
      calc W₀ (g * k * h) = W₀ (g * h * (h⁻¹ * k * h)) := by group
        _ = W₀ (g * h) := hfix _ hk' _
  | zero => exact ⟨⊤, isOpen_univ, fun _ _ _ => rfl⟩
  | add W₁ W₂ _ _ ih₁ ih₂ =>
    obtain ⟨U₁, hU₁, h₁⟩ := ih₁
    obtain ⟨U₂, hU₂, h₂⟩ := ih₂
    refine ⟨U₁ ⊓ U₂, hU₁.inter hU₂, fun k hk g => ?_⟩
    simp only [Pi.add_apply]
    rw [h₁ k hk.1 g, h₂ k hk.2 g]
  | smul a W' _ ih =>
    obtain ⟨U, hU, h⟩ := ih
    refine ⟨U, hU, fun k hk g => ?_⟩
    simp only [Pi.smul_apply]
    rw [h k hk g]

end Span
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

section GL2

variable {F : Type*} [Field F]

theorem unipotent_val (x : F) :
    ((unipotent x : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = !![1, x; 0, 1] := rfl

theorem unipotent_add (x y : F) : unipotent (x + y) = unipotent x * unipotent y := by
  apply Units.ext
  simp only [Units.val_mul, unipotent_val]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply] ; ring

theorem unipotent_zero : (unipotent (0 : F)) = 1 := by
  apply Units.ext
  simp only [unipotent_val, Units.val_one]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

theorem unipotent_inv (x : F) : (unipotent x)⁻¹ = unipotent (-x) := by
  symm
  apply eq_inv_of_mul_eq_one_left
  rw [← unipotent_add, neg_add_cancel, unipotent_zero]

variable [TopologicalSpace F] [IsTopologicalRing F]

theorem continuous_unipotent : Continuous (unipotent : F → GL (Fin 2) F) := by
  have hval : Continuous fun x : F => ((unipotent x : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) := by
    refine continuous_matrix fun i j => ?_
    simp only [unipotent_val]
    fin_cases i <;> fin_cases j <;> simp <;> fun_prop
  refine Units.continuous_iff.2 ⟨hval, ?_⟩
  have h : (fun x : F => ((unipotent x)⁻¹ : GL (Fin 2) F).val) =
      fun x : F => ((unipotent (-x) : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) := by
    funext x; rw [unipotent_inv]
  show Continuous fun x : F => ((unipotent x)⁻¹ : GL (Fin 2) F).val
  rw [h]
  exact hval.comp continuous_neg

variable [ContinuousInv₀ F]

theorem continuous_diagOne : Continuous (diagOne : Fˣ → GL (Fin 2) F) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · change Continuous (fun t : Fˣ => Matrix.diagonal ![(t : F), 1])
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp <;>
      first | exact continuous_const | exact Units.continuous_val
  · change Continuous (fun t : Fˣ => Matrix.diagonal ![((t⁻¹ : Fˣ) : F), 1])
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp <;>
      first
        | exact continuous_const
        | exact (Units.continuous_val.inv₀ fun a => a.ne_zero)

end GL2
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

section Local

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => p.adicCompletion ℚ

def varpi : F := algebraMap ℚ F ((natGenerator p : ℕ) : ℚ)

theorem valued_varpi : Valued.v (varpi p) = WithZero.exp (-1 : ℤ) := by
  rw [varpi, RatIdele.valued_algebraMap_rat, RatIdele.valuation_natGenerator]

theorem varpi_ne_zero : varpi p ≠ 0 := by
  intro h
  have := valued_varpi p
  rw [h, Valuation.map_zero] at this
  exact WithZero.zero_ne_coe this

theorem valued_varpi_zpow (m : ℤ) : Valued.v (varpi p ^ m) = WithZero.exp (-m) := by
  rw [map_zpow₀, valued_varpi, ← WithZero.exp_zsmul]
  congr 1
  simp

theorem exists_ball_subset_of_mem_nhds {x₀ : F} {s : Set F} (hs : s ∈ 𝓝 x₀) :
    ∃ n : ℕ, ∀ y : F, Valued.v (y - x₀) ≤ WithZero.exp (-(n : ℤ)) → y ∈ s := by
  obtain ⟨γ, hγ⟩ := Valued.mem_nhds.mp hs
  have key : ∀ y : F,
      Valued.v.restrict (y - x₀) < γ.1 ↔ Valued.v (y - x₀) < MonoidWithZeroHom.ValueGroup₀.embedding γ.1 :=
    fun y => Valuation.restrict_lt_iff_lt_embedding _
  have hne : MonoidWithZeroHom.ValueGroup₀.embedding γ.1 ≠ (0 : WithZero (Multiplicative ℤ)) :=
    (map_ne_zero MonoidWithZeroHom.ValueGroup₀.embedding).mpr γ.ne_zero
  obtain ⟨m, hm⟩ : ∃ m : ℤ, MonoidWithZeroHom.ValueGroup₀.embedding γ.1 =
      (WithZero.exp m : WithZero (Multiplicative ℤ)) :=
    ⟨_, (WithZero.exp_log hne).symm⟩
  refine ⟨(-m).toNat + 1, fun y hy => hγ ?_⟩
  show Valued.v.restrict (y - x₀) < γ.1
  rw [key, hm]
  refine lt_of_le_of_lt hy ?_
  rw [WithZero.exp_lt_exp]
  have : -m ≤ ((-m).toNat : ℤ) := Int.self_le_toNat (-m)
  push_cast
  omega

theorem exists_ball_subset_of_mem_nhds_units {s : Set Fˣ} (hs : s ∈ 𝓝 (1 : Fˣ)) :
    ∃ n : ℕ, ∀ u : Fˣ, Valued.v ((u : F) - 1) ≤ WithZero.exp (-(n : ℤ)) → u ∈ s := by
  rw [Units.isEmbedding_val₀.isInducing.nhds_eq_comap, Filter.mem_comap] at hs
  obtain ⟨t, ht, hts⟩ := hs
  rw [Units.val_one] at ht
  obtain ⟨n, hn⟩ := exists_ball_subset_of_mem_nhds p ht
  exact ⟨n, fun u hu => hts (hn u hu)⟩

theorem valued_eq_one_of_valued_sub_one_lt {x : F} (hx : Valued.v (x - 1) < 1) : Valued.v x = 1 := by
  have := Valuation.map_one_add_of_lt Valued.v hx
  rwa [show (1 : F) + (x - 1) = x by ring] at this

theorem exp_neg_natCast_lt_one {n : ℕ} (hn : 1 ≤ n) : (WithZero.exp (-(n : ℤ)) : WithZero (Multiplicative ℤ)) < 1 := by
  rw [← WithZero.exp_zero, WithZero.exp_lt_exp]; omega

def congr1 (n : ℕ) (hn : 1 ≤ n) : Subgroup Fˣ where
  carrier := {u | Valued.v ((u : F) - 1) ≤ WithZero.exp (-(n : ℤ))}
  one_mem' := by simp
  mul_mem' := by
    intro a b ha hb
    simp only [Set.mem_setOf_eq, Units.val_mul] at ha hb ⊢
    have ha1 : Valued.v (a : F) = 1 :=
      valued_eq_one_of_valued_sub_one_lt p (lt_of_le_of_lt ha (exp_neg_natCast_lt_one hn))
    have : (a : F) * b - 1 = (a : F) * (b - 1) + (a - 1) := by ring
    rw [this]
    refine (Valuation.map_add Valued.v _ _).trans (max_le ?_ ha)
    rw [Valuation.map_mul, ha1, one_mul]; exact hb
  inv_mem' := by
    intro a ha
    simp only [Set.mem_setOf_eq] at ha ⊢
    have ha1 : Valued.v (a : F) = 1 :=
      valued_eq_one_of_valued_sub_one_lt p (lt_of_le_of_lt ha (exp_neg_natCast_lt_one hn))
    have : ((a⁻¹ : Fˣ) : F) - 1 = ((a⁻¹ : Fˣ) : F) * (1 - a) := by
      rw [mul_sub, mul_one, Units.inv_mul]
    rw [this, Valuation.map_mul, Valuation.map_sub_swap]
    have hinv : Valued.v ((a⁻¹ : Fˣ) : F) = 1 := by
      rw [Units.val_inv_eq_inv_val, map_inv₀, ha1, inv_one]
    rw [hinv, one_mul]; exact ha

theorem valued_eq_one_of_mem_congr1 {n : ℕ} {hn : 1 ≤ n} {u : Fˣ} (hu : u ∈ congr1 p n hn) :
    Valued.v (u : F) = 1 :=
  valued_eq_one_of_valued_sub_one_lt p (lt_of_le_of_lt hu (exp_neg_natCast_lt_one hn))

theorem isOpen_ball (m : ℤ) : IsOpen {x : F | Valued.v x ≤ WithZero.exp m} := by
  have h := isOpen_setOf_valued_le p (varpi p ^ (-m)) (zpow_ne_zero _ (varpi_ne_zero p))
  rw [valued_varpi_zpow, neg_neg] at h
  exact h

theorem isOpen_congr1 (n : ℕ) (hn : 1 ≤ n) : IsOpen (congr1 p n hn : Set Fˣ) := by
  have hc : Continuous fun u : Fˣ => (u : F) - 1 := Units.continuous_val.sub continuous_const
  exact (isOpen_ball p (-(n : ℤ))).preimage hc

end Local
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

section Decompose

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => p.adicCompletion ℚ

end Decompose
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

section KirillovF

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => p.adicCompletion ℚ
local notation "G₂" => GL (Fin 2) (p.adicCompletion ℚ)
local notation "ψ" => NumberField.StandardAddChar.psiLocal ℚ p

variable (w₀ : GL (Fin 2) (p.adicCompletion ℚ) → ℂ)
  (hlaw : ∀ (x : p.adicCompletion ℚ) (g : GL (Fin 2) (p.adicCompletion ℚ)),
    w₀ (unipotent x * g) = NumberField.StandardAddChar.psiLocal ℚ p x * w₀ g)

theorem exists_stabilizers (N : Ideal (𝓞 ℚ)) (hN : N ≠ ⊥)
    (hK : ∀ k ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ p N, ∀ g : G₂, w₀ (g * k) = w₀ g)
    {w : G₂ → ℂ} (hw : w ∈ cyc w₀) :
    (∃ k : ℕ, ∀ x : F, Valued.v x ≤ WithZero.exp (-(k : ℤ)) → ∀ g : G₂, w (g * unipotent x) = w g) ∧
    (∃ m₁ : ℕ, 1 ≤ m₁ ∧ ∀ u : Fˣ, Valued.v ((u : F) - 1) ≤ WithZero.exp (-(m₁ : ℤ)) →
      ∀ g : G₂, w (g * diagOne u) = w g) := by
  obtain ⟨-, hKopen⟩ := AdelicDock.isCompact_and_isOpen_localLevelOne ℚ p N hN
  obtain ⟨U, hUopen, hU⟩ := smooth_of_mem_cyc w₀ (AdelicDock.localLevelOne (𝓞 ℚ) ℚ p N) hKopen hK w hw
  constructor
  · have hmem : (unipotent : F → _) ⁻¹' (U : Set G₂) ∈ 𝓝 (0 : F) := by
      refine (hUopen.preimage continuous_unipotent).mem_nhds ?_
      show unipotent (0 : F) ∈ U
      rw [unipotent_zero]; exact U.one_mem
    obtain ⟨k, hk⟩ := exists_ball_subset_of_mem_nhds p hmem
    exact ⟨k, fun x hx g => hU _ (hk x (by simpa using hx)) g⟩
  · have hmem : (diagOne : Fˣ → _) ⁻¹' (U : Set G₂) ∈ 𝓝 (1 : Fˣ) := by
      refine (hUopen.preimage continuous_diagOne).mem_nhds ?_
      show diagOne (1 : Fˣ) ∈ U
      rw [map_one]; exact U.one_mem
    obtain ⟨m₁, hm₁⟩ := exists_ball_subset_of_mem_nhds_units p hmem
    refine ⟨max m₁ 1, le_max_right _ _, fun u hu g => hU _ (hm₁ u ?_) g⟩
    exact hu.trans (by rw [WithZero.exp_le_exp]; omega)

def bumpFn (M : ℕ) (hM : 1 ≤ M) (y : Fˣ) : ℂ := if y ∈ (congr1 p M hM : Set Fˣ) then 1 else 0

theorem bumpFn_mul (M : ℕ) (hM : 1 ≤ M) (y u : Fˣ) (hu1 : Valued.v (u : F) = 1)
    (hu : Valued.v ((u : F) - 1) ≤ WithZero.exp (-(M : ℤ))) : bumpFn p M hM (y * u) = bumpFn p M hM y := by
  have huH : u ∈ congr1 p M hM := hu
  simp only [bumpFn, SetLike.mem_coe]
  rw [Subgroup.mul_mem_cancel_right _ huH]

end KirillovF
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

end TorusMultOne
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_eq_zero_of_forall_integral_kirillov_pairing_eq_zero.TorusShellSumEngine"

open IsDedekindDomain NumberField MeasureTheory AutomorphicForm LanglandsTunnell.TateLocal LanglandsTunnell.CubicInduction UnramifiedWhittaker
open NumberField.AdelicLevel (diagOne)
open scoped Classical
open Topology Filter
open scoped NNReal ENNReal

theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ))
    (θ₀ : (p.adicCompletion ℚ)ˣ →* ℂˣ)
    (N : Ideal (𝓞 ℚ)) (hN : N ≠ ⊥)
    (w₂base : GL (Fin 2) (p.adicCompletion ℚ) → ℂ)
    (hw₂law : ∀ (x : p.adicCompletion ℚ) (g : GL (Fin 2) (p.adicCompletion ℚ)),
      w₂base (unipotent x * g) = NumberField.StandardAddChar.psiLocal ℚ p x * w₂base g)
    (hw₂K : ∀ k ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ p N, ∀ g : GL (Fin 2) (p.adicCompletion ℚ), w₂base (g * k) = w₂base g)
    (hw₂ne : w₂base ≠ 0)
    (hw₂irr : ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
      w ≠ 0 → w₂base ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w (g * h)))
    (hw₂adm : ∀ U : Subgroup (GL (Fin 2) (p.adicCompletion ℚ)), IsOpen (U : Set (GL (Fin 2) (p.adicCompletion ℚ))) →
      ∃ B : Finset (GL (Fin 2) (p.adicCompletion ℚ) → ℂ),
        ∀ w ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
          (∀ k ∈ U, ∀ g : GL (Fin 2) (p.adicCompletion ℚ), w (g * k) = w g) →
            w ∈ Submodule.span ℂ (B : Set (GL (Fin 2) (p.adicCompletion ℚ) → ℂ)))
    (hcentral : ∀ (z : (p.adicCompletion ℚ)ˣ) (g : GL (Fin 2) (p.adicCompletion ℚ)),
      w₂base (Matrix.GeneralLinearGroup.scalar (Fin 2) z * g) = ((θ₀ z : ℂˣ) : ℂ) * w₂base g) :
    letI : MeasurableSpace (p.adicCompletion ℚ) := localBorel ℚ p
    ∀ u' ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
      (∀ u ∈ Submodule.span ℂ (Set.range fun h : GL (Fin 2) (p.adicCompletion ℚ) => fun g : GL (Fin 2) (p.adicCompletion ℚ) => w₂base (g * h)),
        (∫ t : (p.adicCompletion ℚ)ˣ, u (diagOne t) * u' (diagOne (-t)) * (((θ₀ t : ℂˣ) : ℂ))⁻¹
          ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) = 0) →
      u' = 0 := by
  classical
  intro u' hu' hpair
  letI ims : MeasurableSpace (p.adicCompletion ℚ) := localBorel ℚ p
  haveI : BorelSpace (p.adicCompletion ℚ) := borelSpace_localBorel ℚ p
  haveI : (selfDualHaarAt ℚ p).IsAddHaarMeasure := TorusShellSumEngine.isAddHaarMeasure_selfDualHaarAt ℚ p
  have hνeq : (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)) : Measure (p.adicCompletion ℚ)ˣ) =
      TorusShellSumEngine.mulHaar p (selfDualHaarAt ℚ p) := rfl
  haveI hνH : (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)) : Measure (p.adicCompletion ℚ)ˣ).IsHaarMeasure := by
    rw [hνeq]; infer_instance

  have hu'V : u' ∈ TorusMultOne.cyc w₂base := hu'
  obtain ⟨-, ⟨m₁, hm₁, hstab⟩⟩ := TorusMultOne.exists_stabilizers p w₂base N hN hw₂K hu'V

  obtain ⟨m', hm'⟩ : ∃ m' : ℕ, ∀ u : (p.adicCompletion ℚ)ˣ,
      Valued.v ((u : p.adicCompletion ℚ) - 1) ≤ WithZero.exp (-(m' : ℤ)) → θ₀ u = 1 := by
    obtain ⟨-, hKopen⟩ := AdelicDock.isCompact_and_isOpen_localLevelOne ℚ p N hN
    have hsc : Continuous fun u : (p.adicCompletion ℚ)ˣ =>
        (Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) (p.adicCompletion ℚ)) := by
      refine Units.continuous_iff.2 ⟨?_, ?_⟩
      · show Continuous (fun u : (p.adicCompletion ℚ)ˣ =>
          ((Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) (p.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)))
        have h : (fun u : (p.adicCompletion ℚ)ˣ =>
            ((Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) (p.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ))) =
            fun u : (p.adicCompletion ℚ)ˣ => Matrix.diagonal (fun _ : Fin 2 => ((u : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ)) := by
          funext u; rfl
        rw [h]
        exact (continuous_pi fun _ => Units.continuous_val).matrix_diagonal
      · show Continuous (fun u : (p.adicCompletion ℚ)ˣ =>
          (((Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) (p.adicCompletion ℚ))⁻¹ : GL (Fin 2) (p.adicCompletion ℚ)) :
            Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)))
        have h : (fun u : (p.adicCompletion ℚ)ˣ =>
            (((Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) (p.adicCompletion ℚ))⁻¹ : GL (Fin 2) (p.adicCompletion ℚ)) :
              Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ))) =
            fun u : (p.adicCompletion ℚ)ˣ => Matrix.diagonal (fun _ : Fin 2 => ((u⁻¹ : (p.adicCompletion ℚ)ˣ) : p.adicCompletion ℚ)) := by
          funext u; rw [← map_inv]; rfl
        rw [h]
        exact (continuous_pi fun _ => Units.continuous_coe_inv).matrix_diagonal
    have hmem : (fun u : (p.adicCompletion ℚ)ˣ => (Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) (p.adicCompletion ℚ))) ⁻¹'
        (AdelicDock.localLevelOne (𝓞 ℚ) ℚ p N : Set (GL (Fin 2) (p.adicCompletion ℚ))) ∈ 𝓝 (1 : (p.adicCompletion ℚ)ˣ) := by
      refine (hKopen.preimage hsc).mem_nhds ?_
      show Matrix.GeneralLinearGroup.scalar (Fin 2) (1 : (p.adicCompletion ℚ)ˣ) ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ p N
      rw [map_one]; exact Subgroup.one_mem _
    obtain ⟨m', hm'⟩ := TorusMultOne.exists_ball_subset_of_mem_nhds_units p hmem
    obtain ⟨g₀, hg₀⟩ : ∃ g₀, w₂base g₀ ≠ 0 := by
      by_contra hcon
      push Not at hcon
      exact hw₂ne (funext hcon)
    refine ⟨m', fun u hu => ?_⟩
    have hk := hw₂K _ (hm' u hu) g₀
    have hcomm : (Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) (p.adicCompletion ℚ)) * g₀ =
        g₀ * Matrix.GeneralLinearGroup.scalar (Fin 2) u := by
      apply Units.ext
      simp only [Units.val_mul]
      exact (Matrix.scalar_commute (u : p.adicCompletion ℚ) (fun r' => mul_comm _ r') (g₀ : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ))).eq
    rw [← hcomm, hcentral u g₀] at hk
    exact Units.ext ((mul_eq_right₀ hg₀).mp hk)

  refine AutomorphicForm.WhittakerModel.eq_zero_of_forall_apply_diagOne_eq_zero_of_mem_span_of_localLevelOne
    p N hN w₂base hw₂law hw₂K hw₂ne hw₂irr hw₂adm u' hu' (fun y => ?_)

  set M : ℕ := max m₁ m' with hM
  have hM1 : 1 ≤ M := hm₁.trans (le_max_left _ _)
  set t₀ : (p.adicCompletion ℚ)ˣ := -y with ht₀
  have hy : y = -t₀ := by rw [ht₀, neg_neg]

  have ht0 : Valued.v (t₀ : p.adicCompletion ℚ) ≠ 0 := (Valuation.ne_zero_iff _).mpr t₀.ne_zero
  obtain ⟨n, hn⟩ : ∃ n : ℤ, Valued.v (t₀ : p.adicCompletion ℚ) = WithZero.exp (-n) :=
    ⟨-(WithZero.log (Valued.v (t₀ : p.adicCompletion ℚ))), by rw [neg_neg]; exact (WithZero.exp_log ht0).symm⟩
  let f : (p.adicCompletion ℚ)ˣ → ℂ := fun t => TorusMultOne.bumpFn p M hM1 (t * t₀⁻¹)
  have hf₀ : ∀ t : (p.adicCompletion ℚ)ˣ,
      WithZero.exp (-n) < Valued.v (t : p.adicCompletion ℚ) ∨ Valued.v (t : p.adicCompletion ℚ) < WithZero.exp (-n) → f t = 0 := by
    intro t ht
    have hne : Valued.v (t : p.adicCompletion ℚ) ≠ Valued.v (t₀ : p.adicCompletion ℚ) := by
      rw [hn]; rcases ht with h | h
      · exact ne_of_gt h
      · exact ne_of_lt h
    show TorusMultOne.bumpFn p M hM1 (t * t₀⁻¹) = 0
    simp only [TorusMultOne.bumpFn]
    rw [if_neg]
    intro hmem
    have h1 := TorusMultOne.valued_eq_one_of_mem_congr1 p hmem
    rw [Units.val_mul, Units.val_inv_eq_inv_val, map_mul, map_inv₀, mul_inv_eq_one₀ ht0] at h1
    exact hne h1
  have hf₁ : ∀ t u : (p.adicCompletion ℚ)ˣ, Valued.v (u : p.adicCompletion ℚ) = 1 →
      Valued.v ((u : p.adicCompletion ℚ) - 1) ≤ WithZero.exp (-(M : ℤ)) → f (t * u) = f t := by
    intro t u hu1 hu
    show TorusMultOne.bumpFn p M hM1 (t * u * t₀⁻¹) = TorusMultOne.bumpFn p M hM1 (t * t₀⁻¹)
    rw [mul_right_comm]
    exact TorusMultOne.bumpFn_mul p M hM1 _ u hu1 hu
  obtain ⟨b, hbV, hbK⟩ :=
    AutomorphicForm.WhittakerModel.exists_mem_span_forall_diagOne_eq_of_shell_window_of_localLevelOne
      p N hN w₂base hw₂law hw₂K hw₂ne hw₂irr f n n M hf₀ hf₁

  set S : Set (p.adicCompletion ℚ)ˣ := {t | t * t₀⁻¹ ∈ (TorusMultOne.congr1 p M hM1 : Set (p.adicCompletion ℚ)ˣ)} with hS
  set c : ℂ := u' (diagOne (-t₀)) * (((θ₀ t₀ : ℂˣ) : ℂ))⁻¹ with hc
  have hconst : ∀ t : (p.adicCompletion ℚ)ˣ, b (diagOne t) * u' (diagOne (-t)) * (((θ₀ t : ℂˣ) : ℂ))⁻¹ =
      S.indicator (fun _ => c) t := by
    intro t
    rw [hbK t]
    by_cases ht : t ∈ S
    · rw [Set.indicator_of_mem ht]
      have ht' : t * t₀⁻¹ ∈ (TorusMultOne.congr1 p M hM1 : Set (p.adicCompletion ℚ)ˣ) := ht
      have hval : Valued.v ((((t * t₀⁻¹ : (p.adicCompletion ℚ)ˣ)) : p.adicCompletion ℚ) - 1) ≤ WithZero.exp (-(M : ℤ)) := ht'

      have hMm₁ : Valued.v ((((t * t₀⁻¹ : (p.adicCompletion ℚ)ˣ)) : p.adicCompletion ℚ) - 1) ≤ WithZero.exp (-(m₁ : ℤ)) :=
        hval.trans (by rw [WithZero.exp_le_exp]; have := le_max_left m₁ m'; omega)
      have hMm' : Valued.v ((((t * t₀⁻¹ : (p.adicCompletion ℚ)ˣ)) : p.adicCompletion ℚ) - 1) ≤ WithZero.exp (-(m' : ℤ)) :=
        hval.trans (by rw [WithZero.exp_le_exp]; have := le_max_right m₁ m'; omega)
      have htt : -t₀ * (t * t₀⁻¹) = -t := by
        rw [neg_mul, mul_comm t, ← mul_assoc, mul_inv_cancel, one_mul]
      have htt' : t * t₀⁻¹ * t₀ = t := inv_mul_cancel_right t t₀
      have h1 : u' (diagOne (-t)) = u' (diagOne (-t₀)) := by
        rw [← htt, map_mul, hstab _ hMm₁]
      have h2 : θ₀ t = θ₀ t₀ := by
        rw [← htt', map_mul, hm' _ hMm', one_mul]
      have h3 : TorusMultOne.bumpFn p M hM1 (t * t₀⁻¹) = 1 := by
        simp only [TorusMultOne.bumpFn]; rw [if_pos ht']
      show TorusMultOne.bumpFn p M hM1 (t * t₀⁻¹) * u' (diagOne (-t)) * (((θ₀ t : ℂˣ) : ℂ))⁻¹ = c
      rw [h3, h1, h2, one_mul]
    · rw [Set.indicator_of_notMem ht]
      have : TorusMultOne.bumpFn p M hM1 (t * t₀⁻¹) = 0 := by
        simp only [TorusMultOne.bumpFn]; rw [if_neg]; exact ht
      show TorusMultOne.bumpFn p M hM1 (t * t₀⁻¹) * _ * _ = 0
      rw [this, zero_mul, zero_mul]

  have hSopen : IsOpen S := by
    rw [hS]
    exact (TorusMultOne.isOpen_congr1 p M hM1).preimage (continuous_mul_right t₀⁻¹)
  have hSmeas : MeasurableSet S := hSopen.measurableSet
  have hSpos : 0 < (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) S :=
    hSopen.measure_pos _ ⟨t₀, by
      show t₀ * t₀⁻¹ ∈ (TorusMultOne.congr1 p M hM1 : Set (p.adicCompletion ℚ)ˣ)
      rw [mul_inv_cancel]; exact (TorusMultOne.congr1 p M hM1).one_mem⟩
  have hSsub : S ⊆ (fun u : (p.adicCompletion ℚ)ˣ => t₀ * u) '' TorusShellSumEngine.USet p := by
    intro t ht
    refine ⟨t₀⁻¹ * t, ?_, by show t₀ * (t₀⁻¹ * t) = t; rw [← mul_assoc, mul_inv_cancel, one_mul]⟩
    have ht' : t * t₀⁻¹ ∈ (TorusMultOne.congr1 p M hM1 : Set (p.adicCompletion ℚ)ˣ) := ht
    have := TorusMultOne.valued_eq_one_of_mem_congr1 p ht'
    show Valued.v (((t₀⁻¹ * t : (p.adicCompletion ℚ)ˣ)) : p.adicCompletion ℚ) = 1
    rwa [mul_comm] at this
  have hSfin : (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) S < ⊤ :=
    (measure_mono hSsub).trans_lt (((TorusShellSumEngine.isCompact_USet p).image (continuous_mul_left t₀)).measure_lt_top)
  have hreal : (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))).real S ≠ 0 :=
    (ENNReal.toReal_pos hSpos.ne' hSfin.ne).ne'

  have hP := hpair b hbV
  rw [show (fun t : (p.adicCompletion ℚ)ˣ => b (diagOne t) * u' (diagOne (-t)) * (((θ₀ t : ℂˣ) : ℂ))⁻¹) =
      S.indicator (fun _ => c) from funext hconst, integral_indicator_const c hSmeas] at hP
  have hc0 : c = 0 := (smul_eq_zero.mp hP).resolve_left hreal
  have hθ : (((θ₀ t₀ : ℂˣ) : ℂ))⁻¹ ≠ 0 := inv_ne_zero (Units.ne_zero _)
  have := (mul_eq_zero.mp hc0).resolve_right hθ
  rwa [hy]
