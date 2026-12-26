module
public import Mathlib.NumberTheory.NumberField.DedekindZeta
public import P2M.Util
public import P2M.Sol.S_NumberField_dedekindZeta_ne_zero_of_one_lt_re
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem NumberField.dedekindZeta_ne_zero_of_one_lt_re (K : Type*) [Field K]
    [NumberField K] {s : ℂ} (hs : 1 < s.re) :
    NumberField.dedekindZeta K s ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_dedekindZeta_ne_zero_of_one_lt_re.solution
