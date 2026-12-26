module
public import Mathlib
public import Definitions.Def_RingTheory_AffineDilatation
public import P2M.Util
public import P2M.Sol.S_AffineDilatation_isSMulRegular_and_map_eq_span_singleton
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem AffineDilatation.isSMulRegular_and_map_eq_span_singleton
    {A : Type u} [CommRing A] (I : Ideal A) (a : A) (ha : a ∈ I) :
    IsSMulRegular (AffineDilatation.Ring I a) a ∧
      I.map (algebraMap A (AffineDilatation.Ring I a)) =
        Ideal.span {algebraMap A (AffineDilatation.Ring I a) a} := by p2m_exact_reverting @_root_.P2MW.S_AffineDilatation_isSMulRegular_and_map_eq_span_singleton.solution
