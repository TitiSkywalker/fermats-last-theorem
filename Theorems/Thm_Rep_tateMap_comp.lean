module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import P2M.Util
public import P2M.Sol.S_Rep_tateMap_comp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.tateMap_comp {k G : Type u} [CommRing k] [Group G] [Fintype G] {A B C : Rep.{u} k G}
    (φ : A ⟶ B) (ψ : B ⟶ C) (n : ℤ) :
    Rep.tateMap (φ ≫ ψ) n = Rep.tateMap φ n ≫ Rep.tateMap ψ n := by p2m_exact_reverting @_root_.P2MW.S_Rep_tateMap_comp.solution
