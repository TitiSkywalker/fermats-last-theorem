module
public import Definitions.Def_CuspForm_HeckeAlgebra
public import Definitions.Def_CuspForm_IntegralStructure
public import Definitions.Def_CuspForm_LevelLoweringTrace
public import Definitions.Def_CuspForm_AtkinLehnerOperator
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace CuspForm

open ModularForm

variable {M q : ℕ} [NeZero M] (A : AtkinLehnerDatum M q) (hq : q.Prime)

def newLattice : Submodule ℤ (CuspForm (CongruenceSubgroup.Gamma0 M) 2) where
  carrier := {f | ∀ t ∈ heckeAlgebra M 2 {ℓ | ℓ ∣ M},
    t f ∈ intLattice M 2 ∧ traceLin A hq (t f) = 0 ∧ traceLin A hq (atkinLehnerLin A 2 (t f)) = 0}
  zero_mem' t _ := by
    rw [map_zero]
    exact ⟨Submodule.zero_mem _, by rw [map_zero], by rw [map_zero, map_zero]⟩
  add_mem' {f g} hf hg t ht := by
    obtain ⟨hf₁, hf₂, hf₃⟩ := hf t ht
    obtain ⟨hg₁, hg₂, hg₃⟩ := hg t ht
    rw [map_add]
    exact ⟨Submodule.add_mem _ hf₁ hg₁, by rw [map_add, hf₂, hg₂, add_zero],
      by rw [map_add, map_add, hf₃, hg₃, add_zero]⟩
  smul_mem' c {f} hf t ht := by
    obtain ⟨hf₁, hf₂, hf₃⟩ := hf t ht
    rw [map_zsmul]
    exact ⟨Submodule.smul_mem _ c hf₁, by rw [map_zsmul, hf₂, smul_zero],
      by rw [map_zsmul, map_zsmul, hf₃, smul_zero]⟩

variable {A hq}

theorem apply_mem_newLattice {t : Module.End ℂ (CuspForm (CongruenceSubgroup.Gamma0 M) 2)}
    (ht : t ∈ heckeAlgebra M 2 {ℓ | ℓ ∣ M}) {f : CuspForm (CongruenceSubgroup.Gamma0 M) 2}
    (hf : f ∈ newLattice A hq) : t f ∈ newLattice A hq :=
  fun s hs => hf (s * t) (Subalgebra.mul_mem _ hs ht)

variable (A hq) in

def newLatticeEnd : heckeAlgebra M 2 {ℓ | ℓ ∣ M} →+* Module.End ℤ (newLattice A hq) where
  toFun t := ((t : Module.End ℂ (CuspForm (CongruenceSubgroup.Gamma0 M) 2)).restrictScalars ℤ).restrict
    fun _ hf => apply_mem_newLattice t.2 hf
  map_one' := LinearMap.ext fun _ => Subtype.ext rfl
  map_mul' _ _ := LinearMap.ext fun _ => Subtype.ext rfl
  map_zero' := LinearMap.ext fun _ => Subtype.ext rfl
  map_add' _ _ := LinearMap.ext fun _ => Subtype.ext rfl

instance instSMulHeckeAlgebraNewLattice : SMul (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLattice A hq) :=
  ⟨fun t a => newLatticeEnd A hq t a⟩

instance instModuleHeckeAlgebraNewLattice : Module (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLattice A hq) :=
  Module.compHom (newLattice A hq) (newLatticeEnd A hq)

variable (A hq) in

def pNewLattice (p : ℕ) : Submodule (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLattice A hq) where
  carrier := {a | ∃ b : newLattice A hq, a = (p : heckeAlgebra M 2 {ℓ | ℓ ∣ M}) • b}
  zero_mem' := ⟨0, (smul_zero _).symm⟩
  add_mem' := by
    rintro _ _ ⟨b, rfl⟩ ⟨c, rfl⟩
    exact ⟨b + c, (smul_add _ _ _).symm⟩
  smul_mem' := by
    rintro t _ ⟨b, rfl⟩
    exact ⟨t • b, by rw [smul_smul, smul_smul, mul_comm]⟩

variable (A hq) in

abbrev newLatticeRed (p : ℕ) : Type :=
  newLattice A hq ⧸ pNewLattice A hq p

instance instAddCommGroupNewLatticeRed (p : ℕ) : AddCommGroup (newLatticeRed A hq p) :=
  Submodule.Quotient.addCommGroup _

instance instModuleHeckeAlgebraNewLatticeRed (p : ℕ) :
    Module (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLatticeRed A hq p) :=
  Submodule.Quotient.module _

instance instSMulHeckeAlgebraNewLatticeRed (p : ℕ) :
    SMul (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLatticeRed A hq p) :=
  (instModuleHeckeAlgebraNewLatticeRed p).toDistribMulAction.toMulAction.toSMul

instance instMulActionHeckeAlgebraNewLatticeRed (p : ℕ) :
    MulAction (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLatticeRed A hq p) :=
  (instModuleHeckeAlgebraNewLatticeRed p).toDistribMulAction.toMulAction

instance instDistribMulActionHeckeAlgebraNewLatticeRed (p : ℕ) :
    DistribMulAction (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLatticeRed A hq p) :=
  (instModuleHeckeAlgebraNewLatticeRed p).toDistribMulAction

instance instSMulWithZeroHeckeAlgebraNewLatticeRed (p : ℕ) :
    SMulWithZero (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLatticeRed A hq p) :=
  (instModuleHeckeAlgebraNewLatticeRed p).toMulActionWithZero.toSMulWithZero

instance instMulActionWithZeroHeckeAlgebraNewLatticeRed (p : ℕ) :
    MulActionWithZero (heckeAlgebra M 2 {ℓ | ℓ ∣ M}) (newLatticeRed A hq p) :=
  (instModuleHeckeAlgebraNewLatticeRed p).toMulActionWithZero

end CuspForm

end
