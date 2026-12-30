module
public import Definitions.Def_NormIndex_AdmissibleExpOfDegree
public import Mathlib.Data.Fintype.Units
public import Mathlib.LinearAlgebra.FreeModule.IdealQuotient
public import Mathlib.RingTheory.ClassGroup
public import P2M.Util
public import P2M.Sol.S_NumberField_NormIndex_IsAdmissibleModulusOfDegree_of_dvd_degree
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField NumberField.NormIndex

universe u v

theorem NumberField.NormIndex.IsAdmissibleModulusOfDegree.of_dvd_degree
    (K : Type u) (L : Type v) [Field K] [NumberField K] [Field L] [Algebra K L]
    {m n : ℕ} (hmn : m ∣ n) (hn : n ≠ 0) {𝔣 : Ideal (𝓞 K)}
    (h : IsAdmissibleModulusOfDegree K L n 𝔣) : IsAdmissibleModulusOfDegree K L m 𝔣 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_NormIndex_IsAdmissibleModulusOfDegree_of_dvd_degree.solution
