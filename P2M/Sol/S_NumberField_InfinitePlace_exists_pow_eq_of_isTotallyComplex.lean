module

public import Mathlib
public import P2M.Util
public import Definitions.Def_GaloisRep_CompletionBridge
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_GaloisRep_ComplexConjugation
public import Definitions.Def_NumberField_PlaceDecompositionAction
public import Definitions.Def_NumberField_ArchimedeanIdeleModule
public import Definitions.Def_GroupCohomology_GaloisUnitsInflation
public import Definitions.Def_GroupCohomology_ContinuousH1

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_InfinitePlace_exists_pow_eq_of_isTotallyComplex

set_option autoImplicit false

open NumberField

open NumberField in

theorem solution
    (K : Type) [Field K] [NumberField K] [IsTotallyComplex K] (w : InfinitePlace K) (u : (w.Completion)ˣ) (n : ℕ) (hn : 0 < n) :
    ∃ v : (w.Completion)ˣ, v ^ n = u := by

  let e : w.Completion ≃+* ℂ :=
    InfinitePlace.Completion.ringEquivComplexOfIsComplex (IsTotallyComplex.isComplex w)

  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (e (u : w.Completion)) hn
  have hz0 : z ≠ 0 := by
    intro h0
    rw [h0, zero_pow hn.ne'] at hz
    exact (e.map_ne_zero_iff.2 u.ne_zero) hz.symm
  have hv0 : e.symm z ≠ 0 := fun h => hz0 (by simpa using congrArg e h)
  refine ⟨Units.mk0 (e.symm z) hv0, Units.ext ?_⟩
  change (e.symm z) ^ n = (u : w.Completion)
  apply e.injective
  rw [map_pow, e.apply_symm_apply, hz]

end S_NumberField_InfinitePlace_exists_pow_eq_of_isTotallyComplex
end P2MW
end

-- merged from Theorems/Thm_NumberField_InfinitePlace_exists_pow_eq_of_isTotallyComplex.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000
open CategoryTheory NumberField IsDedekindDomain ExtCitation
open scoped NumberField.PlaceDecomp NumberField.InfPlaceDecomp

theorem NumberField.InfinitePlace.exists_pow_eq_of_isTotallyComplex
    (K : Type) [Field K] [NumberField K] [IsTotallyComplex K] (w : InfinitePlace K) (u : (w.Completion)ˣ) (n : ℕ) (hn : 0 < n) :
    ∃ v : (w.Completion)ˣ, v ^ n = u := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfinitePlace_exists_pow_eq_of_isTotallyComplex.solution

end
