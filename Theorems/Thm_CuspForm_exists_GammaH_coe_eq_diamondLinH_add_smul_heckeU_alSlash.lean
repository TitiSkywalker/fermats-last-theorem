module
public import Mathlib
public import Definitions.Def_CohCarrier_Level
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_ModularForm_AtkinLehnerDatum
public import Definitions.Def_CuspForm_HeckeOperatorFormsGammaH
public import P2M.Util
public import P2M.Sol.S_CuspForm_exists_GammaH_coe_eq_diamondLinH_add_smul_heckeU_alSlash
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] WeierstrassCurve.Affine.Point.instFinite

set_option autoImplicit false

open scoped MatrixGroups ModularForm

theorem CuspForm.exists_GammaH_coe_eq_diamondLinH_add_smul_heckeU_alSlash
    {M p : ℕ} [NeZero M] (hp : p.Prime) (W : ModularForm.AtkinLehnerDatum M p)
    (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Dvd.intro_left p W.hM.symm) u = 1 → u ∈ H)
    (k : ℤ) (F : CuspForm (CohCarrier.GammaH M H) k)
    (d : (ZMod M)ˣ)
    (hd : (ZMod.unitsMap (Dvd.intro_left p W.hM.symm) d : ZMod W.R) = (p : ZMod W.R)) :
    ∃ G : CuspForm (CohCarrier.GammaH W.R (H.map (ZMod.unitsMap (Dvd.intro_left p W.hM.symm)))) k,
      ⇑G = ⇑(CuspForm.diamondLinH k d F) + (p : ℂ) ^ (2 - k) •
        ModularForm.heckeU k p (ModularForm.alSlash W k ⇑F) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_exists_GammaH_coe_eq_diamondLinH_add_smul_heckeU_alSlash.solution
