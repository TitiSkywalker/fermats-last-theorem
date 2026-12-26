module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import P2M.Util
public import P2M.Sol.S_Rep_isZero_tateCohomology_free_tensor
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
universe u
open CategoryTheory Rep MonoidalCategory
theorem Rep.isZero_tateCohomology_free_tensor {k G : Type u} [CommRing k] [Group G] [Fintype G]
    (α : Type u) (M : Rep.{u} k G) (q : ℤ) :
    CategoryTheory.Limits.IsZero ((Rep.free k G α ⊗ M).tateCohomology q) := by p2m_exact_reverting @_root_.P2MW.S_Rep_isZero_tateCohomology_free_tensor.solution
