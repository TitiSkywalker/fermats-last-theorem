module
public import Mathlib
public import Definitions.Def_ModularForm_AtkinLehnerDatum
public import P2M.Util
public import P2M.Sol.S_ModularForm_isBoundedAt_alSlash
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularForm.isBoundedAt_alSlash {M q : ℕ} [NeZero M]
    (W : ModularForm.AtkinLehnerDatum M q) (k : ℤ) {f : UpperHalfPlane → ℂ}
    (hf : ∀ c' : OnePoint ℝ, IsCusp c' (CongruenceSubgroup.Gamma0 M : Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ)) → OnePoint.IsBoundedAt c' f k)
    {c : OnePoint ℝ} (hc : IsCusp c (CongruenceSubgroup.Gamma0 M : Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ))) :
    OnePoint.IsBoundedAt c (ModularForm.alSlash W k f) k := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_isBoundedAt_alSlash.solution
