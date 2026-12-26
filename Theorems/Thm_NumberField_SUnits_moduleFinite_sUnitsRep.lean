module
public import Mathlib
public import Definitions.Def_NumberField_SUnitsModule
public import P2M.Util
public import P2M.Sol.S_NumberField_SUnits_moduleFinite_sUnitsRep
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsDedekindDomain NumberField

theorem NumberField.SUnits.moduleFinite_sUnitsRep (E K : Type) [Field E] [NumberField E] [Field K] [NumberField K] [Algebra E K]
    (S : Finset (HeightOneSpectrum (𝓞 E))) : Module.Finite ℤ (NumberField.SUnits.sUnitsRep E K S) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_SUnits_moduleFinite_sUnitsRep.solution
