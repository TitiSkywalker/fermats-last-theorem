module
public import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
public import P2M.Util
public import P2M.Sol.S_NumberField_mixedEmbedding_trace_mixedEmbedding
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField NumberField.mixedEmbedding
open scoped Classical
theorem NumberField.mixedEmbedding.trace_mixedEmbedding
    (K : Type*) [Field K] [NumberField K] (x : K) :
    Algebra.trace ℝ (mixedSpace K) (mixedEmbedding K x) = (Algebra.trace ℚ K x : ℝ) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_trace_mixedEmbedding.solution
