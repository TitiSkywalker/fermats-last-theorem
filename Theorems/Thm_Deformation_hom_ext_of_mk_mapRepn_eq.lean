module
public import Mathlib
public import Definitions.Def_Deformations_TraceAlgebra
public import P2M.Util
public import P2M.Sol.S_Deformation_hom_ext_of_mk_mapRepn_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory IsLocalRing

universe u v
theorem Deformation.hom_ext_of_mk_mapRepn_eq {n : Type} [Fintype n] [DecidableEq n] {G : Type u} [Group G]
    [TopologicalSpace G] {𝓞 : Type u} [CommRing 𝓞] [IsLocalRing 𝓞] {A B : Deformation.ProartinianCat 𝓞} {f g : A ⟶ B}
    {σ : G →ₜ* GL n A} (hσ : Deformation.traceSubalgebra 𝓞 σ = ⊤)
    (h : (Quotient.mk'' (Deformation.mapRepn n G 𝓞 f σ) : (Deformation.repnQuotFunctor n G 𝓞).obj B) =
      Quotient.mk'' (Deformation.mapRepn n G 𝓞 g σ)) : f = g := by p2m_exact_reverting @_root_.P2MW.S_Deformation_hom_ext_of_mk_mapRepn_eq.solution
