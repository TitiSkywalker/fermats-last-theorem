module
public import Mathlib
public import Definitions.Def_HopfAlgebra_CartierDual
public import Definitions.Def_HopfAlgebra_CartierDualMap
public import Definitions.Def_HopfAlgebra_CartierDualInstances
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_exists_bialgEquiv_forall_cartierDual_map_eq_pow_of_isReduced_cartierDual_zmodp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] PDivisibleGroup.instHopfAlgebra PDivisibleGroup.instModuleFinite PDivisibleGroup.instCommRing PDivisibleGroup.instIsCocomm PDivisibleGroup.instModuleFree PDivisibleGroup.instModuleFlat
attribute [-simp] PDivisibleGroup.counit_transition PDivisibleGroup.Hopf.nsmulAlgHom_one PDivisibleGroup.Hopf.torsionIdeal_zero PDivisibleGroup.Hopf.nsmulAlgHom_zero_apply PDivisibleGroup.Hopf.torsionIdeal_one PDivisibleGroup.Hopf.counit_nsmulAlgHom PDivisibleGroup.mk.sizeOf_spec PDivisibleGroup.mk.injEq PDivisibleGroup.height_eq

set_option autoImplicit false

open scoped TensorProduct

theorem HopfAlgebra.exists_bialgEquiv_forall_cartierDual_map_eq_pow_of_isReduced_cartierDual_zmodp
    (p : ℕ) [Fact p.Prime] (A : Type) [CommRing A] [HopfAlgebra (ZMod p) A] [Coalgebra.IsCocomm (ZMod p) A]
    [Module.Finite (ZMod p) A] [Module.Free (ZMod p) A]
    (hred : IsReduced (CartierDual (ZMod p) A)) :
    ∃ V : A ≃ₐc[ZMod p] A, ∀ χ : CartierDual (ZMod p) A, CartierDual.map (V : A →ₐc[ZMod p] A) χ = χ ^ p := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_bialgEquiv_forall_cartierDual_map_eq_pow_of_isReduced_cartierDual_zmodp.solution
