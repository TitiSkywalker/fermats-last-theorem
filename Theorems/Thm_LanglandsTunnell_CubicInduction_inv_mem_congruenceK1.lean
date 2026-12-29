module
public import Definitions.Def_LanglandsTunnell_CubicInduction_Congruence
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_inv_mem_congruenceK1
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Matrix IsDedekindDomain

theorem
LanglandsTunnell.CubicInduction.inv_mem_congruenceK1
    (R K : Type*) [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K] [IsFractionRing R K]
    (v : HeightOneSpectrum R) {c : ℕ}
    {k : GL (Fin 3) (v.adicCompletion K)} (hk : k ∈ congruenceK1 R K v c) :
    k⁻¹ ∈ congruenceK1 R K v c := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_inv_mem_congruenceK1.solution
