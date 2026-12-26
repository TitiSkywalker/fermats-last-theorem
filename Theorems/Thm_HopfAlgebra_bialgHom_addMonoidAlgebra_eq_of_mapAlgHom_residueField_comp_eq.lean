module
public import Mathlib
public import Definitions.Def_HopfAlgebra_CartierDual
public import Definitions.Def_HopfAlgebra_CartierDualInstances
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_bialgHom_addMonoidAlgebra_eq_of_mapAlgHom_residueField_comp_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u v

open IsLocalRing
open scoped TensorProduct

theorem HopfAlgebra.bialgHom_addMonoidAlgebra_eq_of_mapAlgHom_residueField_comp_eq
    {R : Type u} [CommRing R] [IsLocalRing R]
    {H : Type u} [CommRing H] [HopfAlgebra R H] [Module.Finite R H] [Module.Flat R H] [Coalgebra.IsCocomm R H]
    (M : Type v) [AddCommGroup M] [Finite M]
    (ψ ψ' : H →ₐc[R] AddMonoidAlgebra R M)
    (h : (AddMonoidAlgebra.mapAlgHom M (Algebra.ofId R (ResidueField R))).comp (ψ : H →ₐ[R] AddMonoidAlgebra R M) =
      (AddMonoidAlgebra.mapAlgHom M (Algebra.ofId R (ResidueField R))).comp (ψ' : H →ₐ[R] AddMonoidAlgebra R M)) :
    ψ = ψ' := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_bialgHom_addMonoidAlgebra_eq_of_mapAlgHom_residueField_comp_eq.solution
