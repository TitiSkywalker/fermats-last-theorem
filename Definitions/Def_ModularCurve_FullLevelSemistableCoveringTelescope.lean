module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace ModularCurve.FullLevel.SemistableCovering

open AlgebraicCurve IsLocalRing

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

variable {q : ℕ} [Fact q.Prime] {M' : ℕ} [NeZero M'] {A : ValuationSubring (AlgebraicClosure ℚ)}
variable {W : Finset (Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M'))}
variable (𝒞 : SemistableCovering q M' A W)

def sumFbar : CuspidalType.ProjLine q ⊕ ↥W → Type
  | .inl ℓ => 𝒞.FIg ℓ
  | .inr s => 𝒞.FSS s

instance instFieldSumFbar : ∀ j, Field (𝒞.sumFbar j)
  | .inl ℓ => 𝒞.instFieldIg ℓ
  | .inr s => 𝒞.instFieldSS s

instance instAlgebraSumFbar : ∀ j, Algebra (ResidueField A) (𝒞.sumFbar j)
  | .inl ℓ => 𝒞.instAlgebraIg ℓ
  | .inr s => 𝒞.instAlgebraSS s

def sumChart : ∀ j, ComponentChart A (fieldBar q M') (𝒞.sumFbar j)
  | .inl ℓ => 𝒞.CIg ℓ
  | .inr s => 𝒞.CSS s

def sumNode : ∀ j, CuspidalType.ProjLine q × ↥W → Place (ResidueField A) (𝒞.sumFbar j)
  | .inl ℓ => fun p => 𝒞.xs ℓ p.2
  | .inr s => fun p => 𝒞.xt p.1 s

instance instHasPrincipalDivisorsSumFbar : ∀ j, HasPrincipalDivisors (ResidueField A) (𝒞.sumFbar j)
  | .inl ℓ => 𝒞.hasPrincipalDivisors_Ig ℓ
  | .inr s => 𝒞.hasPrincipalDivisors_SS s

theorem isRational_sumFbar : ∀ j (x : Place (ResidueField A) (𝒞.sumFbar j)), x.IsRational
  | .inl ℓ, x => 𝒞.isRational_Ig ℓ x
  | .inr s, x => 𝒞.isRational_SS s x

@[simp] theorem sumChart_inl (ℓ : CuspidalType.ProjLine q) : 𝒞.sumChart (Sum.inl ℓ) = 𝒞.CIg ℓ := rfl
@[simp] theorem sumChart_inr (s : ↥W) : 𝒞.sumChart (Sum.inr s) = 𝒞.CSS s := rfl
@[simp] theorem sumNode_inl (ℓ : CuspidalType.ProjLine q) (p : CuspidalType.ProjLine q × ↥W) :
    𝒞.sumNode (Sum.inl ℓ) p = 𝒞.xs ℓ p.2 := rfl
@[simp] theorem sumNode_inr (s : ↥W) (p : CuspidalType.ProjLine q × ↥W) :
    𝒞.sumNode (Sum.inr s) p = 𝒞.xt p.1 s := rfl
abbrev teleN (_𝒞 : SemistableCovering q M' A W) : ℕ := Nat.card (CuspidalType.ProjLine q ⊕ ↥W)

abbrev teleM (_𝒞 : SemistableCovering q M' A W) : ℕ := Nat.card (CuspidalType.ProjLine q × ↥W)

def eIdx (𝒞 : SemistableCovering q M' A W) : CuspidalType.ProjLine q ⊕ ↥W ≃ Fin 𝒞.teleN := Finite.equivFin _

def eEdge (𝒞 : SemistableCovering q M' A W) : CuspidalType.ProjLine q × ↥W ≃ Fin 𝒞.teleM := Finite.equivFin _

def eIg (𝒞 : SemistableCovering q M' A W) (ℓ : CuspidalType.ProjLine q) : Fin 𝒞.teleN := 𝒞.eIdx (Sum.inl ℓ)

def eSS (𝒞 : SemistableCovering q M' A W) (s : ↥W) : Fin 𝒞.teleN := 𝒞.eIdx (Sum.inr s)

abbrev eAn (𝒞 : SemistableCovering q M' A W) : CuspidalType.ProjLine q × ↥W ≃ Fin 𝒞.teleM := 𝒞.eEdge

def teleFbar (i : Fin 𝒞.teleN) : Type := 𝒞.sumFbar (𝒞.eIdx.symm i)

instance instFieldTeleFbar (i : Fin 𝒞.teleN) : Field (𝒞.teleFbar i) := 𝒞.instFieldSumFbar _
instance instAlgebraTeleFbar (i : Fin 𝒞.teleN) : Algebra (ResidueField A) (𝒞.teleFbar i) := 𝒞.instAlgebraSumFbar _
instance instHasPrincipalDivisorsTeleFbar (i : Fin 𝒞.teleN) :
    HasPrincipalDivisors (ResidueField A) (𝒞.teleFbar i) := 𝒞.instHasPrincipalDivisorsSumFbar _

theorem isRational_teleFbar (i : Fin 𝒞.teleN) (x : Place (ResidueField A) (𝒞.teleFbar i)) : x.IsRational :=
  𝒞.isRational_sumFbar _ x

def teleChart (i : Fin 𝒞.teleN) : ComponentChart A (fieldBar q M') (𝒞.teleFbar i) := 𝒞.sumChart (𝒞.eIdx.symm i)

def teleAn (e : Fin 𝒞.teleM) : Annulus A (fieldBar q M') := 𝒞.An (𝒞.eEdge.symm e).1 (𝒞.eEdge.symm e).2

def teleAn' (e : Fin 𝒞.teleM) : Annulus A (fieldBar q M') := 𝒞.An' (𝒞.eEdge.symm e).1 (𝒞.eEdge.symm e).2

def teleWidth (π : A) (e : Fin 𝒞.teleM) : ℕ := by
  classical
  exact if h : ∃ w : ℕ, 1 ≤ w ∧ ∃ u : Aˣ, (𝒞.teleAn e).modulus = u * π ^ w then h.choose else 0

theorem teleWidth_spec (π : A) (e : Fin 𝒞.teleM) (h : ∃ w : ℕ, 1 ≤ w ∧ ∃ u : Aˣ, (𝒞.teleAn e).modulus = u * π ^ w) :
    1 ≤ 𝒞.teleWidth π e ∧ ∃ u : Aˣ, (𝒞.teleAn e).modulus = u * π ^ 𝒞.teleWidth π e := by
  classical
  have : 𝒞.teleWidth π e = h.choose := by unfold teleWidth; exact dif_pos h
  rw [this]; exact h.choose_spec

def teleSrc (e : Fin 𝒞.teleM) : Fin 𝒞.teleN := 𝒞.eIdx (Sum.inl (𝒞.eEdge.symm e).1)

def teleTgt (e : Fin 𝒞.teleM) : Fin 𝒞.teleN := 𝒞.eIdx (Sum.inr (𝒞.eEdge.symm e).2)

def teleXs (e : Fin 𝒞.teleM) : Place (ResidueField A) (𝒞.teleFbar (𝒞.teleSrc e)) :=
  𝒞.sumNode (𝒞.eIdx.symm (𝒞.eIdx (Sum.inl (𝒞.eEdge.symm e).1))) (𝒞.eEdge.symm e)

def teleXt (e : Fin 𝒞.teleM) : Place (ResidueField A) (𝒞.teleFbar (𝒞.teleTgt e)) :=
  𝒞.sumNode (𝒞.eIdx.symm (𝒞.eIdx (Sum.inr (𝒞.eEdge.symm e).2))) (𝒞.eEdge.symm e)

theorem teleChart_def (i : Fin 𝒞.teleN) : 𝒞.teleChart i = 𝒞.sumChart (𝒞.eIdx.symm i) := rfl
@[simp] theorem teleSrc_eEdge (ℓ : CuspidalType.ProjLine q) (s : ↥W) :
    𝒞.teleSrc (𝒞.eEdge (ℓ, s)) = 𝒞.eIdx (Sum.inl ℓ) := by simp [teleSrc]
@[simp] theorem teleTgt_eEdge (ℓ : CuspidalType.ProjLine q) (s : ↥W) :
    𝒞.teleTgt (𝒞.eEdge (ℓ, s)) = 𝒞.eIdx (Sum.inr s) := by simp [teleTgt]
@[simp] theorem teleAn_eEdge (ℓ : CuspidalType.ProjLine q) (s : ↥W) : 𝒞.teleAn (𝒞.eEdge (ℓ, s)) = 𝒞.An ℓ s := by
  simp [teleAn]
@[simp] theorem teleAn'_eEdge (ℓ : CuspidalType.ProjLine q) (s : ↥W) : 𝒞.teleAn' (𝒞.eEdge (ℓ, s)) = 𝒞.An' ℓ s := by
  simp [teleAn']
@[simp] theorem eIdx_symm_eIg (ℓ : CuspidalType.ProjLine q) : 𝒞.eIdx.symm (𝒞.eIg ℓ) = Sum.inl ℓ := by simp [eIg]
@[simp] theorem eIdx_symm_eSS (s : ↥W) : 𝒞.eIdx.symm (𝒞.eSS s) = Sum.inr s := by simp [eSS]
@[simp] theorem teleSrc_eAn (ℓ : CuspidalType.ProjLine q) (s : ↥W) : 𝒞.teleSrc (𝒞.eAn (ℓ, s)) = 𝒞.eIg ℓ :=
  𝒞.teleSrc_eEdge ℓ s
@[simp] theorem teleTgt_eAn (ℓ : CuspidalType.ProjLine q) (s : ↥W) : 𝒞.teleTgt (𝒞.eAn (ℓ, s)) = 𝒞.eSS s :=
  𝒞.teleTgt_eEdge ℓ s
theorem eIg_or_eSS (i : Fin 𝒞.teleN) : (∃ ℓ, i = 𝒞.eIg ℓ) ∨ ∃ s, i = 𝒞.eSS s := by
  rcases h : 𝒞.eIdx.symm i with ℓ | s
  · exact Or.inl ⟨ℓ, by rw [eIg, ← h, Equiv.apply_symm_apply]⟩
  · exact Or.inr ⟨s, by rw [eSS, ← h, Equiv.apply_symm_apply]⟩

theorem teleSrc_ne_teleTgt (e : Fin 𝒞.teleM) : 𝒞.teleSrc e ≠ 𝒞.teleTgt e := fun h =>
  Sum.inl_ne_inr (𝒞.eIdx.injective h)

theorem teleChart_eIdx_iff (P : ∀ j : CuspidalType.ProjLine q ⊕ ↥W, ComponentChart A (fieldBar q M') (𝒞.sumFbar j) → Prop)
    (j : CuspidalType.ProjLine q ⊕ ↥W) :
    P (𝒞.eIdx.symm (𝒞.eIdx j)) (𝒞.teleChart (𝒞.eIdx j)) ↔ P j (𝒞.sumChart j) := by
  rw [teleChart_def, Equiv.symm_apply_apply]

theorem teleChart_eIdx_dom (j : CuspidalType.ProjLine q ⊕ ↥W) : (𝒞.teleChart (𝒞.eIdx j)).dom = (𝒞.sumChart j).dom :=
  (𝒞.teleChart_eIdx_iff (fun _ C => C.dom = (𝒞.sumChart j).dom) j).2 rfl
theorem teleChart_eIg_dom (ℓ : CuspidalType.ProjLine q) : (𝒞.teleChart (𝒞.eIg ℓ)).dom = (𝒞.CIg ℓ).dom :=
  𝒞.teleChart_eIdx_dom _
theorem teleChart_eSS_dom (s : ↥W) : (𝒞.teleChart (𝒞.eSS s)).dom = (𝒞.CSS s).dom := 𝒞.teleChart_eIdx_dom _
theorem forall_teleChart_iff
    (Q : ∀ (F : Type) [Field F] [Algebra (ResidueField A) F], ComponentChart A (fieldBar q M') F → Prop) :
    (∀ i, Q (𝒞.teleFbar i) (𝒞.teleChart i)) ↔ (∀ ℓ, Q (𝒞.FIg ℓ) (𝒞.CIg ℓ)) ∧ ∀ s, Q (𝒞.FSS s) (𝒞.CSS s) := by
  constructor
  · intro h
    refine ⟨fun ℓ => ?_, fun s => ?_⟩
    · have := h (𝒞.eIg ℓ)
      exact (𝒞.teleChart_eIdx_iff (fun j C => Q (𝒞.sumFbar j) C) (Sum.inl ℓ)).1 this
    · have := h (𝒞.eSS s)
      exact (𝒞.teleChart_eIdx_iff (fun j C => Q (𝒞.sumFbar j) C) (Sum.inr s)).1 this
  · rintro ⟨hI, hS⟩ i
    show Q (𝒞.sumFbar (𝒞.eIdx.symm i)) (𝒞.sumChart (𝒞.eIdx.symm i))
    rcases 𝒞.eIdx.symm i with ℓ | s
    · exact hI ℓ
    · exact hS s

end ModularCurve.FullLevel.SemistableCovering

end
