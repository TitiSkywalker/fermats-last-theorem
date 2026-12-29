module
public import Mathlib
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_ModPFormFn
public import P2M.Sol.S_ModularCurve_exists_coeffEmb_basis_of_forall_coeffMap_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.exists_coeffEmb_basis_of_forall_coeffMap_mem
    (L : Type*) [Field L] [Algebra ℚ L] [FiniteDimensional ℚ L] [IsGalois ℚ L]
    (V : Submodule L (LaurentSeries L)) [FiniteDimensional L V]
    (hV : ∀ (σ : L ≃ₐ[ℚ] L) (x : LaurentSeries L), x ∈ V → ModularCurve.coeffMap (σ : L →+* L) x ∈ V) :
    ∃ (n : ℕ) (Y : Fin n → LaurentSeries ℚ),
      LinearIndependent L (fun i => ModularCurve.coeffEmb L (Y i)) ∧
      Submodule.span L (Set.range fun i => ModularCurve.coeffEmb L (Y i)) = V := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_coeffEmb_basis_of_forall_coeffMap_mem.solution
