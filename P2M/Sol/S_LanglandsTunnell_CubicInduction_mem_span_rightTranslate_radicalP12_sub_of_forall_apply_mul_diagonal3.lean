module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3

set_option autoImplicit false

open IsDedekindDomain NumberField Matrix Topology Filter

noncomputable section

namespace LanglandsTunnell
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "diagonal3 diagonal3_coe halfModulus3 torusChar3 principalSeries3 apply_upperUnipotent3_mul_of_mem_principalSeries3 apply_diagonal3_mul_of_mem_principalSeries3 rightTranslate_mem_principalSeries3 gl3AmbientRightTranslate gl3AmbientRightTranslate_apply upperUnipotent3 upperUnipotent3_coe upperUnipotent3_zero radicalP12 LocalGL3"
namespace JacquetVanishing
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

variable (v : HeightOneSpectrum (𝓞 ℚ))

def ball (k : ℤ) : AddSubgroup (v.adicCompletion ℚ) where
  carrier := {x | Valued.v x ≤ WithZero.exp k}
  add_mem' := fun {a b} ha hb => le_trans (Valued.v.map_add a b) (max_le ha hb)
  zero_mem' := by simp
  neg_mem' := fun {a} ha => by simpa only [Set.mem_setOf_eq, Valuation.map_neg] using ha

variable {v}

section WithZeroTop

open WithZeroTopology

variable (v)

theorem continuous_valuation : Continuous (Valued.v : v.adicCompletion ℚ → WithZero (Multiplicative ℤ)) :=
  Valued.continuous_valuation_of_surjective (HeightOneSpectrum.valuedAdicCompletion_surjective ℚ v)

theorem isOpen_ball (k : ℤ) : IsOpen (ball v k : Set (v.adicCompletion ℚ)) := by
  have h : IsOpen (Set.Iic (WithZero.exp k) : Set (WithZero (Multiplicative ℤ))) :=
    WithZeroTopology.isOpen_iff.2 (Or.inr ⟨WithZero.exp k, WithZero.exp_ne_zero, Set.Iio_subset_Iic_self⟩)
  exact h.preimage (continuous_valuation v)

end WithZeroTop

variable (v)

theorem isCompact_integers : IsCompact (v.adicCompletionIntegers ℚ : Set (v.adicCompletion ℚ)) :=
  isCompact_iff_compactSpace.mpr (show CompactSpace (v.adicCompletionIntegers ℚ) from inferInstance)

theorem exists_valued_eq (k : ℤ) : ∃ t : v.adicCompletion ℚ, Valued.v t = WithZero.exp k :=
  HeightOneSpectrum.valuedAdicCompletion_surjective ℚ v _

theorem isCompact_ball (k : ℤ) : IsCompact (ball v k : Set (v.adicCompletion ℚ)) := by
  obtain ⟨t, ht⟩ := exists_valued_eq v k
  have ht0 : t ≠ 0 := by
    intro h
    rw [h, map_zero] at ht
    exact WithZero.exp_ne_zero ht.symm
  have hset : (ball v k : Set (v.adicCompletion ℚ)) =
      (fun x => t * x) '' (v.adicCompletionIntegers ℚ : Set (v.adicCompletion ℚ)) := by
    ext x
    constructor
    · intro hx
      refine ⟨t⁻¹ * x, ?_, by simp only [mul_inv_cancel_left₀ ht0]⟩
      show t⁻¹ * x ∈ v.adicCompletionIntegers ℚ
      rw [HeightOneSpectrum.mem_adicCompletionIntegers, map_mul, map_inv₀, ht]
      have hx' : Valued.v x ≤ WithZero.exp k := hx
      calc (WithZero.exp k)⁻¹ * Valued.v x ≤ (WithZero.exp k)⁻¹ * WithZero.exp k :=
            mul_le_mul_right hx' _
        _ = 1 := inv_mul_cancel₀ WithZero.exp_ne_zero
    · rintro ⟨y, hy, rfl⟩
      have hy' : Valued.v y ≤ 1 := (HeightOneSpectrum.mem_adicCompletionIntegers _ _ _).mp hy
      show Valued.v (t * y) ≤ WithZero.exp k
      rw [map_mul, ht]
      calc WithZero.exp k * Valued.v y ≤ WithZero.exp k * 1 := mul_le_mul_right hy' _
        _ = WithZero.exp k := mul_one _
  rw [hset]
  exact (isCompact_integers v).image (continuous_const.mul continuous_id)

scoped instance compactSpace_ball (k : ℤ) : CompactSpace (ball v k) :=
  isCompact_iff_compactSpace.mp (isCompact_ball v k)

scoped instance finite_quotient (c k : ℤ) : Finite (↥(ball v c) ⧸ (ball v k).addSubgroupOf (ball v c)) :=
  AddSubgroup.quotient_finite_of_isOpen _ (AddSubgroup.addSubgroupOf_isOpen _ _ (isOpen_ball v k))

scoped instance fintype_quotient (c k : ℤ) : Fintype (↥(ball v c) ⧸ (ball v k).addSubgroupOf (ball v c)) :=
  Fintype.ofFinite _

abbrev Q (c k : ℤ) : Type := ↥(ball v c) ⧸ (ball v k).addSubgroupOf (ball v c)

def rep {c k : ℤ} (q : Q v c k) : v.adicCompletion ℚ := ((Quotient.out q : ↥(ball v c)) : v.adicCompletion ℚ)

variable {v}

section GLLevel

variable (v)

end GLLevel

section Furniture

variable {F : Type*} [Field F]

def lowerL (α β : F) : GL (Fin 3) F where
  val := !![1, 0, 0; α, 1, 0; β, 0, 1]
  inv := !![1, 0, 0; -α, 1, 0; -β, 0, 1]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]

@[scoped simp] theorem lowerL_coe (α β : F) :
    ((lowerL α β : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![1, 0, 0; α, 1, 0; β, 0, 1] := rfl

def gM (τ s : F) : GL (Fin 3) F where
  val := !![0, 0, 1; 1, 0, τ; 0, 1, s]
  inv := !![-τ, 1, 0; -s, 0, 1; 1, 0, 0]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]

@[scoped simp] theorem gM_coe (τ s : F) : ((gM τ s : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![0, 0, 1; 1, 0, τ; 0, 1, s] :=
  rfl

@[scoped simp] theorem gM_inv_coe (τ s : F) :
    (((gM τ s)⁻¹ : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![-τ, 1, 0; -s, 0, 1; 1, 0, 0] := rfl

def gM' (τ s : F) : GL (Fin 3) F where
  val := !![0, 1, 0; 1, τ, 0; 0, s, 1]
  inv := !![-τ, 1, 0; 1, 0, 0; -s, 0, 1]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]

@[scoped simp] theorem gM'_coe (τ s : F) : ((gM' τ s : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![0, 1, 0; 1, τ, 0; 0, s, 1] :=
  rfl

@[scoped simp] theorem gM'_inv_coe (τ s : F) :
    (((gM' τ s)⁻¹ : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![-τ, 1, 0; 1, 0, 0; -s, 0, 1] := rfl

def gO (e₁ e₂ t : F) : GL (Fin 3) F where
  val := !![0, 0, 1; 0, 1, t; 1, e₁, e₂]
  inv := !![e₁ * t - e₂, -e₁, 1; -t, 1, 0; 1, 0, 0]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> (simp [Matrix.mul_apply, Fin.sum_univ_three]; try ring)
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> (simp [Matrix.mul_apply, Fin.sum_univ_three]; try ring)

@[scoped simp] theorem gO_coe (e₁ e₂ t : F) :
    ((gO e₁ e₂ t : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![0, 0, 1; 0, 1, t; 1, e₁, e₂] := rfl

@[scoped simp] theorem gO_inv_coe (e₁ e₂ t : F) :
    (((gO e₁ e₂ t)⁻¹ : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![e₁ * t - e₂, -e₁, 1; -t, 1, 0; 1, 0, 0] := rfl

def gO' (e₁ e₂ t : F) : GL (Fin 3) F where
  val := !![0, 1, 0; 0, t, 1; 1, e₁, e₂]
  inv := !![e₂ * t - e₁, -e₂, 1; 1, 0, 0; -t, 1, 0]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> (simp [Matrix.mul_apply, Fin.sum_univ_three]; try ring)
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> (simp [Matrix.mul_apply, Fin.sum_univ_three]; try ring)

@[scoped simp] theorem gO'_coe (e₁ e₂ t : F) :
    ((gO' e₁ e₂ t : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![0, 1, 0; 0, t, 1; 1, e₁, e₂] := rfl

@[scoped simp] theorem gO'_inv_coe (e₁ e₂ t : F) :
    (((gO' e₁ e₂ t)⁻¹ : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) = !![e₂ * t - e₁, -e₂, 1; 1, 0, 0; -t, 1, 0] := rfl

end Furniture

section PS

variable (v)

variable {v}

section Step1

variable {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)} {F : LocalGL3 v → ℂ} {θ : (v.adicCompletion ℚ)ˣ →* ℂˣ} {k : ℤ}

end Step1

section Step2

variable {k c : ℤ}

variable {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)} {G : LocalGL3 v → ℂ} {θ : (v.adicCompletion ℚ)ˣ →* ℂˣ}

end Step2

section Assembly

variable {χ : Fin 3 → ((v.adicCompletion ℚ)ˣ →* ℂˣ)} {F : LocalGL3 v → ℂ} {θ : (v.adicCompletion ℚ)ˣ →* ℂˣ}
  {k c : ℤ}

end Assembly

end PS

end LanglandsTunnell.CubicInduction.JacquetVanishing
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell.CubicInduction.JacquetVanishing"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell.CubicInduction"
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell.CubicInduction.JacquetVanishing"

p2m_open "IsDedekindDomain NumberField LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_mem_span_rightTranslate_radicalP12_sub_of_forall_apply_mul_diagonal3.LanglandsTunnell.CubicInduction"

