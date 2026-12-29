module
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Definitions.Def_FLTPrelim_FreyPackage
public import Theorems.Thm_FreyPackage_padicValInt_freyCurveInt_discr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FreyPackage_p_dvd_padicValInt_freyCurveInt_discr

theorem solution (P : FreyPackage) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓ2 : ℓ ≠ 2) : P.p ∣ padicValInt ℓ P.freyCurveInt.Δ :=
  ⟨2 * padicValInt ℓ (P.a * P.b * P.c), by rw [P.padicValInt_freyCurveInt_discr hℓ hℓ2]; ring⟩
