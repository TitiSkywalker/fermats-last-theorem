module
public import Mathlib.FieldTheory.PurelyInseparable.Basic
public import Mathlib.FieldTheory.SeparableClosure
public import P2M.Util
public import P2M.Sol.S_Algebra_IsSeparable_of_coprime_finrank_expChar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Algebra.IsSeparable.of_coprime_finrank_expChar (F E : Type*) [Field F] [Field E] [Algebra F E]
    [FiniteDimensional F E] (q : ℕ) [ExpChar F q] (h : Nat.Coprime (Module.finrank F E) q) :
    Algebra.IsSeparable F E := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsSeparable_of_coprime_finrank_expChar.solution
