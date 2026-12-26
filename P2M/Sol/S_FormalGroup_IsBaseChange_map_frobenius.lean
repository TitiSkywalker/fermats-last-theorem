module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FormalGroup_IsBaseChange_map_frobenius

set_option autoImplicit false

open FormalGroup IsLocalRing

universe u

theorem solution
    {R S : Type u} [CommRing R] [CommRing S] (q : ℕ) [Fact q.Prime] [CharP R q] [CharP S q]
    (F : FormalGroup R) (f : R →+* S) (G : FormalGroup S) (h : F.IsBaseChange f G) :
    (F.map (frobenius R q)).IsBaseChange f (G.map (frobenius S q)) := by
  unfold FormalGroup.IsBaseChange at h ⊢
  rw [FormalGroup.map_toPowerSeries, FormalGroup.map_toPowerSeries, h]
  ext n
  simp only [MvPowerSeries.coeff_map, frobenius_def, map_pow]
