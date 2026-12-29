module
public import Mathlib.FieldTheory.KrullTopology
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Definitions.Def_FieldTheory_RatAlgClosureGalois
public import P2M.Util
public import P2M.Sol.S_MonoidHom_isOpen_ker_of_cycloCharSpec
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem MonoidHom.isOpen_ker_of_cycloCharSpec (m : ℕ) [NeZero m]
    (cyc : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* (ZMod m)ˣ)
    (hcyc : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (μ : AlgebraicClosure ℚ),
      μ ^ m = 1 → σ μ = μ ^ ((cyc σ : ZMod m)).val) :
    IsOpen ((cyc.ker : Subgroup (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) :
      Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) := by p2m_exact_reverting @_root_.P2MW.S_MonoidHom_isOpen_ker_of_cycloCharSpec.solution
