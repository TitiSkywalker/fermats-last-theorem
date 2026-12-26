module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import P2M.Util
public import P2M.Sol.S_Submodule_fg_and_span_eq_top_ofFiniteIdele
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct Pointwise
open IsDedekindDomain NumberField

theorem Submodule.fg_and_span_eq_top_ofFiniteIdele {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (g : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    (Submodule.ofFiniteIdele Λ g).FG ∧
      Submodule.span ℚ ((Submodule.ofFiniteIdele Λ g : Submodule ℤ D) : Set D) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.solution
