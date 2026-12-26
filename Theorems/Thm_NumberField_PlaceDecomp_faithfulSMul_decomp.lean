module
public import Mathlib
public import Definitions.Def_NumberField_PlaceDecompositionAction
public import P2M.Util
public import P2M.Sol.S_NumberField_PlaceDecomp_faithfulSMul_decomp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open scoped NumberField.PlaceDecomp
theorem NumberField.PlaceDecomp.faithfulSMul_decomp (E K : Type) [Field E] [Field K] [NumberField K] [Algebra E K]
    (w : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K)) :
    FaithfulSMul (NumberField.PlaceDecomp.decomp E K w) (w.adicCompletion K) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_PlaceDecomp_faithfulSMul_decomp.solution
