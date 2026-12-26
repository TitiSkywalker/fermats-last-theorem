module
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_Pic0_subsingleton_of_forall_isPrincipal

open IsDedekindDomain WithZero IsLocalRing

noncomputable section

end

open AlgebraicCurve in
theorem solution (K F : Type*) [Field K] [Field F] [Algebra K F]
    (h : ∀ D : Divisor K F, Divisor.degree D = 0 → D.IsPrincipal) :
    Subsingleton (Pic0 K F) :=
  (QuotientAddGroup.subsingleton_iff.trans AddSubgroup.addSubgroupOf_eq_top).mpr
    fun D hD => Divisor.mem_principal.mpr (h D hD)
