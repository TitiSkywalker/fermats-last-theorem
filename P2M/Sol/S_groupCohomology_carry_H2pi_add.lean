module
public import Mathlib
public import Definitions.Def_GroupCohomology_CyclicCarry
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_carry_H2pi_add

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 1600000
p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_carry_H2pi_add.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "H2π congr cocycles₂ map mem_cocycles₂_iff δ cyclicLog carryFun cyclicInv"
p2m_open "groupCohomology"
section
variable {G : Type} [Group G]

namespace Ws26HL2

theorem carryFun_apply (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (a : A) (g h : G) :
    carryFun s hs hfin a (g, h) = (if orderOf s ≤ cyclicLog s hs hfin g + cyclicLog s hs hfin h then (1 : ℤ) else 0) • a := by
  unfold carryFun
  split_ifs <;> simp

end Ws26HL2

namespace Ws26HL2

variable {G : Type} [Group G]

end Ws26HL2

namespace Ws26HL2
variable {G : Type} [Group G]

end Ws26HL2

namespace Ws26HL2
variable {G : Type} [Group G]

end Ws26HL2

end
end groupCohomology

open _root_.groupCohomology _root_.P2MW.S_groupCohomology_carry_H2pi_add.groupCohomology groupCohomology.Ws26HL2 in
theorem solution {G : Type} [Group G] (s : G) (hs : ∀ g : G, g ∈ Subgroup.zpowers s) (hfin : IsOfFinOrder s)
    {A : Rep ℤ G} (a b : A) (ha : carryFun s hs hfin a ∈ cocycles₂ A) (hb : carryFun s hs hfin b ∈ cocycles₂ A)
    (hab : carryFun s hs hfin (a + b) ∈ cocycles₂ A) :
    (H2π A).hom ⟨carryFun s hs hfin (a + b), hab⟩ =
      (H2π A).hom ⟨carryFun s hs hfin a, ha⟩ + (H2π A).hom ⟨carryFun s hs hfin b, hb⟩ := by
  rw [← map_add]
  congr 1
  apply Subtype.ext
  funext p
  obtain ⟨g, h⟩ := p
  show carryFun s hs hfin (a + b) (g, h) = carryFun s hs hfin a (g, h) + carryFun s hs hfin b (g, h)
  simp only [carryFun_apply, smul_add]
