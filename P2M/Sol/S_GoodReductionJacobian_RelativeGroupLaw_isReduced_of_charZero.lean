module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import Theorems.Thm_GoodReductionJacobian_RelativeGroupLaw_isReduced_stalk_one_of_charZero
public import Theorems.Thm_GoodReductionJacobian_RelativeGroupLaw_isReduced_of_isReduced_stalk_one_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_isReduced_of_charZero
attribute [-simp] GoodReductionJacobian.relativeGroupLawOfGrpObj_inv GoodReductionJacobian.relativeGroupLawOfGrpObj_mul GoodReductionJacobian.overHomEquivSchemeHomOver_apply_coe GoodReductionJacobian.relativeGroupLawOfGrpObj_one GoodReductionJacobian.overHomEquivSchemeHomOver_symm_apply_left

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem solution
    (k : Type) [Field k] [CharZero k] {G : Scheme.{0}} (g : G ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType g]
    (L : RelativeGroupLaw k g) :
    IsReduced G := by
  let K : Type := AlgebraicClosure k
  let ι : Spec (CommRingCat.of K) ⟶ Spec (CommRingCat.of k) := Spec.map (CommRingCat.ofHom (algebraMap k K))
  let L' : RelativeGroupLaw K (RelativeGroupLaw.baseChangeStr ι g) := L.baseChange ι
  haveI : LocallyOfFiniteType (RelativeGroupLaw.baseChangeStr ι g) := by
    dsimp only [RelativeGroupLaw.baseChangeStr]; infer_instance
  have he := GoodReductionJacobian.RelativeGroupLaw.isReduced_stalk_one_of_charZero K (RelativeGroupLaw.baseChangeStr ι g) L'
  haveI hred : IsReduced (RelativeGroupLaw.baseChangeScheme ι g) :=
    GoodReductionJacobian.RelativeGroupLaw.isReduced_of_isReduced_stalk_one_of_isAlgClosed K (RelativeGroupLaw.baseChangeStr ι g) L' he

  haveI : Flat g := inferInstance
  haveI : QuasiCompact ι := inferInstance
  haveI : IsSchemeTheoreticallyDominant ι := by
    rw [isSchemeTheoreticallyDominant_iff_isDominant]
    infer_instance
  haveI : IsSchemeTheoreticallyDominant (pullback.fst g ι) := inferInstance
  haveI : QuasiCompact (pullback.fst g ι) := inferInstance
  haveI : IsReduced (pullback g ι) := hred
  exact IsSchemeTheoreticallyDominant.isReduced (pullback.fst g ι)
