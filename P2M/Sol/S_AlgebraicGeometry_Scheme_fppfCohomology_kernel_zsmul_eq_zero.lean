module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
public import Definitions.Def_AlgebraicGeometry_FppfCohomologyLES
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_fppfCohomology_kernel_zsmul_eq_zero

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.Scheme CategoryTheory.Abelian"

theorem solution
    (G : Sheaf (smallFppfTopology specInt) Ab.{1}) (n : ℤ) (k : ℕ)
    (x : fppfCohomology specInt (kernel (n • 𝟙 G)) k) : n • x = 0 := by

  have hzero : (n • 𝟙 (kernel (n • 𝟙 G))) = 0 := by
    rw [← cancel_mono (kernel.ι (n • 𝟙 G)), Preadditive.zsmul_comp, Category.id_comp, zero_comp,
      ← Category.comp_id (kernel.ι (n • 𝟙 G)), ← Preadditive.comp_zsmul]
    exact kernel.condition (n • 𝟙 G)

  let L : (kernel (n • 𝟙 G) ⟶ kernel (n • 𝟙 G)) →+ fppfCohomology specInt (kernel (n • 𝟙 G)) k :=
    AddMonoidHom.mk' (fun φ => FppfCohomologyLES.cohomologyMap φ k x) (fun a b => by
      simp only [FppfCohomologyLES.cohomologyMap_apply]
      rw [Ext.mk₀_add, Ext.comp_add]
      rfl)
  have h1 : L (n • 𝟙 _) = n • L (𝟙 _) := map_zsmul L n (𝟙 _)
  have h2 : L (𝟙 _) = x := FppfCohomologyLES.cohomologyMap_id _ k x
  have h3 : L 0 = 0 := map_zero L
  rw [hzero] at h1
  rw [h3, h2] at h1
  exact h1.symm
