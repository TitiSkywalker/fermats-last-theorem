module
public import Definitions.Def_ModularCurve_CharPReduction
public import P2M.Util
public import P2M.Sol.S_ModularCurve_CharPReduction_modularRedLocHom_eq_coeffRed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve CharPReduction
theorem ModularCurve.CharPReduction.modularRedLocHom_eq_coeffRed {L : Type*} [CommRing L] (A : Subring L)
    {k : Type*} [Field k] (red : A →+* k) (N : ℕ) [NeZero N]
    (f : modularLocalized N A red) (hf : (f : LaurentSeries L) ∈ integralCoeffs A) :
    modularRedLocHom N A red f = coeffRed A red ⟨(f : LaurentSeries L), hf⟩ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CharPReduction_modularRedLocHom_eq_coeffRed.solution
