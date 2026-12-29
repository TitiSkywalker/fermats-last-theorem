module
public import Mathlib
public import Definitions.Def_ModularCurve_KatzLevelP
public import Definitions.Def_ModularCurve_KatzLevelPUniversal
public import Definitions.Def_ModularCurve_KatzLevelPClassifyingMaps
public import P2M.Util
public import P2M.Sol.S_ModularCurve_LevelP_flat_univBasisRing_vcRing_borelRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.LevelP.flat_univBasisRing_vcRing_borelRing (p : ℕ) :
    Module.Flat ℤ (ModularCurve.LevelP.UnivBasisRing p) ∧
      Module.Flat (ModularCurve.LevelP.UnivBasisRing p) (ModularCurve.LevelP.VCRing p) ∧
        ∀ a : ℕ, Module.Flat (ModularCurve.LevelP.UnivBasisRing p) (ModularCurve.LevelP.BorelRing p a) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_LevelP_flat_univBasisRing_vcRing_borelRing.solution
