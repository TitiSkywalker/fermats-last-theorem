module
public import Mathlib
public import Definitions.Def_ModularCurve_TatePoint
public import Definitions.Def_ModularCurve_SpecialisationVocab
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_B3_nearCurve_eq_ofJNe0Or1728

set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

open scoped Classical
open ModularCurve.TatePoint ModularCurve.B3 WeierstrassCurve

noncomputable section

namespace S12B3

scoped instance charZero_H : CharZero H :=
  (RingHom.charZero_iff (HahnSeries.C_injective (Γ := ℚ) (R := Qbar))).mp inferInstance

theorem C_ofNat (n : ℕ) [n.AtLeastTwo] :
    (HahnSeries.C (OfNat.ofNat n : Qbar) : H) = (OfNat.ofNat n : H) := map_ofNat _ n

theorem coeff_one_jNear (j₀ : Qbar) : (jNear j₀).coeff 1 = 1 := by
  simp only [jNear, HahnSeries.C_apply, HahnSeries.coeff_add, HahnSeries.coeff_single_same,
    HahnSeries.coeff_single_of_ne (one_ne_zero : (1 : ℚ) ≠ 0), zero_add]

theorem jNear_ne_C (j₀ c : Qbar) : jNear j₀ ≠ HahnSeries.C c := by
  intro h
  have h1 := congrArg (fun x : H => x.coeff (1 : ℚ)) h
  simp only [coeff_one_jNear, HahnSeries.C_apply,
    HahnSeries.coeff_single_of_ne (one_ne_zero : (1 : ℚ) ≠ 0)] at h1
  exact one_ne_zero h1

theorem jNear_ne_zero (j₀ : Qbar) : jNear j₀ ≠ 0 := by
  simpa using jNear_ne_C j₀ 0

theorem jNear_ne_1728 (j₀ : Qbar) : jNear j₀ ≠ 1728 := by
  rw [← C_ofNat]; exact jNear_ne_C j₀ _

theorem nearCurve_eq (j₀ : Qbar) : nearCurve j₀ = ofJNe0Or1728 (jNear j₀) := by
  unfold nearCurve
  exact ofJ_ne_0_ne_1728 _ (jNear_ne_zero j₀) (jNear_ne_1728 j₀)

section Generic

variable {j₀ : Qbar} (h0 : j₀ ≠ 0) (h1728 : j₀ ≠ 1728)
include h0 h1728

end Generic

section J1728

end J1728

section J0

end J0

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_nearCurve_eq_ofJNe0Or1728.S12B3"

namespace S12B3

end S12B3
p2m_reactivate "P2MW.S_ModularCurve_B3_nearCurve_eq_ofJNe0Or1728.S12B3"

end
p2m_reactivate "P2MW.S_ModularCurve_B3_nearCurve_eq_ofJNe0Or1728.S12B3"

open ModularCurve.B3 ModularCurve.TatePoint WeierstrassCurve

theorem solution (j₀ : Qbar) :
    nearCurve j₀ = WeierstrassCurve.ofJNe0Or1728 (jNear j₀) := S12B3.nearCurve_eq j₀
