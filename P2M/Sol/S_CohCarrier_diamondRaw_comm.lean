module
public import Definitions.Def_CohCarrier_Lower
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Group
public import Mathlib.Data.Nat.Prime.Int
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CohCarrier_diamondRaw_comm

set_option autoImplicit false
attribute [local instance] Subgroup.fintypeQuotientOfFiniteIndex

namespace IharaSolRQ

open CohCarrier

variable {Γ : Type} [Group Γ] (S : Subgroup Γ)

open scoped MatrixGroups

end IharaSolRQ

open Matrix CongruenceSubgroup Matrix.SpecialLinearGroup

namespace IharaSolComm

variable {G : Type*} [Group G] {Γ : Type*} [Group Γ] (ι : Γ →* G)

structure HeckeFamily where

  K : Type
  [instFintype : Fintype K]

  δ : K → G

  act : K → Γ → K

  η : K → Γ → Γ
  transport : ∀ (k : K) (γ : Γ), δ k * ι γ = ι (η k γ) * δ (act k γ)
  act_one : ∀ k : K, act k 1 = k
  act_mul : ∀ (k : K) (γ γ' : Γ), act k (γ * γ') = act (act k γ) γ'
  η_mul : ∀ (k : K) (γ γ' : Γ), η k (γ * γ') = η k γ * η (act k γ) γ'

attribute [scoped instance] HeckeFamily.instFintype

namespace HeckeFamily

variable {ι}
variable (D : HeckeFamily ι)

theorem η_one (k : D.K) : D.η k 1 = 1 := by
  have h := D.η_mul k 1 1
  rw [mul_one, D.act_one] at h
  exact left_eq_mul.mp h

def actEquiv (γ : Γ) : D.K ≃ D.K where
  toFun k := D.act k γ
  invFun k := D.act k γ⁻¹
  left_inv k := by show D.act (D.act k γ) γ⁻¹ = k; rw [← D.act_mul, mul_inv_cancel, D.act_one]
  right_inv k := by show D.act (D.act k γ⁻¹) γ = k; rw [← D.act_mul, inv_mul_cancel, D.act_one]

@[scoped simp] theorem actEquiv_apply (γ : Γ) (k : D.K) : D.actEquiv γ k = D.act k γ := rfl

section Operator

variable (A : Type*) [AddCommGroup A]

noncomputable def T (F : Additive Γ →+ A) : Additive Γ →+ A where
  toFun g := ∑ k : D.K, F (Additive.ofMul (D.η k g.toMul))
  map_zero' := by simp [η_one]
  map_add' g g' := by
    have hmul : (g + g').toMul = g.toMul * g'.toMul := rfl
    simp only [hmul, D.η_mul, ofMul_mul, map_add, Finset.sum_add_distrib]
    congr 1
    exact Fintype.sum_equiv (D.actEquiv (g.toMul)) _ _ fun k => rfl

end Operator

def Distinct : Prop := ∀ k k' : D.K, D.δ k * (D.δ k')⁻¹ ∈ ι.range → k = k'

def comp (D D' : HeckeFamily ι) : HeckeFamily ι where
  K := D.K × D'.K
  δ p := D'.δ p.2 * D.δ p.1
  act p γ := (D.act p.1 γ, D'.act p.2 (D.η p.1 γ))
  η p γ := D'.η p.2 (D.η p.1 γ)
  transport p γ := by
    show D'.δ p.2 * D.δ p.1 * ι γ = ι (D'.η p.2 (D.η p.1 γ)) * (D'.δ (D'.act p.2 (D.η p.1 γ)) * D.δ (D.act p.1 γ))
    rw [mul_assoc, D.transport, ← mul_assoc, D'.transport, mul_assoc]
  act_one p := by
    show (D.act p.1 1, D'.act p.2 (D.η p.1 1)) = p
    rw [D.η_one, D.act_one, D'.act_one]
  act_mul p γ γ' := by
    show (D.act p.1 (γ * γ'), D'.act p.2 (D.η p.1 (γ * γ'))) =
      (D.act (D.act p.1 γ) γ', D'.act (D'.act p.2 (D.η p.1 γ)) (D.η (D.act p.1 γ) γ'))
    rw [D.act_mul, D.η_mul, D'.act_mul]
  η_mul p γ γ' := by
    show D'.η p.2 (D.η p.1 (γ * γ')) =
      D'.η p.2 (D.η p.1 γ) * D'.η (D'.act p.2 (D.η p.1 γ)) (D.η (D.act p.1 γ) γ')
    rw [D.η_mul, D'.η_mul]

section RepIndep

variable {D}
variable (hι : Function.Injective ι) {D₂ : HeckeFamily ι} (hD₂ : D₂.Distinct) (π : D.K ≃ D₂.K) (ε : D.K → Γ)
  (hε : ∀ k : D.K, D₂.δ (π k) = ι (ε k) * D.δ k)

end RepIndep

end HeckeFamily
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily"

end IharaSolComm
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

namespace IharaSolComm

open scoped MatrixGroups

section DockHeckeT

def ιQ : SL(2, ℤ) →* GL (Fin 2) ℚ :=
  Matrix.SpecialLinearGroup.toGL.comp (Matrix.SpecialLinearGroup.map (Int.castRingHom ℚ))

@[scoped simp] theorem ιQ_coe_apply (g : SL(2, ℤ)) (i j : Fin 2) :
    ((ιQ g : GL (Fin 2) ℚ) : Matrix (Fin 2) (Fin 2) ℚ) i j = ((g i j : ℤ) : ℚ) := rfl

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ) (ℓ : ℕ) [NeZero ℓ]

def ιΓ : ↥(CohCarrier.GammaH M H) →* GL (Fin 2) ℚ := ιQ.comp (CohCarrier.GammaH M H).subtype

omit [NeZero ℓ] in
@[scoped simp] theorem ιΓ_coe_apply (γ : ↥(CohCarrier.GammaH M H)) (i j : Fin 2) :
    ((ιΓ M H γ : GL (Fin 2) ℚ) : Matrix (Fin 2) (Fin 2) ℚ) i j = (((γ : SL(2, ℤ)) i j : ℤ) : ℚ) := rfl

def alpha : GL (Fin 2) ℚ where
  val := !![1, 0; 0, (ℓ : ℚ)]
  inv := !![1, 0; 0, (ℓ : ℚ)⁻¹]
  val_inv := by
    have hℓ : (ℓ : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne ℓ)
    rw [Matrix.mul_fin_two, Matrix.one_fin_two]
    simp [hℓ]
  inv_val := by
    have hℓ : (ℓ : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne ℓ)
    rw [Matrix.mul_fin_two, Matrix.one_fin_two]
    simp [hℓ]

@[scoped simp] theorem alpha_coe : ((alpha ℓ : GL (Fin 2) ℚ) : Matrix (Fin 2) (Fin 2) ℚ) = !![1, 0; 0, (ℓ : ℚ)] := rfl

attribute [local instance] Subgroup.fintypeQuotientOfFiniteIndex

end DockHeckeT
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

section CC3

def αZ (n : ℕ) : Matrix (Fin 2) (Fin 2) ℤ := !![1, 0; 0, (n : ℤ)]

@[scoped simp] theorem αZ_00 (n : ℕ) : αZ n 0 0 = 1 := rfl
@[scoped simp] theorem αZ_01 (n : ℕ) : αZ n 0 1 = 0 := rfl
@[scoped simp] theorem αZ_10 (n : ℕ) : αZ n 1 0 = 0 := rfl
@[scoped simp] theorem αZ_11 (n : ℕ) : αZ n 1 1 = (n : ℤ) := rfl

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ) (ℓ ℓ' : ℕ) [NeZero ℓ] [NeZero ℓ']

end CC3
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

namespace HeckeFamily

end HeckeFamily
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

section Diamond

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ)

theorem diamondRaw_congr (σ σ' : Gamma0 M) (h : (σ' : SL(2, ℤ)) * (σ : SL(2, ℤ))⁻¹ ∈ CohCarrier.GammaH M H)
    (V : Type) [AddCommGroup V] (F : Additive ↥(CohCarrier.GammaH M H) →+ V) :
    CohCarrier.diamondRaw M H V σ' F = CohCarrier.diamondRaw M H V σ F := by
  refine AddMonoidHom.ext fun g => ?_
  have key : CohCarrier.conjHom M H σ' g.toMul =
      (⟨_, h⟩ : ↥(CohCarrier.GammaH M H)) * CohCarrier.conjHom M H σ g.toMul * (⟨_, h⟩ : ↥(CohCarrier.GammaH M H))⁻¹ := by
    apply Subtype.ext
    show (σ' : SL(2, ℤ)) * (g.toMul : SL(2, ℤ)) * (σ' : SL(2, ℤ))⁻¹ =
      (σ' : SL(2, ℤ)) * (σ : SL(2, ℤ))⁻¹ * ((σ : SL(2, ℤ)) * (g.toMul : SL(2, ℤ)) * (σ : SL(2, ℤ))⁻¹) *
        ((σ' : SL(2, ℤ)) * (σ : SL(2, ℤ))⁻¹)⁻¹
    group
  show F (Additive.ofMul (CohCarrier.conjHom M H σ' g.toMul)) = F (Additive.ofMul (CohCarrier.conjHom M H σ g.toMul))
  rw [key, ofMul_mul, ofMul_mul, ofMul_inv, map_add, map_add, map_neg]
  abel

variable (ℓ : ℕ) [NeZero ℓ]

omit [NeZero ℓ] in
theorem dvd_of_dvd_mulLevel (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) :
    (ℓ : ℤ) ∣ (σ : SL(2, ℤ)) 1 0 :=
  dvd_trans (Int.natCast_dvd_natCast.mpr (dvd_mul_right ℓ M)) hσ

def sigmaLow (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) : Gamma0 M :=
  ⟨CohCarrier.conjLowerMat ℓ (σ : SL(2, ℤ)) (dvd_of_dvd_mulLevel M ℓ σ hσ), by
    obtain ⟨t, ht⟩ := hσ
    have hq : (σ : SL(2, ℤ)) 1 0 / (ℓ : ℤ) = (M : ℤ) * t := by
      rw [ht, Nat.cast_mul, mul_assoc, Int.mul_ediv_cancel_left _ (Int.natCast_ne_zero.mpr (NeZero.ne ℓ))]
    rw [Gamma0_mem]
    simp [CohCarrier.conjLowerMat, hq]⟩

@[scoped simp] theorem sigmaLow_coe (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) :
    ((sigmaLow M ℓ σ hσ : Gamma0 M) : SL(2, ℤ)) = CohCarrier.conjLowerMat ℓ (σ : SL(2, ℤ)) (dvd_of_dvd_mulLevel M ℓ σ hσ) :=
  rfl

theorem gamma0Units_sigmaLow (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) :
    CohCarrier.gamma0Units M (sigmaLow M ℓ σ hσ) = CohCarrier.gamma0Units M σ := by
  apply Units.ext
  simp [Gamma0Map, sigmaLow, CohCarrier.conjLowerMat]

def gDiaSL (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) (t : ↥(CohCarrier.GammaH M H)) : SL(2, ℤ) :=
  ((sigmaLow M ℓ σ hσ : Gamma0 M) : SL(2, ℤ)) * (t : SL(2, ℤ)) * ((σ : SL(2, ℤ)))⁻¹

theorem gDiaSL_mem_Gamma0 (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) (t : ↥(CohCarrier.GammaH M H)) :
    gDiaSL M H ℓ σ hσ t ∈ Gamma0 M :=
  Subgroup.mul_mem _ (Subgroup.mul_mem _ (sigmaLow M ℓ σ hσ).2 (CohCarrier.GammaH_le_Gamma0 H t.2))
    (Subgroup.inv_mem _ σ.2)

theorem gDiaSL_mem (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) (t : ↥(CohCarrier.GammaH M H)) :
    gDiaSL M H ℓ σ hσ t ∈ CohCarrier.GammaH M H := by
  obtain ⟨ht0, ht⟩ := CohCarrier.mem_GammaH_iff.mp t.2
  refine CohCarrier.mem_GammaH_iff.mpr ⟨gDiaSL_mem_Gamma0 M H ℓ σ hσ t, ?_⟩
  have e : (⟨gDiaSL M H ℓ σ hσ t, gDiaSL_mem_Gamma0 M H ℓ σ hσ t⟩ : Gamma0 M) =
      sigmaLow M ℓ σ hσ * ⟨(t : SL(2, ℤ)), ht0⟩ * σ⁻¹ :=
    Subtype.ext rfl
  rw [e, map_mul, map_mul, map_inv, gamma0Units_sigmaLow, mul_comm (CohCarrier.gamma0Units M σ) _, mul_inv_cancel_right]
  exact ht

def gDia (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) (t : ↥(CohCarrier.GammaH M H)) :
    ↥(CohCarrier.GammaH M H) :=
  ⟨gDiaSL M H ℓ σ hσ t, gDiaSL_mem M H ℓ σ hσ t⟩

@[scoped simp] theorem gDia_coe (σ : Gamma0 M) (hσ : ((ℓ * M : ℕ) : ℤ) ∣ (σ : SL(2, ℤ)) 1 0) (t : ↥(CohCarrier.GammaH M H)) :
    ((gDia M H ℓ σ hσ t : ↥(CohCarrier.GammaH M H)) : SL(2, ℤ)) =
      ((sigmaLow M ℓ σ hσ : Gamma0 M) : SL(2, ℤ)) * (t : SL(2, ℤ)) * (σ : SL(2, ℤ))⁻¹ :=
  rfl

attribute [local instance] Subgroup.fintypeQuotientOfFiniteIndex

end Diamond
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

section CC3b

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ) (ℓ ℓ' : ℕ) [NeZero ℓ] [NeZero ℓ']

attribute [local instance] Subgroup.fintypeQuotientOfFiniteIndex

end CC3b
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

section CC3bPrime

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ) (ℓ ℓ' : ℕ) [NeZero ℓ] [NeZero ℓ']

def pMat (x w : ℤ) : SL(2, ℤ) :=
  ⟨!![1, x; w, w * x + 1], by rw [Matrix.det_fin_two_of]; ring⟩

@[scoped simp] theorem pMat_00 (x w : ℤ) : (pMat x w : SL(2, ℤ)) 0 0 = 1 := rfl
@[scoped simp] theorem pMat_01 (x w : ℤ) : (pMat x w : SL(2, ℤ)) 0 1 = x := rfl
@[scoped simp] theorem pMat_10 (x w : ℤ) : (pMat x w : SL(2, ℤ)) 1 0 = w := rfl
@[scoped simp] theorem pMat_11 (x w : ℤ) : (pMat x w : SL(2, ℤ)) 1 1 = w * x + 1 := rfl

def zMat (A B e f : ℤ) (l : ℤ) (h : A * f - l * B * e = 1) : SL(2, ℤ) :=
  ⟨!![A, l * B; e, f], by rw [Matrix.det_fin_two_of]; exact h⟩

@[scoped simp] theorem zMat_00 (A B e f l : ℤ) (h) : (zMat A B e f l h : SL(2, ℤ)) 0 0 = A := rfl
@[scoped simp] theorem zMat_01 (A B e f l : ℤ) (h) : (zMat A B e f l h : SL(2, ℤ)) 0 1 = l * B := rfl
@[scoped simp] theorem zMat_10 (A B e f l : ℤ) (h) : (zMat A B e f l h : SL(2, ℤ)) 1 0 = e := rfl
@[scoped simp] theorem zMat_11 (A B e f l : ℤ) (h) : (zMat A B e f l h : SL(2, ℤ)) 1 1 = f := rfl

end CC3bPrime
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

section DiamondDiamond

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ)

theorem diamondRaw_diamondRaw (σ σ' : Gamma0 M) (V : Type) [AddCommGroup V]
    (F : Additive ↥(CohCarrier.GammaH M H) →+ V) :
    CohCarrier.diamondRaw M H V σ (CohCarrier.diamondRaw M H V σ' F) = CohCarrier.diamondRaw M H V (σ' * σ) F := by
  refine AddMonoidHom.ext fun g => ?_
  show F (Additive.ofMul (CohCarrier.conjHom M H σ' (CohCarrier.conjHom M H σ g.toMul))) =
    F (Additive.ofMul (CohCarrier.conjHom M H (σ' * σ) g.toMul))
  congr 2
  apply Subtype.ext
  show (σ' : SL(2, ℤ)) * ((σ : SL(2, ℤ)) * (g.toMul : SL(2, ℤ)) * (σ : SL(2, ℤ))⁻¹) * (σ' : SL(2, ℤ))⁻¹ =
    ((σ' * σ : Gamma0 M) : SL(2, ℤ)) * (g.toMul : SL(2, ℤ)) * ((σ' * σ : Gamma0 M) : SL(2, ℤ))⁻¹
  rw [Subgroup.coe_mul]
  group

theorem commutator_mem_GammaH (σ σ' : Gamma0 M) :
    ((σ * σ' : Gamma0 M) : SL(2, ℤ)) * ((σ' * σ : Gamma0 M) : SL(2, ℤ))⁻¹ ∈ CohCarrier.GammaH M H := by
  refine CohCarrier.mem_GammaH_iff.mpr ⟨(σ * σ' * (σ' * σ)⁻¹).2, ?_⟩
  have e : CohCarrier.gamma0Units M ⟨((σ * σ' : Gamma0 M) : SL(2, ℤ)) * ((σ' * σ : Gamma0 M) : SL(2, ℤ))⁻¹,
      (σ * σ' * (σ' * σ)⁻¹).2⟩ = CohCarrier.gamma0Units M (σ * σ' * (σ' * σ)⁻¹) := rfl
  rw [e, map_mul, map_inv, map_mul, map_mul, mul_comm (CohCarrier.gamma0Units M σ') (CohCarrier.gamma0Units M σ),
    mul_inv_cancel]
  exact H.one_mem

theorem twoDiamonds_impl (σ σ' : Gamma0 M) (V : Type) [AddCommGroup V] (F : Additive ↥(CohCarrier.GammaH M H) →+ V) :
    CohCarrier.diamondRaw M H V σ (CohCarrier.diamondRaw M H V σ' F) =
      CohCarrier.diamondRaw M H V σ' (CohCarrier.diamondRaw M H V σ F) := by
  rw [diamondRaw_diamondRaw, diamondRaw_diamondRaw]
  exact diamondRaw_congr M H (σ * σ') (σ' * σ) (commutator_mem_GammaH M H σ' σ) V F

end DiamondDiamond
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

end IharaSolComm
p2m_reactivate "P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm.HeckeFamily P2MW.S_CohCarrier_diamondRaw_comm.IharaSolComm"

open CohCarrier in
theorem solution (M : ℕ) (H : Subgroup (ZMod M)ˣ) (σ σ' : CongruenceSubgroup.Gamma0 M)
    {V : Type} [AddCommGroup V] (F : H1 M H V) :
    diamondRaw M H V σ (diamondRaw M H V σ' F) = diamondRaw M H V σ' (diamondRaw M H V σ F) :=
  IharaSolComm.twoDiamonds_impl M H σ σ' V F

