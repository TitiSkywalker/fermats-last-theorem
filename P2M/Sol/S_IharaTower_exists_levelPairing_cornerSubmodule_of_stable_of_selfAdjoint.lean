module
public import Definitions.Def_IharaLemma_IdempotentSplitting
public import Definitions.Def_CohCarrier_Inst
public import Definitions.Def_ModularCurve_PeriodMap
public import Definitions.Def_HeckeModule_IharaRungDatum
public import Theorems.Thm_IharaTower_exists_levelPairing_cornerSubmodule_of_le
public import Theorems.Thm_CohCarrier_heckeT_mem_parabolicHoms
public import Theorems.Thm_CohCarrier_iDeg_heckeT_comm_of_coprime
public import Theorems.Thm_CohCarrier_iDeg_heckeT_comm_of_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IharaTower_exists_levelPairing_cornerSubmodule_of_stable_of_selfAdjoint

set_option autoImplicit false

open CohCarrier IharaLemma IharaTower

namespace CohL2
namespace ObligP

section Core

variable {𝒪 : Type} [CommRing 𝒪] {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋]
  {V : Type} [AddCommGroup V] [Module 𝒪 V] [Module 𝕋 V] [IsScalarTower 𝒪 𝕋 V]

theorem exists_levelPairing_of_stable
    (W₀ : Submodule 𝒪 V) (hstab : ∀ (t : 𝕋) (w : V), w ∈ W₀ → t • w ∈ W₀)
    (B : W₀ →ₗ[𝒪] W₀ →ₗ[𝒪] 𝒪) (hB : Function.Bijective B)
    (hadj : ∀ (t : 𝕋) (x y Tx Ty : W₀), (Tx : V) = t • (x : V) → (Ty : V) = t • (y : V) →
      B Tx y = B x Ty)
    (S : IdempotentSplitting 𝕋) (i : Fin S.n)
    (hle : ∀ v : V, v ∈ cornerSubmodule (M := V) (S.e i) → v ∈ W₀) :
    ∃ P : LevelPairing (𝒪 := 𝒪) (S.CornerRing i) ↥(cornerSubmodule (M := V) (S.e i)),
      ∀ x y : ↥(cornerSubmodule (M := V) (S.e i)),
        P.B x y = B ⟨(x : V), hle _ x.2⟩ ⟨(y : V), hle _ y.2⟩ := by
  let W : Submodule 𝕋 V :=
    { carrier := W₀
      add_mem' := fun ha hb => W₀.add_mem ha hb
      zero_mem' := W₀.zero_mem
      smul_mem' := fun t w hw => hstab t w hw }
  let e : ↥W ≃ₗ[𝒪] ↥W₀ :=
    { toFun := fun w => ⟨(w : V), w.2⟩
      invFun := fun w => ⟨(w : V), w.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  let B' : ↥W →ₗ[𝒪] ↥W →ₗ[𝒪] 𝒪 := B.compl₁₂ e.toLinearMap e.toLinearMap
  have hB'app : ∀ x y : ↥W, B' x y = B (e x) (e y) := fun x y => rfl
  have hB' : Function.Bijective B' := by
    constructor
    · intro x x' h
      have h2 : B (e x) = B (e x') := by
        apply LinearMap.ext; intro w₀
        have := LinearMap.congr_fun h (e.symm w₀)
        rw [hB'app, hB'app, LinearEquiv.apply_symm_apply] at this
        exact this
      exact e.injective (hB.1 h2)
    · intro g
      obtain ⟨x₀, hx₀⟩ := hB.2 (g.comp e.symm.toLinearMap)
      refine ⟨e.symm x₀, ?_⟩
      apply LinearMap.ext; intro w
      rw [hB'app, LinearEquiv.apply_symm_apply, hx₀, LinearMap.comp_apply, LinearEquiv.coe_coe,
        LinearEquiv.symm_apply_apply]
  have hadj' : ∀ (t : 𝕋) (x y : ↥W), B' (t • x) y = B' x (t • y) := by
    intro t x y
    rw [hB'app, hB'app]
    exact hadj t (e x) (e y) (e (t • x)) (e (t • y)) rfl rfl
  have hle' : cornerSubmodule (M := V) (S.e i) ≤ W := fun v hv => hle v hv
  obtain ⟨P, hP⟩ := IharaTower.exists_levelPairing_cornerSubmodule_of_le W B' hB' hadj' S i hle'
  exact ⟨P, fun x y => hP x y⟩

end Core

section Generators

variable {𝒪 : Type} [CommRing 𝒪] (M : ℕ) [NeZero M] (Hs : Subgroup (ZMod M)ˣ) (h₁ : LevelLE M M ⊤ Hs 1)

variable {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋] [Module 𝕋 (H1 M Hs 𝒪)] [IsScalarTower 𝒪 𝕋 (H1 M Hs 𝒪)]

end Generators

end CohL2.ObligP

open IharaLemma IharaTower in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋]
    {V : Type} [AddCommGroup V] [Module 𝒪 V] [Module 𝕋 V] [IsScalarTower 𝒪 𝕋 V]
    (W₀ : Submodule 𝒪 V) (hstab : ∀ (t : 𝕋) (w : V), w ∈ W₀ → t • w ∈ W₀)
    (B : W₀ →ₗ[𝒪] W₀ →ₗ[𝒪] 𝒪) (hB : Function.Bijective B)
    (hadj : ∀ (t : 𝕋) (x y Tx Ty : W₀), (Tx : V) = t • (x : V) → (Ty : V) = t • (y : V) →
      B Tx y = B x Ty)
    (S : IdempotentSplitting 𝕋) (i : Fin S.n)
    (hle : ∀ v : V, v ∈ cornerSubmodule (M := V) (S.e i) → v ∈ W₀) :
    ∃ P : LevelPairing (𝒪 := 𝒪) (S.CornerRing i) ↥(cornerSubmodule (M := V) (S.e i)),
      ∀ x y : ↥(cornerSubmodule (M := V) (S.e i)),
        P.B x y = B ⟨(x : V), hle _ x.2⟩ ⟨(y : V), hle _ y.2⟩ :=
  CohL2.ObligP.exists_levelPairing_of_stable W₀ hstab B hB hadj S i hle
