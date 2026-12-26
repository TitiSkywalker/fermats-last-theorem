module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import P2M.Util
public import P2M.Sol.S_Submodule_ofFiniteIdele_eq_ofFiniteIdele_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct Pointwise
open IsDedekindDomain NumberField

theorem Submodule.ofFiniteIdele_eq_ofFiniteIdele_iff
    {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (g g' : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    Submodule.ofFiniteIdele Λ g = Submodule.ofFiniteIdele Λ g' ↔
      g⁻¹ * g' ∈ Submodule.finiteIdeleStabilizer Λ := by p2m_exact_reverting @_root_.P2MW.S_Submodule_ofFiniteIdele_eq_ofFiniteIdele_iff.solution
