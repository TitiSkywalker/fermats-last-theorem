module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit

set_option autoImplicit false

theorem solution
    (p : ℕ) {S B : Type} [CommRing S] [CommRing B]
    (q : S →+* B) (hq : Function.Surjective q) (hS : ∀ s : S, (p : S) * s = 0 → s = 0) :
    ∃ (S' : Type) (_ : CommRing S') (ι : S →+* S') (q' : S' →+* B),
      (∀ s : S', (p : S') * s = 0 → s = 0) ∧ Function.Surjective q' ∧ q'.comp ι = q ∧
      ∀ s : S', IsUnit (q' s) → IsUnit s := by
  classical
  let M : Submonoid S := (IsUnit.submonoid B).comap q
  have hM : ∀ m : M, IsUnit (q (m : S)) := fun m => m.2
  let L : Type := Localization M
  let q' : L →+* B := IsLocalization.lift (M := M) (S := L) hM
  refine ⟨L, inferInstance, algebraMap S L, q', ?_, ?_, ?_, ?_⟩
  ·
    intro x hx
    obtain ⟨⟨s, m⟩, rfl⟩ := IsLocalization.mk'_surjective M x
    dsimp only at *
    have h1 : (p : L) * IsLocalization.mk' L s m = IsLocalization.mk' L ((p : S) * s) m := by
      rw [IsLocalization.mk'_eq_mul_mk'_one, IsLocalization.mk'_eq_mul_mk'_one (x := (p : S) * s),
        map_mul, map_natCast, mul_assoc]
    rw [h1, IsLocalization.mk'_eq_zero_iff] at hx
    obtain ⟨c, hc⟩ := hx
    rw [IsLocalization.mk'_eq_zero_iff]
    refine ⟨c, hS _ ?_⟩
    rw [← hc]; ring
  ·
    intro b
    obtain ⟨s, rfl⟩ := hq b
    exact ⟨algebraMap S L s, IsLocalization.lift_eq hM s⟩
  ·
    exact RingHom.ext fun s => IsLocalization.lift_eq hM s
  ·
    intro x hx
    obtain ⟨⟨s, m⟩, rfl⟩ := IsLocalization.mk'_surjective M x
    dsimp only at *
    have hspec : q s = q (m : S) * q' (IsLocalization.mk' L s m) :=
      (IsLocalization.lift_mk'_spec (M := M) (S := L) hM s _ m).mp rfl
    have hs : IsUnit (q s) := by rw [hspec]; exact (hM m).mul hx
    have hsM : s ∈ M := hs
    rw [IsLocalization.mk'_eq_mul_mk'_one]
    refine (IsLocalization.map_units L (⟨s, hsM⟩ : M)).mul ?_
    refine IsUnit.of_mul_eq_one (algebraMap S L (m : S)) ?_
    rw [IsLocalization.mk'_spec, map_one]

end S_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit
end P2MW
end

-- merged from Theorems/Thm_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CerednikDrinfeld.exists_torsionFree_surjective_comp_eq_forall_isUnit
    (p : ℕ) {S B : Type} [CommRing S] [CommRing B]
    (q : S →+* B) (hq : Function.Surjective q) (hS : ∀ s : S, (p : S) * s = 0 → s = 0) :
    ∃ (S' : Type) (_ : CommRing S') (ι : S →+* S') (q' : S' →+* B),
      (∀ s : S', (p : S') * s = 0 → s = 0) ∧ Function.Surjective q' ∧ q'.comp ι = q ∧
      ∀ s : S', IsUnit (q' s) → IsUnit s := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit.solution

end
