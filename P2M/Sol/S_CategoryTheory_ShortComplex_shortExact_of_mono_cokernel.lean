module

public import Mathlib
public import Definitions.Def_AlgebraicGeometry_FppfSiteCohomology
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CategoryTheory_ShortComplex_shortExact_of_mono_cokernel

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits Opposite AlgebraicGeometry AlgebraicGeometry.Scheme

universe u v

theorem solution
    {𝒜 : Type u} [Category.{v} 𝒜] [Abelian 𝒜] {X Y : 𝒜} (f : X ⟶ Y) [Mono f] :
    (ShortComplex.mk f (cokernel.π f) (cokernel.condition f)).ShortExact :=
  ShortComplex.ShortExact.mk'
    (ShortComplex.exact_of_g_is_cokernel _ (cokernelIsCokernel f))
    (by change Mono f; infer_instance) (by change Epi (cokernel.π f); infer_instance)

end S_CategoryTheory_ShortComplex_shortExact_of_mono_cokernel
end P2MW
end

-- merged from Theorems/Thm_CategoryTheory_ShortComplex_shortExact_of_mono_cokernel.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits Opposite AlgebraicGeometry AlgebraicGeometry.Scheme

universe u v

theorem CategoryTheory.ShortComplex.shortExact_of_mono_cokernel
    {𝒜 : Type u} [Category.{v} 𝒜] [Abelian 𝒜] {X Y : 𝒜} (f : X ⟶ Y) [Mono f] :
    (ShortComplex.mk f (cokernel.π f) (cokernel.condition f)).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_CategoryTheory_ShortComplex_shortExact_of_mono_cokernel.solution

end
