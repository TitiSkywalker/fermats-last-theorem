module
public import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
public import P2M.Util
public import P2M.Sol.S_NumberField_mixedEmbedding_traceForm_mixedSpace_nondegenerate
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField NumberField.mixedEmbedding
open scoped Classical
theorem NumberField.mixedEmbedding.traceForm_mixedSpace_nondegenerate
    (K : Type*) [Field K] [NumberField K] :
    (Algebra.traceForm ℝ (mixedSpace K)).Nondegenerate := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_traceForm_mixedSpace_nondegenerate.solution
