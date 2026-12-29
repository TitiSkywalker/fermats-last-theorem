module
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
public import P2M.Sol.S_Module_End_maxGenEigenspace_baseChange_le_eigenspace_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Module.End.maxGenEigenspace_baseChange_le_eigenspace_of_isAlgClosed
    {K : Type} [Field K] [CharZero K] {W : Type} [AddCommGroup W] [Module K W] [FiniteDimensional K W]
    (T : Module.End K W)
    (Ω₁ : Type) [Field Ω₁] [Algebra K Ω₁] [IsAlgClosed Ω₁]
    (h₁ : ∀ μ : Ω₁, Module.End.maxGenEigenspace (T.baseChange Ω₁) μ ≤
      Module.End.eigenspace (T.baseChange Ω₁) μ)
    (Ω₂ : Type) [Field Ω₂] [Algebra K Ω₂] (μ : Ω₂) :
    Module.End.maxGenEigenspace (T.baseChange Ω₂) μ ≤ Module.End.eigenspace (T.baseChange Ω₂) μ := by p2m_exact_reverting @_root_.P2MW.S_Module_End_maxGenEigenspace_baseChange_le_eigenspace_of_isAlgClosed.solution
