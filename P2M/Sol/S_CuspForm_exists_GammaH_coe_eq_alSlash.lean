module
public import Mathlib
public import Definitions.Def_CohCarrier_Level
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_ModularForm_AtkinLehnerDatum
public import Definitions.Def_CuspForm_HeckeOperatorFormsGammaH
public import Theorems.Thm_CuspForm_alSlash_alSlash_eq_pow_smul_diamondLinH
public import Theorems.Thm_CuspFormClass_isZeroAt_heckeU
public import Theorems.Thm_ModularForm_mdifferentiable_heckeU
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_exists_GammaH_coe_eq_alSlash

set_option autoImplicit false

noncomputable section

open Matrix CongruenceSubgroup
open scoped MatrixGroups ModularForm

namespace AlTrHk

variable {M p : ℕ} (W : ModularForm.AtkinLehnerDatum M p)

def repMat : Option (Fin p) → Matrix (Fin 2) (Fin 2) ℤ
  | none => W.mat
  | some j => !![1, (j : ℤ); 0, (p : ℤ)]

@[scoped simp] lemma repMat_none : repMat W none = W.mat := rfl

@[scoped simp] lemma repMat_some (j : Fin p) : repMat W (some j) = !![1, (j : ℤ); 0, (p : ℤ)] := rfl

theorem mat_mul_normalizes (α β c δ : ℤ)
    (hdet : α * δ - β * ((p : ℤ) * (W.R : ℤ) * c) = 1) :
    ∃ x y s t : ℤ, x * t - y * ((p : ℤ) * (W.R : ℤ) * s) = 1 ∧
      t = -((W.R : ℤ) * W.b) * (α + (p : ℤ) * c) + W.a * ((p : ℤ) * (W.R : ℤ) * β + (p : ℤ) * δ) ∧
      W.mat * !![α, β; (p : ℤ) * (W.R : ℤ) * c, δ]
        = !![x, y; (p : ℤ) * (W.R : ℤ) * s, t] * W.mat := by
  refine ⟨(p : ℤ) * W.a * α + W.b * ((p : ℤ) * (W.R : ℤ)) * c
        - (W.R : ℤ) * ((p : ℤ) * W.a * β + W.b * δ),
      -(W.a * α * W.b) - W.b ^ 2 * (W.R : ℤ) * c + (p : ℤ) * W.a ^ 2 * β + W.a * W.b * δ,
      α + (p : ℤ) * c - (W.R : ℤ) * β - δ,
      -((W.R : ℤ) * W.b) * (α + (p : ℤ) * c) + W.a * ((p : ℤ) * (W.R : ℤ) * β + (p : ℤ) * δ),
      ?_, rfl, ?_⟩
  · linear_combination ((p : ℤ) * W.a - (W.R : ℤ) * W.b) ^ 2 * hdet
      + ((p : ℤ) * W.a - (W.R : ℤ) * W.b + 1) * W.bezout
  · rw [ModularForm.AtkinLehnerDatum.mat, Matrix.mul_fin_two, Matrix.mul_fin_two]
    refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j
    · show (p : ℤ) * W.a * α + W.b * ((p : ℤ) * (W.R : ℤ) * c)
        = ((p : ℤ) * W.a * α + W.b * ((p : ℤ) * (W.R : ℤ)) * c
            - (W.R : ℤ) * ((p : ℤ) * W.a * β + W.b * δ)) * ((p : ℤ) * W.a)
          + (-(W.a * α * W.b) - W.b ^ 2 * (W.R : ℤ) * c + (p : ℤ) * W.a ^ 2 * β
              + W.a * W.b * δ) * ((p : ℤ) * (W.R : ℤ))
      linear_combination
        (-((W.R : ℤ) * W.b * c * (p : ℤ) + W.a * α * (p : ℤ))) * W.bezout
    · show (p : ℤ) * W.a * β + W.b * δ
        = ((p : ℤ) * W.a * α + W.b * ((p : ℤ) * (W.R : ℤ)) * c
            - (W.R : ℤ) * ((p : ℤ) * W.a * β + W.b * δ)) * W.b
          + (-(W.a * α * W.b) - W.b ^ 2 * (W.R : ℤ) * c + (p : ℤ) * W.a ^ 2 * β
              + W.a * W.b * δ) * (p : ℤ)
      linear_combination (-(W.a * β * (p : ℤ) + W.b * δ)) * W.bezout
    · show (p : ℤ) * (W.R : ℤ) * α + (p : ℤ) * ((p : ℤ) * (W.R : ℤ) * c)
        = (p : ℤ) * (W.R : ℤ) * (α + (p : ℤ) * c - (W.R : ℤ) * β - δ) * ((p : ℤ) * W.a)
          + (-((W.R : ℤ) * W.b) * (α + (p : ℤ) * c)
              + W.a * ((p : ℤ) * (W.R : ℤ) * β + (p : ℤ) * δ)) * ((p : ℤ) * (W.R : ℤ))
      linear_combination
        (-((W.R : ℤ) * α * (p : ℤ) + (W.R : ℤ) * c * (p : ℤ) ^ 2)) * W.bezout
    · show (p : ℤ) * (W.R : ℤ) * β + (p : ℤ) * δ
        = (p : ℤ) * (W.R : ℤ) * (α + (p : ℤ) * c - (W.R : ℤ) * β - δ) * W.b
          + (-((W.R : ℤ) * W.b) * (α + (p : ℤ) * c)
              + W.a * ((p : ℤ) * (W.R : ℤ) * β + (p : ℤ) * δ)) * (p : ℤ)
      linear_combination (-((W.R : ℤ) * β * (p : ℤ) + δ * (p : ℤ))) * W.bezout

lemma natCast_R_eq_zero : ((W.R : ℕ) : ZMod W.R) = 0 := ZMod.natCast_self W.R

lemma p_mul_a_eq_one : ((p : ℕ) : ZMod W.R) * ((W.a : ℤ) : ZMod W.R) = 1 := by
  have := congrArg (Int.cast : ℤ → ZMod W.R) W.bezout
  push_cast at this
  rw [ZMod.natCast_self, zero_mul, sub_zero] at this
  exact this

section GLtransfer

variable [NeZero M]

def repGL : Option (Fin p) → GL (Fin 2) ℝ
  | none => W.alGL
  | some j => ModularForm.heckeMatrix p (j : ℕ)

@[scoped simp] lemma repGL_none : repGL W none = W.alGL := rfl

@[scoped simp] lemma repGL_some (j : Fin p) : repGL W (some j) = ModularForm.heckeMatrix p (j : ℕ) := rfl

lemma mapGL_coe_eq (s : SL(2, ℤ)) :
    ((Matrix.SpecialLinearGroup.mapGL ℝ s : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ)
      = (s : Matrix (Fin 2) (Fin 2) ℤ).map (algebraMap ℤ ℝ) := rfl

lemma map_int_mul_eq (A P : Matrix (Fin 2) (Fin 2) ℤ) :
    (A * P).map (algebraMap ℤ ℝ) = A.map (algebraMap ℤ ℝ) * P.map (algebraMap ℤ ℝ) := by
  rw [← RingHom.mapMatrix_apply, ← RingHom.mapMatrix_apply, ← RingHom.mapMatrix_apply, map_mul]

lemma repGL_coe (hp : p ≠ 0) (i : Option (Fin p)) :
    (repGL W i : Matrix (Fin 2) (Fin 2) ℝ) = (repMat W i).map (algebraMap ℤ ℝ) := by
  cases i with
  | none => exact W.alGL_coe
  | some j =>
    rw [repGL_some, repMat_some, ModularForm.val_heckeMatrix hp]
    refine Matrix.ext fun x y => ?_
    fin_cases x <;> fin_cases y <;> simp

lemma repGL_cocycle_of_int (hp : p ≠ 0) {g δ : SL(2, ℤ)} {i i' : Option (Fin p)}
    (hint : repMat W i * (g : Matrix (Fin 2) (Fin 2) ℤ) = (δ : Matrix (Fin 2) (Fin 2) ℤ) * repMat W i') :
    repGL W i * Matrix.SpecialLinearGroup.mapGL ℝ g
      = Matrix.SpecialLinearGroup.mapGL ℝ δ * repGL W i' := by
  apply Units.ext
  rw [Units.val_mul, Units.val_mul]
  show (repGL W i : Matrix (Fin 2) (Fin 2) ℝ) *
      ((Matrix.SpecialLinearGroup.mapGL ℝ g : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ)
    = ((Matrix.SpecialLinearGroup.mapGL ℝ δ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) *
      (repGL W i' : Matrix (Fin 2) (Fin 2) ℝ)
  rw [repGL_coe W hp, repGL_coe W hp, mapGL_coe_eq, mapGL_coe_eq, ← map_int_mul_eq,
    ← map_int_mul_eq, hint]

end GLtransfer

lemma mem_GammaH_of_congr (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u = 1 → u ∈ H)
    {δ : SL(2, ℤ)} (hδ : δ ∈ Gamma0 M)
    {u : (ZMod M)ˣ} (hu : u ∈ H)
    (hcongr : (((δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod W.R)
      = (ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u : ZMod W.R)) :
    δ ∈ CohCarrier.GammaH M H := by
  rw [CohCarrier.mem_GammaH_iff]
  refine ⟨hδ, ?_⟩
  set v : (ZMod M)ˣ := CohCarrier.gamma0Units M ⟨δ, hδ⟩ with hv
  have hmap : ZMod.unitsMap (Dvd.intro_left p W.hM.symm) v
      = ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u := by
    ext
    rw [← hcongr, ZMod.unitsMap_val, hv, CohCarrier.val_gamma0Units]
    show (((((δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod M)).cast : ZMod W.R) = _
    rw [ZMod.cast_intCast (Dvd.intro_left p W.hM.symm)]
  have hker : v * u⁻¹ ∈ H := hHp _ (by rw [map_mul, map_inv, hmap, mul_inv_cancel])
  simpa using H.mul_mem hker hu

end AlTrHk
p2m_reactivate "P2MW.S_CuspForm_exists_GammaH_coe_eq_alSlash.AlTrHk"

end
p2m_reactivate "P2MW.S_CuspForm_exists_GammaH_coe_eq_alSlash.AlTrHk"

noncomputable section

namespace AlTrHk2

open Matrix CongruenceSubgroup AlTrHk
open scoped MatrixGroups ModularForm

variable {M p : ℕ} [NeZero M] (W : ModularForm.AtkinLehnerDatum M p)

omit [NeZero M] in

theorem Gamma1_le_GammaH (H : Subgroup (ZMod M)ˣ) : Gamma1 M ≤ CohCarrier.GammaH M H := by
  intro A hA
  rw [Gamma1_mem] at hA
  obtain ⟨h00, h11, h10⟩ := hA
  have hA0 : A ∈ Gamma0 M := Gamma0_mem.mpr h10
  refine CohCarrier.mem_GammaH_iff.mpr ⟨hA0, ?_⟩
  have : CohCarrier.gamma0Units M ⟨A, hA0⟩ = 1 := by
    apply Units.ext
    rw [CohCarrier.val_gamma0Units, Units.val_one]
    exact h11
  rw [this]; exact one_mem H

scoped instance finiteIndex_GammaH (H : Subgroup (ZMod M)ˣ) : (CohCarrier.GammaH M H).FiniteIndex :=
  Subgroup.finiteIndex_of_le (Gamma1_le_GammaH H)

theorem exists_alGL_mul_eq (hp : p.Prime) (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u = 1 → u ∈ H)
    {g : SL(2, ℤ)} (hg : g ∈ CohCarrier.GammaH M H) :
    ∃ δ : SL(2, ℤ), δ ∈ CohCarrier.GammaH M H ∧
      W.alGL * Matrix.SpecialLinearGroup.mapGL ℝ g = Matrix.SpecialLinearGroup.mapGL ℝ δ * W.alGL := by
  obtain ⟨hg0, hgu⟩ := CohCarrier.mem_GammaH_iff.mp hg
  have hdetG : (g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * (g : Matrix (Fin 2) (Fin 2) ℤ) 1 1 -
      (g : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 1 := by
    have := g.det_coe
    rwa [Matrix.det_fin_two] at this
  have hMc : (M : ℤ) ∣ (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 := by
    have := Gamma0_mem.mp hg0
    rwa [← ZMod.intCast_zmod_eq_zero_iff_dvd]
  obtain ⟨c', hc'⟩ := hMc
  set α : ℤ := (g : Matrix (Fin 2) (Fin 2) ℤ) 0 0 with hα
  set β : ℤ := (g : Matrix (Fin 2) (Fin 2) ℤ) 0 1 with hβ
  set d : ℤ := (g : Matrix (Fin 2) (Fin 2) ℤ) 1 1 with hd
  have hgmat : (g : Matrix (Fin 2) (Fin 2) ℤ) = !![α, β; (p : ℤ) * (W.R : ℤ) * c', d] := by
    rw [show (p : ℤ) * (W.R : ℤ) * c' = (M : ℤ) * c' by rw [W.hM_int], ← hc', hα, hβ, hd]
    exact Matrix.eta_fin_two _
  have hdet' : α * d - β * ((p : ℤ) * (W.R : ℤ) * c') = 1 := by
    rw [show (p : ℤ) * (W.R : ℤ) * c' = (M : ℤ) * c' by rw [W.hM_int], ← hc']
    linear_combination hdetG
  obtain ⟨x, y, s, t, hdet1, ht, hmat⟩ := mat_mul_normalizes W α β c' d hdet'
  have hdetδ : Matrix.det !![x, y; (p : ℤ) * (W.R : ℤ) * s, t] = 1 := by
    rw [Matrix.det_fin_two_of]; linear_combination hdet1
  set δ : SL(2, ℤ) := ⟨!![x, y; (p : ℤ) * (W.R : ℤ) * s, t], hdetδ⟩ with hδdef
  have hδ10 : (δ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = (p : ℤ) * (W.R : ℤ) * s := by
    rw [hδdef]; rfl
  have hδ11 : (δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 = t := by
    rw [hδdef]; rfl
  have hδ0 : δ ∈ Gamma0 M := by
    rw [Gamma0_mem, hδ10, ← W.hM_int]
    push_cast
    simp
  have hδH : δ ∈ CohCarrier.GammaH M H := by
    refine mem_GammaH_of_congr W H hHp hδ0 hgu ?_
    show ((t : ℤ) : ZMod W.R) = (ZMod.unitsMap (Dvd.intro_left p W.hM.symm) (CohCarrier.gamma0Units M ⟨g, hg0⟩) : ZMod W.R)
    rw [ZMod.unitsMap, Units.coe_map]
    show _ = ZMod.castHom (Dvd.intro_left p W.hM.symm) (ZMod W.R) ((CohCarrier.gamma0Units M ⟨g, hg0⟩ : ZMod M))
    rw [CohCarrier.val_gamma0Units]
    show (((δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod W.R)
      = ZMod.castHom (Dvd.intro_left p W.hM.symm) (ZMod W.R) ((( (g : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod M))
    rw [map_intCast, ← hd, hδ11, ht]
    push_cast
    rw [natCast_R_eq_zero W]
    linear_combination ((d : ℤ) : ZMod W.R) * p_mul_a_eq_one W
  refine ⟨δ, hδH, ?_⟩
  refine repGL_cocycle_of_int W hp.ne_zero (i := none) (i' := none) ?_
  show W.mat * (g : Matrix (Fin 2) (Fin 2) ℤ) = (δ : Matrix (Fin 2) (Fin 2) ℤ) * W.mat
  rw [hgmat, hδdef]
  exact hmat

theorem alSlash_slash_eq_self (hp : p.Prime) (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u = 1 → u ∈ H)
    (k : ℤ) {f : UpperHalfPlane → ℂ}
    (hf : ∀ γ ∈ (CohCarrier.GammaH M H : Subgroup (GL (Fin 2) ℝ)), f ∣[k] γ = f)
    (γ : GL (Fin 2) ℝ) (hγ : γ ∈ (CohCarrier.GammaH M H : Subgroup (GL (Fin 2) ℝ))) :
    (ModularForm.alSlash W k f) ∣[k] γ = ModularForm.alSlash W k f := by
  obtain ⟨g, hg, rfl⟩ := Subgroup.mem_map.mp hγ
  obtain ⟨δ, hδ, hWg⟩ := exists_alGL_mul_eq W hp H hHp hg
  rw [ModularForm.alSlash_def, ← SlashAction.slash_mul]
  show f ∣[k] (W.alGL * Matrix.SpecialLinearGroup.mapGL ℝ g) = f ∣[k] W.alGL
  rw [hWg, SlashAction.slash_mul, hf _ (Subgroup.mem_map.mpr ⟨δ, hδ, rfl⟩)]

def alSlashCusp (hp : p.Prime) (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u = 1 → u ∈ H)
    (k : ℤ) (F : CuspForm (CohCarrier.GammaH M H) k) : CuspForm (CohCarrier.GammaH M H) k where
  toFun := ModularForm.alSlash W k ⇑F
  slash_action_eq' γ hγ := alSlash_slash_eq_self W hp H hHp k
    (fun γ hγ => SlashInvariantFormClass.slash_action_eq F γ hγ) γ hγ
  holo' := (CuspFormClass.holo F).slash k W.alGL
  zero_at_cusps' hc := by
    show OnePoint.IsZeroAt _ (⇑F ∣[k] W.alGL) k
    rw [← W.alGLQ_map_castHom]
    exact CuspFormClass.isZeroAt_slash_ratCast F W.alGLQ hc

@[scoped simp] theorem coe_alSlashCusp (hp : p.Prime) (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u = 1 → u ∈ H)
    (k : ℤ) (F : CuspForm (CohCarrier.GammaH M H) k) :
    ⇑(alSlashCusp W hp H hHp k F) = ModularForm.alSlash W k ⇑F := rfl

end AlTrHk2
p2m_reactivate "P2MW.S_CuspForm_exists_GammaH_coe_eq_alSlash.AlTrHk P2MW.S_CuspForm_exists_GammaH_coe_eq_alSlash.AlTrHk2"

end
p2m_reactivate "P2MW.S_CuspForm_exists_GammaH_coe_eq_alSlash.AlTrHk P2MW.S_CuspForm_exists_GammaH_coe_eq_alSlash.AlTrHk2"

theorem solution
    {M p : ℕ} [NeZero M] (hp : p.Prime) (W : ModularForm.AtkinLehnerDatum M p)
    (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u = 1 → u ∈ H)
    (k : ℤ) (F : CuspForm (CohCarrier.GammaH M H) k) :
    ∃ X : CuspForm (CohCarrier.GammaH M H) k, ⇑X = ModularForm.alSlash W k ⇑F :=
  ⟨AlTrHk2.alSlashCusp W hp H hHp k F, rfl⟩
