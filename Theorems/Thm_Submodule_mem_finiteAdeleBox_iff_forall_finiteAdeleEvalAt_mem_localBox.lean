module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import Definitions.Def_Submodule_LocalBox
public import Definitions.Def_QuaternionAlgebra_Order_FiniteIdele
public import P2M.Util
public import P2M.Sol.S_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct
open IsDedekindDomain NumberField

theorem Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox
    {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (x : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) :
    x ∈ Submodule.finiteAdeleBox Λ ↔
      ∀ v : HeightOneSpectrum (𝓞 ℚ), Submodule.finiteAdeleEvalAt D v x ∈ Submodule.localBox Λ v := by p2m_exact_reverting @_root_.P2MW.S_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox.solution
