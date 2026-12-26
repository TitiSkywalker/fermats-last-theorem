module
public import Mathlib
public import Definitions.Def_ModularCurve_DRModelPackageLevel
public import Definitions.Def_ModularCurve_DRModelPackageLevelAPI
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import P2M.Sol.S_ModularCurve_DRModelPackageLevel_nonempty_twoAffineOpenCover_fibre0
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve ModularCurve.DRLevel

theorem ModularCurve.DRModelPackageLevel.nonempty_twoAffineOpenCover_fibre0
    {N₀ q : ℕ} [NeZero N₀] [Fact q.Prime] {hqN : ¬ q ∣ N₀} (𝔛 : DRModelPackageLevel N₀ q hqN)
    {κ : Type} [Field κ] [CharP κ q] [IsAlgClosed κ] [DecidableEq κ] (toκ : DRLevel.R q →+* κ) :
    Nonempty (DRLevel.fibre0 (N₀ := N₀) toκ).TwoAffineOpenCover := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_DRModelPackageLevel_nonempty_twoAffineOpenCover_fibre0.solution
