module
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.Order.Northcott
public import P2M.Util
public import P2M.Sol.S_northcott_projMulHeight_numberField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem northcott_projMulHeight_numberField (K : Type) [Field K] [NumberField K] (ι : Type) [Finite ι] :
    Northcott (Projectivization.mulHeight : Projectivization K (ι → K) → ℝ) := by p2m_exact_reverting @_root_.P2MW.S_northcott_projMulHeight_numberField.solution
