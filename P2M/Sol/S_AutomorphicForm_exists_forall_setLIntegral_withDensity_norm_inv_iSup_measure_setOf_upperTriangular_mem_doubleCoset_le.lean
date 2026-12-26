module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import Definitions.Def_AdelicDock_LocalEmbedding
public import Theorems.Thm_AutomorphicForm_mem_localIntegralSet_mul_singleton_diagonal_mul_localIntegralSet_iff_norm
public import Theorems.Thm_AutomorphicForm_exists_doubleCoset_semiLocalIntegralSet_eq_iUnion_smul_and_semiLocalHaar_eq_card
public import Theorems.Thm_AutomorphicForm_mem_semiLocalIntegralSet_iff_and_semiLocalHaar_doubleCoset_localEmbed_eq_localHaar_and_map_baseChangeAlgEquiv_eq_smul_pi
public import Theorems.Thm_IsDedekindDomain_HeightOneSpectrum_natCard_adicCompletionIntegers_quot_span_eq_absNorm
public import Theorems.Thm_AutomorphicForm_unipotentGL2_conj_diagonal_mem_doubleCoset_iff_and_norm_sub_mul_measureReal_le
public import Theorems.Thm_AutomorphicForm_norm_algebraNorm_eq_prod_norm_baseChangeAlgEquiv_apply
public import Theorems.Thm_AutomorphicForm_exists_uniformizers_forall_exists_cartanType_mem_doubleCoset_and_prod_pow_le_semiLocalHaar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_AutomorphicForm_exists_forall_setLIntegral_withDensity_norm_inv_iSup_measure_setOf_upperTriangular_mem_doubleCoset_le

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain
open scoped TensorProduct TensorProduct.RightActions ENNReal Pointwise
open LanglandsTunnell.CubicInduction (diagUnits2)

set_option autoImplicit false
open MeasureTheory NumberField IsDedekindDomain
open scoped TensorProduct TensorProduct.RightActions Pointwise ENNReal

noncomputable section

namespace Ws35H

section Local
variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

end Local

end Ws35H

namespace Ws35H

section Local2
variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

def diagGL {F : Type*} [Field F] (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) : GL (Fin 2) F where
  val := Matrix.diagonal ![a, b]
  inv := Matrix.diagonal ![a⁻¹, b⁻¹]
  val_inv := by
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]; congr 1
    ext i; fin_cases i <;> simp [ha, hb]
  inv_val := by
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]; congr 1
    ext i; fin_cases i <;> simp [ha, hb]

theorem diagGL_coe {F : Type*} [Field F] (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) :
    ((diagGL a b ha hb : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = Matrix.diagonal ![a, b] := rfl

end Local2

end Ws35H

namespace Ws35H

section Local3
variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

end Local3

end Ws35H

namespace Ws35H

section Local4
variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

end Local4

section SemiLocal
variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K))

open scoped TensorProduct

end SemiLocal

end Ws35H

namespace Ws35H
namespace HT

section Residue
variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem exists_uniformizer :
    ∃ π : v.adicCompletion K, Valued.v π = Multiplicative.ofAdd (-1 : ℤ) ∧ π ≠ 0 ∧
      ‖π‖ = ((Ideal.absNorm v.asIdeal : NNReal) : ℝ)⁻¹ ∧ ‖π‖ < 1 ∧ ‖π‖ ≤ 1 ∧
      ∀ x : v.adicCompletion K, x ≠ 0 → ∃ k : ℤ, ‖x‖ = ‖π‖ ^ k := by
  obtain ⟨π₀, hπ₀⟩ := v.valuation_exists_uniformizer K
  set π : v.adicCompletion K := ((WithVal.equiv (v.valuation K)).symm π₀ : v.adicCompletion K) with hπdef
  have hvπ : Valued.v π = WithZero.exp (-1 : ℤ) := by
    rw [hπdef, HeightOneSpectrum.valuedAdicCompletion_eq_valuation']; exact hπ₀
  have hπ0 : π ≠ 0 := by
    intro h; rw [h, map_zero] at hvπ; exact WithZero.exp_ne_zero hvπ.symm
  set b : NNReal := (Ideal.absNorm v.asIdeal : NNReal) with hb
  have hb1 : 1 < b := NumberField.HeightOneSpectrum.one_lt_absNorm_nnreal v
  have hb1' : (1 : ℝ) < b := by exact_mod_cast hb1
  have hnorm : ∀ (x : v.adicCompletion K) (hx : x ≠ 0), ‖x‖ = (b : ℝ) ^
      Multiplicative.toAdd (WithZero.unzero ((Valuation.ne_zero_iff Valued.v).mpr hx)) := by
    intro x hx
    rw [NumberField.FinitePlace.norm_def v x,
      WithZeroMulInt.toNNReal_neg_apply _ ((Valuation.ne_zero_iff Valued.v).mpr hx)]
    push_cast; rfl
  have hnπ : ‖π‖ = (b : ℝ) ^ (-1 : ℤ) := by
    rw [hnorm π hπ0]
    congr 1
    have h0 : (Valued.v π) ≠ 0 := (Valuation.ne_zero_iff Valued.v).mpr hπ0
    have : (WithZero.unzero h0 : Multiplicative ℤ) = Multiplicative.ofAdd (-1 : ℤ) := by
      rw [← WithZero.coe_inj, WithZero.coe_unzero h0, hvπ]; rfl
    rw [this]; rfl
  have hlt : ‖π‖ < 1 := by rw [hnπ, zpow_neg, zpow_one]; exact inv_lt_one_of_one_lt₀ hb1'
  refine ⟨π, hvπ, hπ0, by rw [hnπ, zpow_neg, zpow_one], hlt, hlt.le, fun x hx => ?_⟩
  refine ⟨-(Multiplicative.toAdd (WithZero.unzero ((Valuation.ne_zero_iff Valued.v).mpr hx))), ?_⟩
  rw [hnorm x hx, hnπ, ← zpow_mul]
  congr 1; ring

end Residue

end Ws35H.HT

namespace Ws35H
namespace HT

section MultiPlace
variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) [Fintype (v.Extension (𝓞 L))]

local notation "E" => L ⊗[K] HeightOneSpectrum.adicCompletion K v

abbrev cw (w : v.Extension (𝓞 L)) : GL (Fin 2) E →* GL (Fin 2) (w.1.adicCompletion L) :=
  Matrix.GeneralLinearGroup.map
    ((Pi.evalRingHom (fun w' : v.Extension (𝓞 L) => w'.1.adicCompletion L) w).comp
      (HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v :
        E →+* Π w' : v.Extension (𝓞 L), w'.1.adicCompletion L))

omit [Fintype (v.Extension (𝓞 L))] in
theorem cw_apply (w : v.Extension (𝓞 L)) (g : GL (Fin 2) E) (i j : Fin 2) :
    ((cw K L v w g : GL (Fin 2) (w.1.adicCompletion L)) : Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)) i j =
      HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v
        ((g : Matrix (Fin 2) (Fin 2) E) i j) w := rfl

end MultiPlace

end Ws35H.HT

namespace Ws35H
namespace HT

section Volume
variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) [Fintype (v.Extension (𝓞 L))]

local notation "E" => L ⊗[K] HeightOneSpectrum.adicCompletion K v

end Volume

end Ws35H.HT

namespace Ws35H
namespace HT

section SliceBounds
variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) [Fintype (v.Extension (𝓞 L))]

local notation "E" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "bc" => HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v

theorem slice_bounds (π : ∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) (hπ0 : ∀ w, π w ≠ 0)
    (hπ1 : ∀ w, ‖π w‖ ≤ 1) (k : v.Extension (𝓞 L) → ℤ) (m : v.Extension (𝓞 L) → ℕ)
    (d : ∀ w : v.Extension (𝓞 L), GL (Fin 2) (w.1.adicCompletion L))
    (hd : ∀ w, ((d w : GL (Fin 2) (w.1.adicCompletion L)) : Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)) =
      Matrix.diagonal ![π w ^ (k w + m w), π w ^ (k w)])
    (a : GL (Fin 2) E)
    (hcell : ∀ g ∈ AutomorphicForm.semiLocalIntegralSet K L v * {a} * AutomorphicForm.semiLocalIntegralSet K L v,
      ∀ w : v.Extension (𝓞 L), cw K L v w g ∈
        AutomorphicForm.localIntegralSet L w.1 * {d w} * AutomorphicForm.localIntegralSet L w.1)
    (α β ξ : E) (g : GL (Fin 2) E)
    (hg : g ∈ AutomorphicForm.semiLocalIntegralSet K L v * {a} * AutomorphicForm.semiLocalIntegralSet K L v)
    (hgv : (g : Matrix (Fin 2) (Fin 2) E) = !![α, ξ; 0, β]) (w : v.Extension (𝓞 L)) :
    ‖bc ξ w‖ ≤ ‖π w‖ ^ (k w) ∧ ‖π w‖ ^ (k w + (m w : ℤ)) ≤ ‖bc α w‖ ∧ ‖bc α w‖ ≤ ‖π w‖ ^ (k w) := by
  have hπpos : 0 < ‖π w‖ := norm_pos_iff.mpr (hπ0 w)
  have hm : k w ≤ k w + (m w : ℤ) := by omega
  have hd' : ((d w : GL (Fin 2) (w.1.adicCompletion L)) : Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)) =
      Matrix.diagonal ![π w ^ (k w + (m w : ℤ)), π w ^ (k w)] := by
    rw [hd w]
  obtain ⟨hdet, hle, -⟩ :=
    (AutomorphicForm.mem_localIntegralSet_mul_singleton_diagonal_mul_localIntegralSet_iff_norm L w.1 (π w) (hπ0 w)
      (hπ1 w) (k w + (m w : ℤ)) (k w) hm (d w) hd' (cw K L v w g)).mp (hcell g hg w)
  have hent : ∀ i j, ((cw K L v w g : GL (Fin 2) (w.1.adicCompletion L)) :
      Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)) i j = bc (!![α, ξ; 0, β] i j) w := by
    intro i j; rw [cw_apply, hgv]
  have h01 : ‖bc ξ w‖ ≤ ‖π w‖ ^ (k w) := by
    have := hle 0 1; rw [hent] at this; exact this
  have h00 : ‖bc α w‖ ≤ ‖π w‖ ^ (k w) := by
    have := hle 0 0; rw [hent] at this; exact this
  have h11 : ‖bc β w‖ ≤ ‖π w‖ ^ (k w) := by
    have := hle 1 1; rw [hent] at this; exact this
  have hdet' : ‖bc α w‖ * ‖bc β w‖ = ‖π w‖ ^ (k w + (m w : ℤ) + k w) := by
    rw [← hdet, Matrix.det_fin_two, hent, hent, hent, hent]
    simp
  refine ⟨h01, ?_, h00⟩

  have hP : 0 < ‖π w‖ ^ (k w + (m w : ℤ) + k w) := zpow_pos hπpos _
  have hβpos : 0 < ‖bc β w‖ := by
    rcases (norm_nonneg (bc β w)).eq_or_lt with h | h
    · exfalso; rw [← h, mul_zero] at hdet'; exact hP.ne hdet'
    · exact h
  have key : ‖π w‖ ^ (k w + (m w : ℤ)) * ‖π w‖ ^ (k w) = ‖bc α w‖ * ‖bc β w‖ := by
    rw [hdet', ← zpow_add₀ hπpos.ne']

  have h2 : ‖π w‖ ^ (k w + (m w : ℤ)) * ‖π w‖ ^ (k w) ≤ ‖bc α w‖ * ‖π w‖ ^ (k w) := by
    rw [key]; exact mul_le_mul_of_nonneg_left h11 (norm_nonneg _)
  exact le_of_mul_le_mul_right h2 (zpow_pos hπpos _)

def boxXi (π : ∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) (k : v.Extension (𝓞 L) → ℤ) : Set E :=
  {ξ | ∀ w, ‖bc ξ w‖ ≤ ‖π w‖ ^ (k w)}

def boxAlpha (π : ∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) (k : v.Extension (𝓞 L) → ℤ)
    (m : v.Extension (𝓞 L) → ℕ) : Set E :=
  {α | ∀ w, ‖π w‖ ^ (k w + (m w : ℤ)) ≤ ‖bc α w‖ ∧ ‖bc α w‖ ≤ ‖π w‖ ^ (k w)}

theorem iSup_slice_le [MeasurableSpace E] (ν : Measure E)
    (π : ∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) (hπ0 : ∀ w, π w ≠ 0)
    (hπ1 : ∀ w, ‖π w‖ ≤ 1) (k : v.Extension (𝓞 L) → ℤ) (m : v.Extension (𝓞 L) → ℕ)
    (d : ∀ w : v.Extension (𝓞 L), GL (Fin 2) (w.1.adicCompletion L))
    (hd : ∀ w, ((d w : GL (Fin 2) (w.1.adicCompletion L)) : Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)) =
      Matrix.diagonal ![π w ^ (k w + m w), π w ^ (k w)])
    (a : GL (Fin 2) E)
    (hcell : ∀ g ∈ AutomorphicForm.semiLocalIntegralSet K L v * {a} * AutomorphicForm.semiLocalIntegralSet K L v,
      ∀ w : v.Extension (𝓞 L), cw K L v w g ∈
        AutomorphicForm.localIntegralSet L w.1 * {d w} * AutomorphicForm.localIntegralSet L w.1)
    (α : E) :
    (⨆ β : E, ν {ξ : E | ∃ g ∈ AutomorphicForm.semiLocalIntegralSet K L v * {a} * AutomorphicForm.semiLocalIntegralSet K L v,
        (g : Matrix (Fin 2) (Fin 2) E) = !![α, ξ; 0, β]}) ≤
      (boxAlpha K L v π k m).indicator (fun _ => ν (boxXi K L v π k)) α := by
  classical
  refine iSup_le fun β => ?_
  by_cases hα : α ∈ boxAlpha K L v π k m
  · rw [Set.indicator_of_mem hα]
    refine measure_mono fun ξ hξ => ?_
    obtain ⟨g, hg, hgv⟩ := hξ
    exact fun w => (slice_bounds K L v π hπ0 hπ1 k m d hd a hcell α β ξ g hg hgv w).1
  · rw [Set.indicator_of_notMem hα]
    have : {ξ : E | ∃ g ∈ AutomorphicForm.semiLocalIntegralSet K L v * {a} * AutomorphicForm.semiLocalIntegralSet K L v,
        (g : Matrix (Fin 2) (Fin 2) E) = !![α, ξ; 0, β]} = ∅ := by
      ext ξ
      simp only [Set.mem_empty_iff_false, iff_false]
      rintro ⟨g, hg, hgv⟩
      exact hα fun w => (slice_bounds K L v π hπ0 hπ1 k m d hd a hcell α β ξ g hg hgv w).2
    rw [this, measure_empty]

end SliceBounds

end Ws35H.HT

namespace Ws35H
namespace HT

section LocalVolumes
variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

private theorem _root_.Ws35H.HT.exists_irreducible : ∃ ϖ : v.adicCompletionIntegers K, Irreducible ϖ :=
  IsDiscreteValuationRing.exists_irreducible _

p2m_export "Ws35H.HT" "exists_irreducible"
theorem norm_lt_one_of_irreducible (ϖ : v.adicCompletionIntegers K) (hϖ : Irreducible ϖ) :
    ‖(ϖ : v.adicCompletion K)‖ < 1 := by
  rw [Valued.toNormedField.norm_lt_one_iff, ← NumberField.AdelicHaar.mem_maximalIdeal_iff_valued_lt_one]
  exact (IsLocalRing.mem_maximalIdeal _).mpr hϖ.not_isUnit

theorem coe_ne_zero_of_irreducible (ϖ : v.adicCompletionIntegers K) (hϖ : Irreducible ϖ) :
    (ϖ : v.adicCompletion K) ≠ 0 := by
  intro h; apply hϖ.ne_zero; exact_mod_cast h

variable [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]
  (ν : Measure (v.adicCompletion K)) [ν.IsAddHaarMeasure]

theorem ball_sphere_volume (ϖ : v.adicCompletionIntegers K) (hϖ : Irreducible ϖ) :
    ‖(ϖ : v.adicCompletion K)‖ = ((Ideal.absNorm v.asIdeal : ℝ))⁻¹ ∧
    (∀ n : ℤ, ν.real {u : v.adicCompletion K | ‖u‖ ≤ ‖(ϖ : v.adicCompletion K)‖ ^ n} =
      ‖(ϖ : v.adicCompletion K)‖ ^ n * ν.real (v.adicCompletionIntegers K : Set (v.adicCompletion K))) ∧
    (∀ n : ℤ, ν.real {u : v.adicCompletion K | ‖u‖ = ‖(ϖ : v.adicCompletion K)‖ ^ n} =
      ‖(ϖ : v.adicCompletion K)‖ ^ n * (1 - ‖(ϖ : v.adicCompletion K)‖) *
        ν.real (v.adicCompletionIntegers K : Set (v.adicCompletion K))) := by
  have hϖ0 := coe_ne_zero_of_irreducible K v ϖ hϖ
  have hϖlt := norm_lt_one_of_irreducible K v ϖ hϖ
  have hϖpos : 0 < ‖(ϖ : v.adicCompletion K)‖ := norm_pos_iff.mpr hϖ0
  set a : v.adicCompletion K := 1 + ϖ with ha
  have ha0 : a ≠ 0 := by
    intro h
    have h1 : (ϖ : v.adicCompletion K) = -1 := by rw [ha] at h; linear_combination h
    have : ‖(ϖ : v.adicCompletion K)‖ = 1 := by rw [h1, norm_neg, norm_one]
    exact hϖlt.ne this
  have hab : a ≠ 1 := by
    intro h; apply hϖ0; rw [ha] at h; linear_combination h
  have hsub : a - 1 = (ϖ : v.adicCompletion K) := by rw [ha]; ring
  set t : GL (Fin 2) (v.adicCompletion K) := diagGL a 1 ha0 one_ne_zero with htdef
  have ht : (t : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) = Matrix.diagonal ![a, 1] := diagGL_coe _ _ _ _
  have hdl : ((1 : GL (Fin 2) (v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) =
      Matrix.diagonal ![(ϖ : v.adicCompletion K) ^ (0 : ℤ), (ϖ : v.adicCompletion K) ^ (0 : ℤ)] := by
    rw [zpow_zero, Units.val_one, ← Matrix.diagonal_one]; congr 1; funext i; fin_cases i <;> rfl
  obtain ⟨h0, -, h2, h3, -⟩ :=
    AutomorphicForm.unipotentGL2_conj_diagonal_mem_doubleCoset_iff_and_norm_sub_mul_measureReal_le K v ϖ hϖ 0 0
      le_rfl 1 hdl a 1 hab t ht ν
  refine ⟨h0, fun n => ?_, fun n => ?_⟩
  · have := h2 (n + 1)
    rw [hsub] at this
    have hset : {u : v.adicCompletion K | ‖(ϖ : v.adicCompletion K) * u‖ ≤ ‖(ϖ : v.adicCompletion K)‖ ^ (n + 1)} =
        {u : v.adicCompletion K | ‖u‖ ≤ ‖(ϖ : v.adicCompletion K)‖ ^ n} := by
      ext u
      simp only [Set.mem_setOf_eq, norm_mul, zpow_add_one₀ hϖpos.ne', mul_comm (‖(ϖ : v.adicCompletion K)‖ ^ n)]
      exact ⟨fun h => le_of_mul_le_mul_left h hϖpos, fun h => mul_le_mul_of_nonneg_left h hϖpos.le⟩
    rw [hset, zpow_add_one₀ hϖpos.ne'] at this
    have h' : ‖(ϖ : v.adicCompletion K)‖ * ν.real {u : v.adicCompletion K | ‖u‖ ≤ ‖(ϖ : v.adicCompletion K)‖ ^ n} =
        ‖(ϖ : v.adicCompletion K)‖ * (‖(ϖ : v.adicCompletion K)‖ ^ n *
          ν.real (v.adicCompletionIntegers K : Set (v.adicCompletion K))) := by
      rw [this]; ring
    exact mul_left_cancel₀ hϖpos.ne' h'
  · have := h3 (n + 1)
    rw [hsub] at this
    have hset : {u : v.adicCompletion K | ‖(ϖ : v.adicCompletion K) * u‖ = ‖(ϖ : v.adicCompletion K)‖ ^ (n + 1)} =
        {u : v.adicCompletion K | ‖u‖ = ‖(ϖ : v.adicCompletion K)‖ ^ n} := by
      ext u
      simp only [norm_mul, zpow_add_one₀ hϖpos.ne', mul_comm (‖(ϖ : v.adicCompletion K)‖ ^ n)]
      exact (mul_right_injective₀ hϖpos.ne').eq_iff
    rw [hset, zpow_add_one₀ hϖpos.ne'] at this
    have h' : ‖(ϖ : v.adicCompletion K)‖ * ν.real {u : v.adicCompletion K | ‖u‖ = ‖(ϖ : v.adicCompletion K)‖ ^ n} =
        ‖(ϖ : v.adicCompletion K)‖ * (‖(ϖ : v.adicCompletion K)‖ ^ n * (1 - ‖(ϖ : v.adicCompletion K)‖) *
          ν.real (v.adicCompletionIntegers K : Set (v.adicCompletion K))) := by
      rw [this]; ring
    exact mul_left_cancel₀ hϖpos.ne' h'

theorem measure_ball_ne_top (R : ℝ) : ν {u : v.adicCompletion K | ‖u‖ ≤ R} ≠ ⊤ := by
  have : {u : v.adicCompletion K | ‖u‖ ≤ R} = Metric.closedBall 0 R := by
    ext u; simp [dist_zero_right]
  rw [this]
  exact (isCompact_closedBall _ _).measure_lt_top.ne

theorem measurableSet_ball (R : ℝ) : MeasurableSet {u : v.adicCompletion K | ‖u‖ ≤ R} := by
  have : {u : v.adicCompletion K | ‖u‖ ≤ R} = Metric.closedBall 0 R := by
    ext u; simp [dist_zero_right]
  rw [this]; exact Metric.isClosed_closedBall.measurableSet

theorem measurableSet_sphere (R : ℝ) : MeasurableSet {u : v.adicCompletion K | ‖u‖ = R} := by
  have : {u : v.adicCompletion K | ‖u‖ = R} = Metric.sphere 0 R := by
    ext u; simp [dist_zero_right]
  rw [this]; exact Metric.isClosed_sphere.measurableSet

end LocalVolumes

end Ws35H.HT

namespace Ws35H
namespace HT

section ProductMeasure
variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) [Fintype (v.Extension (𝓞 L))]

local notation "E" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "bc" => HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v

theorem continuous_bc : Continuous (fun x : E => bc x) :=
  (HeightOneSpectrum.adicCompletion.baseChangeContinuousAlgEquiv K L (𝓞 L) v).continuous

variable [MeasurableSpace (L ⊗[K] HeightOneSpectrum.adicCompletion K v)]
  [BorelSpace (L ⊗[K] HeightOneSpectrum.adicCompletion K v)]
  [∀ w : v.Extension (𝓞 L), MeasurableSpace (w.1.adicCompletion L)]
  [∀ w : v.Extension (𝓞 L), BorelSpace (w.1.adicCompletion L)]

theorem measurable_bc : Measurable (fun x : E => bc x) :=
  measurable_pi_iff.mpr fun w => ((continuous_apply w).comp (continuous_bc K L v)).measurable

theorem setOf_forall_eq_preimage (S : ∀ w : v.Extension (𝓞 L), Set (w.1.adicCompletion L)) :
    {x : E | ∀ w, bc x w ∈ S w} = (fun x : E => bc x) ⁻¹' Set.pi Set.univ S := by
  ext x; simp [Set.mem_pi]

theorem measurableSet_coordBox (S : ∀ w : v.Extension (𝓞 L), Set (w.1.adicCompletion L))
    (hS : ∀ w, MeasurableSet (S w)) : MeasurableSet {x : E | ∀ w, bc x w ∈ S w} := by
  rw [setOf_forall_eq_preimage]
  exact measurable_bc K L v (MeasurableSet.univ_pi hS)

theorem measure_coordBox (ν : Measure E) (νw : ∀ w : v.Extension (𝓞 L), Measure (w.1.adicCompletion L))
    [∀ w, SigmaFinite (νw w)] (c : ℝ≥0∞)
    (hmap : Measure.map (HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v) ν = c • Measure.pi νw)
    (S : ∀ w : v.Extension (𝓞 L), Set (w.1.adicCompletion L)) (hS : ∀ w, MeasurableSet (S w)) :
    ν {x : E | ∀ w, bc x w ∈ S w} = c * ∏ w, νw w (S w) := by
  rw [setOf_forall_eq_preimage, ← Measure.map_apply (measurable_bc K L v) (MeasurableSet.univ_pi hS)]
  change (Measure.map (HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v) ν) (Set.pi Set.univ S) = _
  rw [hmap, Measure.smul_apply, Measure.pi_pi, smul_eq_mul]

end ProductMeasure

end Ws35H.HT

namespace Ws35H
namespace HT

section RealBound

theorem real_bound {ι : Type*} [Fintype ι] (p : ι → ℝ) (hp0 : ∀ i, 0 < p i) (hp2 : ∀ i, p i ≤ 1 / 2)
    (k : ι → ℤ) (m : ι → ℕ) (M : ℝ) (hM : ∏ i, (p i)⁻¹ ^ (m i) ≤ M) :
    (∏ i, p i ^ k i) * ∏ i, ((m i : ℝ) + 1) ≤
      (Real.log 2)⁻¹ ^ Fintype.card ι *
        (((∏ i, p i ^ (2 * k i + (m i : ℤ))) * M) ^ ((1 : ℝ) / 2) * (1 + Real.log M) ^ Fintype.card ι) := by
  classical
  have hp1 : ∀ i, p i ≤ 1 := fun i => (hp2 i).trans (by norm_num)
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlog2' : Real.log 2 ≤ 1 := by
    have := Real.log_le_sub_one_of_pos (show (0:ℝ) < 2 by norm_num); linarith

  have hge1 : ∀ i, (1 : ℝ) ≤ (p i)⁻¹ ^ (m i) := fun i =>
    one_le_pow₀ ((one_le_inv₀ (hp0 i)).mpr (hp1 i))
  have hprod_ge : ∀ i, (p i)⁻¹ ^ (m i) ≤ ∏ j, (p j)⁻¹ ^ (m j) := by
    intro i
    calc (p i)⁻¹ ^ (m i) = ∏ j, (if j = i then (p i)⁻¹ ^ (m i) else 1) := by
          rw [Finset.prod_ite_eq']; simp
      _ ≤ ∏ j, (p j)⁻¹ ^ (m j) := Finset.prod_le_prod (fun j _ => by
            by_cases h : j = i
            · rw [if_pos h]; exact pow_nonneg (inv_nonneg.mpr (hp0 i).le) _
            · rw [if_neg h]; exact zero_le_one) (fun j _ => by
          by_cases h : j = i
          · rw [if_pos h]; subst h; exact le_rfl
          · rw [if_neg h]; exact hge1 j)
  have hM1 : 1 ≤ M := by
    refine le_trans ?_ hM
    calc (1 : ℝ) = ∏ j : ι, (1 : ℝ) := by simp
      _ ≤ ∏ j, (p j)⁻¹ ^ (m j) := Finset.prod_le_prod (fun _ _ => zero_le_one) (fun j _ => hge1 j)
  have hMpos : 0 < M := lt_of_lt_of_le one_pos hM1
  have hlogM : 0 ≤ Real.log M := Real.log_nonneg hM1

  have hm : ∀ i, (m i : ℝ) + 1 ≤ (1 + Real.log M) / Real.log 2 := by
    intro i
    rw [le_div_iff₀ hlog2]
    have h2m : (2 : ℝ) ^ (m i) ≤ M := by
      refine le_trans ?_ ((hprod_ge i).trans hM)
      apply pow_le_pow_left₀ (by norm_num)
      rw [le_inv_comm₀ (by norm_num) (hp0 i)]; simpa using hp2 i
    have : (m i : ℝ) * Real.log 2 ≤ Real.log M := by
      rw [← Real.log_pow]; exact Real.log_le_log (by positivity) h2m
    linarith
  have hii : ∏ i, ((m i : ℝ) + 1) ≤ (Real.log 2)⁻¹ ^ Fintype.card ι * (1 + Real.log M) ^ Fintype.card ι := by
    rw [← mul_pow, ← Finset.card_univ, ← Finset.prod_const]
    refine Finset.prod_le_prod (fun i _ => by positivity) fun i _ => ?_
    rw [inv_mul_eq_div]; exact hm i

  have hPk : 0 ≤ ∏ i, p i ^ k i := Finset.prod_nonneg fun i _ => (zpow_pos (hp0 i) _).le
  have hi : ∏ i, p i ^ k i ≤ ((∏ i, p i ^ (2 * k i + (m i : ℤ))) * M) ^ ((1 : ℝ) / 2) := by
    have hsq : (∏ i, p i ^ k i) ^ 2 ≤ (∏ i, p i ^ (2 * k i + (m i : ℤ))) * M := by
      calc (∏ i, p i ^ k i) ^ 2 = (∏ i, p i ^ (2 * k i + (m i : ℤ))) * ∏ i, (p i)⁻¹ ^ (m i) := by
            rw [← Finset.prod_pow, ← Finset.prod_mul_distrib]
            refine Finset.prod_congr rfl fun i _ => ?_
            rw [inv_pow, ← zpow_natCast (p i) (m i), ← zpow_neg, ← zpow_add₀ (hp0 i).ne',
              ← zpow_natCast (p i ^ k i) 2, ← zpow_mul]
            congr 1; push_cast; ring
        _ ≤ (∏ i, p i ^ (2 * k i + (m i : ℤ))) * M :=
            mul_le_mul_of_nonneg_left hM (Finset.prod_nonneg fun i _ => (zpow_pos (hp0 i) _).le)
    calc ∏ i, p i ^ k i = ((∏ i, p i ^ k i) ^ 2) ^ ((1 : ℝ) / 2) := by
          rw [← Real.sqrt_eq_rpow, Real.sqrt_sq hPk]
      _ ≤ ((∏ i, p i ^ (2 * k i + (m i : ℤ))) * M) ^ ((1 : ℝ) / 2) :=
          Real.rpow_le_rpow (by positivity) hsq (by norm_num)
  calc (∏ i, p i ^ k i) * ∏ i, ((m i : ℝ) + 1)
      ≤ ((∏ i, p i ^ (2 * k i + (m i : ℤ))) * M) ^ ((1 : ℝ) / 2) *
          ((Real.log 2)⁻¹ ^ Fintype.card ι * (1 + Real.log M) ^ Fintype.card ι) :=
        mul_le_mul hi hii (Finset.prod_nonneg fun i _ => by positivity)
          (Real.rpow_nonneg (mul_nonneg (Finset.prod_nonneg fun i _ => (zpow_pos (hp0 i) _).le) hMpos.le) _)
    _ = _ := by ring

end RealBound

end Ws35H.HT

namespace Ws35H
namespace HT

section Main
variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K))

local notation "E" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "Kv" => HeightOneSpectrum.adicCompletion K v
local notation "bc" => HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v
local notation "𝒦" => AutomorphicForm.semiLocalIntegralSet K L v
local notation "μ'" => AutomorphicForm.semiLocalHaar K L v

set_option maxHeartbeats 3200000 in

theorem h3_main [MeasurableSpace (L ⊗[K] HeightOneSpectrum.adicCompletion K v)]
    [BorelSpace (L ⊗[K] HeightOneSpectrum.adicCompletion K v)]
    (ν : Measure (L ⊗[K] HeightOneSpectrum.adicCompletion K v)) [ν.IsAddHaarMeasure] :
    ∃ C : ℝ≥0∞, C ≠ ∞ ∧ ∃ A : ℕ,
      ∀ (a : GL (Fin 2) E) (r : ℝ),
        ∫⁻ α in {α : E | ‖Algebra.norm Kv α‖ = r},
          (⨆ β : E, ν {ξ : E | ∃ g ∈ 𝒦 * {a} * 𝒦, (g : Matrix (Fin 2) (Fin 2) E) = !![α, ξ; 0, β]})
            ∂(ν.withDensity fun b => ENNReal.ofReal ‖Algebra.norm Kv b‖⁻¹) ≤
        C * ENNReal.ofReal
          ((‖Algebra.norm Kv ((Matrix.GeneralLinearGroup.det a : Eˣ) : E)‖ *
              (μ' (𝒦 * {a} * 𝒦)).toReal) ^ ((1 : ℝ) / 2) *
            (1 + Real.log (μ' (𝒦 * {a} * 𝒦)).toReal) ^ A) := by
  classical
  haveI hFT : Fintype (v.Extension (𝓞 L)) :=
    @Fintype.ofFinite _ (HeightOneSpectrum.Extension.finite (𝓞 K) K L (𝓞 L) v)

  letI mL : ∀ w : v.Extension (𝓞 L), MeasurableSpace (w.1.adicCompletion L) := fun w => borel _
  haveI bL : ∀ w : v.Extension (𝓞 L), BorelSpace (w.1.adicCompletion L) := fun w => ⟨rfl⟩
  set νw : ∀ w : v.Extension (𝓞 L), Measure (w.1.adicCompletion L) := fun w => Measure.addHaar with hνw
  haveI hνw' : ∀ w, (νw w).IsAddHaarMeasure := fun w => by simp only [hνw]; infer_instance
  obtain ⟨c, hc0, hctop, hmap⟩ :=
    (AutomorphicForm.mem_semiLocalIntegralSet_iff_and_semiLocalHaar_doubleCoset_localEmbed_eq_localHaar_and_map_baseChangeAlgEquiv_eq_smul_pi
      K L v).2.2.2.2 ν νw

  obtain ⟨π, hπ, hH2⟩ :=
    AutomorphicForm.exists_uniformizers_forall_exists_cartanType_mem_doubleCoset_and_prod_pow_le_semiLocalHaar K L v
  have hπ0 : ∀ w, π w ≠ 0 := fun w => (hπ w).1
  have hq2 : ∀ w : v.Extension (𝓞 L), (2 : ℝ) ≤ (Ideal.absNorm w.1.asIdeal : ℕ) := fun w => by
    exact_mod_cast NumberField.HeightOneSpectrum.one_lt_absNorm w.1
  have hπpos : ∀ w, 0 < ‖π w‖ := fun w => norm_pos_iff.mpr (hπ0 w)
  have hπhalf : ∀ w, ‖π w‖ ≤ 1 / 2 := fun w => by
    rw [(hπ w).2, ← one_div]; exact one_div_le_one_div_of_le (by norm_num) (hq2 w)
  have hπ1 : ∀ w, ‖π w‖ < 1 := fun w => (hπhalf w).trans_lt (by norm_num)
  have hπle : ∀ w, ‖π w‖ ≤ 1 := fun w => (hπ1 w).le

  have hpow : ∀ (w : v.Extension (𝓞 L)) (x : w.1.adicCompletion L), x ≠ 0 → ∃ j : ℤ, ‖x‖ = ‖π w‖ ^ j := by
    intro w x hx
    obtain ⟨π', -, -, hq', -, -, hpow'⟩ := exists_uniformizer L w.1
    obtain ⟨j, hj⟩ := hpow' x hx
    refine ⟨j, ?_⟩
    rw [hj, hq', (hπ w).2]; norm_cast

  have hloc := fun w : v.Extension (𝓞 L) =>
    let ϖ := Classical.choose (exists_irreducible L w.1)
    ball_sphere_volume L w.1 (νw w) ϖ (Classical.choose_spec (exists_irreducible L w.1))

  set R : v.Extension (𝓞 L) → ℝ := fun w => (νw w).real (w.1.adicCompletionIntegers L : Set (w.1.adicCompletion L))
    with hR
  have hRnn : ∀ w, 0 ≤ R w := fun w => by simp only [hR]; exact measureReal_nonneg
  have hball : ∀ (w : v.Extension (𝓞 L)) (n : ℤ),
      (νw w) {u : w.1.adicCompletion L | ‖u‖ ≤ ‖π w‖ ^ n} = ENNReal.ofReal (‖π w‖ ^ n * R w) := by
    intro w n
    obtain ⟨h0, h2, -⟩ := hloc w
    have hϖπ : ‖((Classical.choose (exists_irreducible L w.1) : w.1.adicCompletionIntegers L) : w.1.adicCompletion L)‖ =
        ‖π w‖ := by rw [h0, (hπ w).2]
    have := h2 n
    rw [hϖπ] at this
    rw [← this, measureReal_def, ENNReal.ofReal_toReal (measure_ball_ne_top L w.1 (νw w) _)]
  have hsphere : ∀ (w : v.Extension (𝓞 L)) (n : ℤ),
      (νw w) {u : w.1.adicCompletion L | ‖u‖ = ‖π w‖ ^ n} = ENNReal.ofReal (‖π w‖ ^ n * (1 - ‖π w‖) * R w) := by
    intro w n
    obtain ⟨h0, -, h3⟩ := hloc w
    have hϖπ : ‖((Classical.choose (exists_irreducible L w.1) : w.1.adicCompletionIntegers L) : w.1.adicCompletion L)‖ =
        ‖π w‖ := by rw [h0, (hπ w).2]
    have := h3 n
    rw [hϖπ] at this
    have hne : (νw w) {u : w.1.adicCompletion L | ‖u‖ = ‖π w‖ ^ n} ≠ ⊤ :=
      ne_top_of_le_ne_top (measure_ball_ne_top L w.1 (νw w) (‖π w‖ ^ n)) (measure_mono fun u hu => le_of_eq hu)
    rw [← this, measureReal_def, ENNReal.ofReal_toReal hne]

  set g : ℕ := Fintype.card (v.Extension (𝓞 L)) with hg
  set D : ℝ := ∏ w, (1 - ‖π w‖) * R w with hD
  set P : ℝ := ∏ w, R w with hP
  have hDnn : 0 ≤ D := Finset.prod_nonneg fun w _ => mul_nonneg (by linarith [hπ1 w]) (hRnn w)
  have hPnn : 0 ≤ P := Finset.prod_nonneg fun w _ => hRnn w
  refine ⟨c * c * ENNReal.ofReal (D * P * (Real.log 2)⁻¹ ^ g),
    ENNReal.mul_ne_top (ENNReal.mul_ne_top hctop hctop) ENNReal.ofReal_ne_top, g, fun a r => ?_⟩
  obtain ⟨k, m, d, hd, hcell, hvol, hfin⟩ := hH2 a

  set μρ := ν.withDensity fun b => ENNReal.ofReal ‖Algebra.norm Kv b‖⁻¹ with hμρ
  set shell : Set E := {α : E | ‖Algebra.norm Kv α‖ = r} with hshell
  set BA : Set E := boxAlpha K L v π k m with hBA
  set BX : Set E := boxXi K L v π k with hBX
  set cell : (v.Extension (𝓞 L) → ℤ) → Set E := fun j => {α : E | ∀ w, ‖bc α w‖ = ‖π w‖ ^ (j w)} with hcelldef
  set Jbox : Finset (v.Extension (𝓞 L) → ℤ) := Fintype.piFinset fun w => Finset.Icc (k w) (k w + m w) with hJbox
  set J : Finset (v.Extension (𝓞 L) → ℤ) := Jbox.filter fun j => ∏ w, ‖π w‖ ^ (j w) = r with hJ

  have hBXmeas : MeasurableSet BX :=
    measurableSet_coordBox K L v (fun w => {u | ‖u‖ ≤ ‖π w‖ ^ (k w)}) fun w => measurableSet_ball L w.1 _
  have hBAmeas : MeasurableSet BA := by
    have : BA = {x : E | ∀ w, bc x w ∈ {u : w.1.adicCompletion L | ‖π w‖ ^ (k w + (m w : ℤ)) ≤ ‖u‖ ∧ ‖u‖ ≤ ‖π w‖ ^ (k w)}} := rfl
    rw [this]
    refine measurableSet_coordBox K L v _ fun w => ?_
    exact (measurableSet_le measurable_const continuous_norm.measurable).inter (measurableSet_ball L w.1 _)
  have hcellmeas : ∀ j, MeasurableSet (cell j) := fun j =>
    measurableSet_coordBox K L v (fun w => {u | ‖u‖ = ‖π w‖ ^ (j w)}) fun w => measurableSet_sphere L w.1 _

  have hBXvol : ν BX = c * ENNReal.ofReal (∏ w, ‖π w‖ ^ (k w) * R w) := by
    rw [show BX = {x : E | ∀ w, bc x w ∈ {u : w.1.adicCompletion L | ‖u‖ ≤ ‖π w‖ ^ (k w)}} from rfl,
      measure_coordBox K L v ν νw c hmap _ (fun w => measurableSet_ball L w.1 _),
      ENNReal.ofReal_prod_of_nonneg (fun w _ => mul_nonneg (zpow_pos (hπpos w) _).le (hRnn w))]
    congr 1; exact Finset.prod_congr rfl fun w _ => hball w (k w)
  have hcellvol : ∀ j, ν (cell j) = c * ENNReal.ofReal (∏ w, ‖π w‖ ^ (j w) * (1 - ‖π w‖) * R w) := by
    intro j
    rw [show cell j = {x : E | ∀ w, bc x w ∈ {u : w.1.adicCompletion L | ‖u‖ = ‖π w‖ ^ (j w)}} from rfl,
      measure_coordBox K L v ν νw c hmap _ (fun w => measurableSet_sphere L w.1 _),
      ENNReal.ofReal_prod_of_nonneg (fun w _ => mul_nonneg (mul_nonneg (zpow_pos (hπpos w) _).le
        (by linarith [hπ1 w])) (hRnn w))]
    congr 1; exact Finset.prod_congr rfl fun w _ => hsphere w (j w)

  have hstep1 : ∫⁻ α in shell, (⨆ β : E, ν {ξ : E | ∃ g ∈ 𝒦 * {a} * 𝒦,
      (g : Matrix (Fin 2) (Fin 2) E) = !![α, ξ; 0, β]}) ∂μρ ≤ ν BX * μρ (BA ∩ shell) := by
    calc _ ≤ ∫⁻ α in shell, BA.indicator (fun _ => ν BX) α ∂μρ :=
          lintegral_mono fun α => iSup_slice_le K L v ν π hπ0 hπle k m d hd a hcell α
      _ = ν BX * (μρ.restrict shell) BA := lintegral_indicator_const hBAmeas _
      _ = ν BX * μρ (BA ∩ shell) := by rw [Measure.restrict_apply hBAmeas]

  have hcover : BA ∩ shell ⊆ ⋃ j ∈ J, cell j := by
    intro α ⟨hαB, hαs⟩
    have hne : ∀ w, bc α w ≠ 0 := fun w h => by
      have := (hαB w).1; rw [h, norm_zero] at this
      exact absurd this (not_le.mpr (zpow_pos (hπpos w) _))
    have hj := fun w => hpow w (bc α w) (hne w)
    choose j hj using hj
    have hjmem : j ∈ J := by
      rw [hJ, Finset.mem_filter]
      refine ⟨?_, ?_⟩
      · rw [hJbox, Fintype.mem_piFinset]
        intro w
        rw [Finset.mem_Icc]
        have h1 := (hαB w).1; have h2 := (hαB w).2
        rw [hj w] at h1 h2
        exact ⟨(zpow_le_zpow_iff_right_of_lt_one₀ (hπpos w) (hπ1 w)).mp h2,
          (zpow_le_zpow_iff_right_of_lt_one₀ (hπpos w) (hπ1 w)).mp h1⟩
      · rw [← hαs, AutomorphicForm.norm_algebraNorm_eq_prod_norm_baseChangeAlgEquiv_apply K L v α]
        exact Finset.prod_congr rfl fun w _ => (hj w).symm
    rw [Set.mem_iUnion₂]
    exact ⟨j, hjmem, fun w => hj w⟩

  have hcellmass : ∀ j ∈ J, μρ (cell j) = c * ENNReal.ofReal D := by
    intro j hj
    rw [hJ, Finset.mem_filter] at hj
    obtain ⟨-, hjr⟩ := hj
    have hrpos : 0 < r := by rw [← hjr]; exact Finset.prod_pos fun w _ => zpow_pos (hπpos w) _
    have hρ : ∀ α ∈ cell j, (fun b : E => ENNReal.ofReal ‖Algebra.norm Kv b‖⁻¹) α = ENNReal.ofReal r⁻¹ := by
      intro α hα
      simp only
      rw [AutomorphicForm.norm_algebraNorm_eq_prod_norm_baseChangeAlgEquiv_apply K L v α,
        Finset.prod_congr rfl fun w _ => hα w, hjr]
    rw [hμρ, withDensity_apply _ (hcellmeas j), setLIntegral_congr_fun (hcellmeas j) hρ, setLIntegral_const,
      hcellvol j]

    have hsplit : ∏ w, ‖π w‖ ^ (j w) * (1 - ‖π w‖) * R w = r * D := by
      rw [← hjr, hD, ← Finset.prod_mul_distrib]
      exact Finset.prod_congr rfl fun w _ => by ring
    rw [hsplit, ENNReal.ofReal_mul hrpos.le, ← mul_assoc, ← mul_assoc, mul_comm (ENNReal.ofReal r⁻¹) c,
      mul_assoc c, ← ENNReal.ofReal_mul (inv_nonneg.mpr hrpos.le), inv_mul_cancel₀ hrpos.ne', ENNReal.ofReal_one,
      mul_one]

  have hJcard : (J.card : ℝ≥0∞) ≤ ENNReal.ofReal (∏ w, ((m w : ℝ) + 1)) := by
    have h1 : J.card ≤ Jbox.card := Finset.card_filter_le _ _
    have h2 : Jbox.card = ∏ w, (m w + 1) := by
      rw [hJbox, Fintype.card_piFinset]
      refine Finset.prod_congr rfl fun w _ => ?_
      rw [Int.card_Icc]; omega
    rw [ENNReal.ofReal_prod_of_nonneg (fun w _ => by positivity)]
    calc (J.card : ℝ≥0∞) ≤ (Jbox.card : ℝ≥0∞) := by exact_mod_cast h1
      _ = ∏ w, ((m w + 1 : ℕ) : ℝ≥0∞) := by rw [h2]; push_cast; rfl
      _ = ∏ w, ENNReal.ofReal ((m w : ℝ) + 1) := Finset.prod_congr rfl fun w _ => by
          rw [← ENNReal.ofReal_natCast]; push_cast; rfl
  have hstep4 : μρ (BA ∩ shell) ≤ ENNReal.ofReal (∏ w, ((m w : ℝ) + 1)) * (c * ENNReal.ofReal D) := by
    calc μρ (BA ∩ shell) ≤ μρ (⋃ j ∈ J, cell j) := measure_mono hcover
      _ ≤ ∑ j ∈ J, μρ (cell j) := measure_biUnion_finset_le J cell
      _ = ∑ j ∈ J, c * ENNReal.ofReal D := Finset.sum_congr rfl hcellmass
      _ = J.card * (c * ENNReal.ofReal D) := by rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ ENNReal.ofReal (∏ w, ((m w : ℝ) + 1)) * (c * ENNReal.ofReal D) := mul_le_mul_left hJcard _

  have hdet : ‖Algebra.norm Kv ((Matrix.GeneralLinearGroup.det a : Eˣ) : E)‖ =
      ∏ w, ‖π w‖ ^ (2 * k w + (m w : ℤ)) := by
    rw [AutomorphicForm.norm_algebraNorm_eq_prod_norm_baseChangeAlgEquiv_apply K L v]
    refine Finset.prod_congr rfl fun w _ => ?_

    have ha : a ∈ 𝒦 * {a} * 𝒦 := ⟨1 * a, ⟨1, AutomorphicForm.one_mem_semiLocalIntegralSet K L v, a, rfl, rfl⟩, 1,
      AutomorphicForm.one_mem_semiLocalIntegralSet K L v, by simp⟩
    have hm' : k w ≤ k w + (m w : ℤ) := by omega
    obtain ⟨hdetw, -, -⟩ :=
      (AutomorphicForm.mem_localIntegralSet_mul_singleton_diagonal_mul_localIntegralSet_iff_norm L w.1 (π w) (hπ0 w)
        (hπle w) (k w + (m w : ℤ)) (k w) hm' (d w) (hd w) (cw K L v w a)).mp (hcell a ha w)
    have : bc (((Matrix.GeneralLinearGroup.det a : Eˣ) : E)) w =
        ((cw K L v w a : GL (Fin 2) (w.1.adicCompletion L)) : Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)).det := by
      rw [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two, Matrix.det_fin_two]
      simp only [cw_apply, map_sub, map_mul, Pi.sub_apply, Pi.mul_apply]
    rw [this, hdetw]; congr 1; ring
  have hreal : (∏ w, ‖π w‖ ^ (k w) * R w) * (∏ w, ((m w : ℝ) + 1)) * D ≤
      D * P * (Real.log 2)⁻¹ ^ g *
        ((‖Algebra.norm Kv ((Matrix.GeneralLinearGroup.det a : Eˣ) : E)‖ * (μ' (𝒦 * {a} * 𝒦)).toReal) ^ ((1 : ℝ) / 2) *
          (1 + Real.log (μ' (𝒦 * {a} * 𝒦)).toReal) ^ g) := by
    have hM : ∏ w, (‖π w‖)⁻¹ ^ (m w) ≤ (μ' (𝒦 * {a} * 𝒦)).toReal := by
      refine le_trans (le_of_eq ?_) hvol
      exact Finset.prod_congr rfl fun w _ => by rw [(hπ w).2, inv_inv]
    have key := real_bound (fun w => ‖π w‖) hπpos hπhalf k m _ hM
    rw [hdet, Finset.prod_mul_distrib, ← hP]
    have := mul_le_mul_of_nonneg_left key (mul_nonneg hDnn hPnn)
    calc (∏ w, ‖π w‖ ^ k w) * P * (∏ w, ((m w : ℝ) + 1)) * D
        = D * P * ((∏ w, ‖π w‖ ^ k w) * ∏ w, ((m w : ℝ) + 1)) := by ring
      _ ≤ D * P * ((Real.log 2)⁻¹ ^ g * ((( ∏ w, ‖π w‖ ^ (2 * k w + (m w : ℤ))) *
            (μ' (𝒦 * {a} * 𝒦)).toReal) ^ ((1 : ℝ) / 2) * (1 + Real.log (μ' (𝒦 * {a} * 𝒦)).toReal) ^ g)) := this
      _ = _ := by rw [hg]; ring

  calc _ ≤ ν BX * μρ (BA ∩ shell) := hstep1
    _ ≤ (c * ENNReal.ofReal (∏ w, ‖π w‖ ^ (k w) * R w)) *
          (ENNReal.ofReal (∏ w, ((m w : ℝ) + 1)) * (c * ENNReal.ofReal D)) := by
        rw [hBXvol]; exact mul_le_mul_right hstep4 _
    _ = c * c * ENNReal.ofReal ((∏ w, ‖π w‖ ^ (k w) * R w) * (∏ w, ((m w : ℝ) + 1)) * D) := by
        rw [ENNReal.ofReal_mul (mul_nonneg (Finset.prod_nonneg fun w _ =>
          mul_nonneg (zpow_pos (hπpos w) _).le (hRnn w)) (Finset.prod_nonneg fun w _ => by positivity)),
          ENNReal.ofReal_mul (Finset.prod_nonneg fun w _ => mul_nonneg (zpow_pos (hπpos w) _).le (hRnn w))]
        ring
    _ ≤ c * c * ENNReal.ofReal (D * P * (Real.log 2)⁻¹ ^ g *
          ((‖Algebra.norm Kv ((Matrix.GeneralLinearGroup.det a : Eˣ) : E)‖ * (μ' (𝒦 * {a} * 𝒦)).toReal) ^ ((1 : ℝ) / 2) *
            (1 + Real.log (μ' (𝒦 * {a} * 𝒦)).toReal) ^ g)) :=
        mul_le_mul_right (ENNReal.ofReal_le_ofReal hreal) _
    _ = _ := by
        rw [ENNReal.ofReal_mul (mul_nonneg (mul_nonneg hDnn hPnn) (by positivity))]
        ring

end Main

end Ws35H.HT

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K))
    [MeasurableSpace (L ⊗[K] v.adicCompletion K)] [BorelSpace (L ⊗[K] v.adicCompletion K)]
    (ν : Measure (L ⊗[K] v.adicCompletion K)) [ν.IsAddHaarMeasure] :
    ∃ C : ℝ≥0∞, C ≠ ∞ ∧ ∃ A : ℕ,
      ∀ (a : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) (r : ℝ),
        ∫⁻ α in {α : L ⊗[K] v.adicCompletion K | ‖Algebra.norm (v.adicCompletion K) α‖ = r},
          (⨆ β : L ⊗[K] v.adicCompletion K,
            ν {ξ : L ⊗[K] v.adicCompletion K |
                ∃ g ∈ AutomorphicForm.semiLocalIntegralSet K L v * {a} * AutomorphicForm.semiLocalIntegralSet K L v,
                  (g : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)) = !![α, ξ; 0, β]})
            ∂(ν.withDensity fun b => ENNReal.ofReal ‖Algebra.norm (v.adicCompletion K) b‖⁻¹) ≤
        C * ENNReal.ofReal
          ((‖Algebra.norm (v.adicCompletion K)
                ((Matrix.GeneralLinearGroup.det a : (L ⊗[K] v.adicCompletion K)ˣ) : L ⊗[K] v.adicCompletion K)‖ *
              (AutomorphicForm.semiLocalHaar K L v
                (AutomorphicForm.semiLocalIntegralSet K L v * {a} *
                  AutomorphicForm.semiLocalIntegralSet K L v)).toReal) ^ ((1 : ℝ) / 2) *
            (1 + Real.log (AutomorphicForm.semiLocalHaar K L v
                (AutomorphicForm.semiLocalIntegralSet K L v * {a} *
                  AutomorphicForm.semiLocalIntegralSet K L v)).toReal) ^ A) :=
  Ws35H.HT.h3_main K L v ν
