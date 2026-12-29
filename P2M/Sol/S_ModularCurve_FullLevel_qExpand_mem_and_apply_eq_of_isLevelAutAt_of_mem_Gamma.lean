module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_FullLevelJacobian
public import Definitions.Def_ModularCurve_FullLevelLevelAutAt
public import Definitions.Def_ModularForm_HeckeOperator
public import Theorems.Thm_UpperHalfPlane_qCoeff_comp_heckeDiagMatrix_smul
public import Theorems.Thm_ModularCurve_coeffEmb_qExpand
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_qExpand_mem_and_apply_eq_of_isLevelAutAt_of_mem_Gamma

open scoped MatrixGroups ModularForm
open Matrix ModularCurve ModularCurve.FullLevel CongruenceSubgroup
open scoped Pointwise

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section

namespace W1xLE
variable (m : ℕ) [NeZero m]

abbrev Dr : GL (Fin 2) ℝ := ModularForm.heckeDiagMatrix m

@[scoped simp] theorem Dr_coe : ((Dr m : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) = !![(m : ℝ), 0; 0, 1] :=
  ModularForm.val_heckeDiagMatrix (NeZero.ne m)

@[scoped simp] theorem conjElemN_coe (γ : SL(2, ℤ)) : ((conjElemN m γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
    !![((γ 0 0 : ℤ) : ℝ), ((γ 0 1 : ℤ) : ℝ) / m; (m : ℝ) * ((γ 1 0 : ℤ) : ℝ), ((γ 1 1 : ℤ) : ℝ)] := rfl

variable {m}

section GH
variable (m : ℕ) [NeZero m] (M' : ℕ)

abbrev GH : Subgroup SL(2, ℤ) := CohCarrier.GammaH (m ^ 2 * M') (levelH m M')

abbrev Γ : Subgroup (GL (Fin 2) ℝ) := ((GH m M' : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

variable {m M'}

scoped instance GH_finiteIndex (m M' : ℕ) [NeZero m] [NeZero M'] : (GH m M').FiniteIndex :=
  Subgroup.finiteIndex_of_le (Gamma1_le_GammaH _ _)

end GH

section Pair

variable {q : ℕ} [NeZero q] {M' : ℕ} {ℓ : ℕ} [NeZero ℓ]

variable (hqM' : Nat.Coprime q M')
include hqM'

end Pair

section Stretch

open UpperHalfPlane Function

variable {Γ₁ Γ₂ : Subgroup SL(2, ℤ)} [Γ₁.FiniteIndex] {ℓ : ℕ} {k : ℤ}
variable (hle : (Γ₂ : Subgroup (GL (Fin 2) ℝ)) ≤
  ConjAct.toConjAct (ModularForm.heckeDiagMatrix ℓ)⁻¹ • (Γ₁ : Subgroup (GL (Fin 2) ℝ)))

private theorem _root_.W1xLE.periodic_comp_ofComplex (hT : ModularGroup.T ∈ Γ₁)
    (f : ModularForm (Γ₁ : Subgroup (GL (Fin 2) ℝ)) k) :
    Periodic ((⇑f : ℍ → ℂ) ∘ ofComplex) 1 := by
  have h1 : (1 : ℝ) ∈ (Γ₁ : Subgroup (GL (Fin 2) ℝ)).strictPeriods := by
    rw [Subgroup.strictPeriods_eq_zmultiples_one_of_T_mem hT]
    exact AddSubgroup.mem_zmultiples 1
  exact SlashInvariantFormClass.periodic_comp_ofComplex f h1

p2m_export "W1xLE" "periodic_comp_ofComplex"

def expandPS (ℓ : ℕ) (p : PowerSeries ℤ) : PowerSeries ℤ :=
  PowerSeries.mk fun n => if ℓ ∣ n then PowerSeries.coeff (n / ℓ) p else 0

@[scoped simp] theorem coeff_expandPS (ℓ : ℕ) (p : PowerSeries ℤ) (n : ℕ) :
    PowerSeries.coeff n (expandPS ℓ p) = if ℓ ∣ n then PowerSeries.coeff (n / ℓ) p else 0 :=
  PowerSeries.coeff_mk _ _

end Stretch

section Emb

open UpperHalfPlane HahnSeries

variable {L : Type} [Field L] [CharZero L]

abbrev ιC : LaurentSeries ℚ →+* LaurentSeries ℂ := coeffMap (algebraMap ℚ ℂ)

variable (ι₀ : L →+* ℂ)

abbrev ιB : LaurentSeries L →+* LaurentSeries ℂ := coeffMap ι₀

abbrev eq (m : ℕ) : ℂ := Complex.exp (2 * Real.pi * Complex.I / m)

variable {m : ℕ} [NeZero m]

end Emb

section Main

open UpperHalfPlane IntermediateField HahnSeries
open scoped ModularForm

variable {q : ℕ} [NeZero q] {M' : ℕ} {ℓ : ℕ} [NeZero ℓ] (hqM' : Nat.Coprime q M')
  {L : Type} [Field L] [CharZero L] (ξ : L) (ι₀ : L →+* ℂ) (hι₀ : ι₀ ξ = eq (q * ℓ))

abbrev KL (L : Type) [Field L] [CharZero L] (q ℓ M' : ℕ) : IntermediateField L (LaurentSeries L) :=
  laurentBaseChange L (xHFunctionField ((q * ℓ) ^ 2 * M') (levelH (q * ℓ) M'))

variable (q M' ℓ) in

def P (x : LaurentSeries L) : Prop :=
  qExpand L ℓ x ∈ KL L q ℓ M' ∧
    ∀ w : KL L q ℓ M', (w : LaurentSeries L) = qExpand L ℓ x →
      ∀ γ : SL(2, ℤ), γ ∈ Gamma q → γ ∈ Gamma0 M' →
        ∀ τ : KL L q ℓ M' ≃ₐ[L] KL L q ℓ M',
          IsLevelAutAt L (q * ℓ) ξ (q * ℓ) ((q * ℓ) ^ 2 * M') (levelH (q * ℓ) M') γ⁻¹ (KL L q ℓ M') τ →
            τ w = w

variable {ξ}

theorem P.mk' {x : LaurentSeries L} (hmem : qExpand L ℓ x ∈ KL L q ℓ M')
    (hfix : ∀ γ : SL(2, ℤ), γ ∈ Gamma q → γ ∈ Gamma0 M' →
        ∀ τ : KL L q ℓ M' ≃ₐ[L] KL L q ℓ M',
          IsLevelAutAt L (q * ℓ) ξ (q * ℓ) ((q * ℓ) ^ 2 * M') (levelH (q * ℓ) M') γ⁻¹ (KL L q ℓ M') τ →
            τ ⟨qExpand L ℓ x, hmem⟩ = ⟨qExpand L ℓ x, hmem⟩) :
    P q M' ℓ ξ x := by
  refine ⟨hmem, fun w hw γ hγ hγ0 τ hτ => ?_⟩
  have e : w = ⟨qExpand L ℓ x, hmem⟩ := Subtype.ext hw
  rw [e]
  exact hfix γ hγ hγ0 τ hτ

theorem P.mul {x y : LaurentSeries L} (hx : P q M' ℓ ξ x) (hy : P q M' ℓ ξ y) : P q M' ℓ ξ (x * y) := by
  have hmem : qExpand L ℓ (x * y) ∈ KL L q ℓ M' := by rw [map_mul]; exact mul_mem hx.1 hy.1
  refine P.mk' hmem fun γ hγ hγ0 τ hτ => ?_
  have e : (⟨qExpand L ℓ (x * y), hmem⟩ : KL L q ℓ M') = ⟨qExpand L ℓ x, hx.1⟩ * ⟨qExpand L ℓ y, hy.1⟩ :=
    Subtype.ext (by simp [map_mul])
  rw [e, map_mul, hx.2 _ rfl γ hγ hγ0 τ hτ, hy.2 _ rfl γ hγ hγ0 τ hτ]

section Gen

variable [NeZero M']
include hqM' hι₀

end Gen

end Main

end W1xLE
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_qExpand_mem_and_apply_eq_of_isLevelAutAt_of_mem_Gamma.W1xLE"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_qExpand_mem_and_apply_eq_of_isLevelAutAt_of_mem_Gamma.W1xLE"

