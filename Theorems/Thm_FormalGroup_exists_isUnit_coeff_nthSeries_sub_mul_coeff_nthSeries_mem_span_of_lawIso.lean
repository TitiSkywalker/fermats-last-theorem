module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_exists_isUnit_coeff_nthSeries_sub_mul_coeff_nthSeries_mem_span_of_lawIso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] FormalGroup.DrinfeldLevel.mk.sizeOf_spec FormalGroup.DrinfeldLevel.mk.injEq

set_option autoImplicit false

universe u

open FormalGroup

theorem FormalGroup.exists_isUnit_coeff_nthSeries_sub_mul_coeff_nthSeries_mem_span_of_lawIso
    {R : Type u} [CommRing R] (q : ℕ) [Fact q.Prime]
    (F F' : FormalGroup R) [F.IsComm] [F'.IsComm] (ψ : FormalGroup.LawIso F' F) :
    ∃ w : R, IsUnit w ∧
      PowerSeries.coeff q (F.nthSeries q) - w * PowerSeries.coeff q (F'.nthSeries q) ∈ Ideal.span {(q : R)} := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_exists_isUnit_coeff_nthSeries_sub_mul_coeff_nthSeries_mem_span_of_lawIso.solution
