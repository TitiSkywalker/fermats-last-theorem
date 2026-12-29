module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import Definitions.Def_NumberField_LevelArithmeticModP
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_nonempty_repTorsionP_iso_repModP
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory MonoidalCategory Module groupCohomology ExtCitation NumberField.LevelArith
open scoped Classical NumberField.LevelArith Pointwise

theorem NumberField.LevelArith.nonempty_repTorsionP_iso_repModP
    {G : Type} [Group G] [Finite G] (p : ℕ) [Fact p.Prime] (hG : (Nat.card G).Coprime p)
    (A : Rep.{0} ℤ G) [Finite A] :
    Nonempty (repTorsionP p A ≅ repModP p A) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_nonempty_repTorsionP_iso_repModP.solution
