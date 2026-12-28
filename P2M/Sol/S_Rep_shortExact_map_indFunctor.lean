module

public import Mathlib
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_RelationModule
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_shortExact_map_indFunctor

set_option autoImplicit false
set_option maxHeartbeats 3200000
open CategoryTheory NumberField IsDedekindDomain M4aHerbrand ExtCitation

open CategoryTheory.Limits in
theorem solution
    {G : Type} [Group G] [Fintype G] (H : Subgroup G) {T₀ : ShortComplex (Rep ℤ ↥H)} (hT₀ : T₀.ShortExact) :
    (T₀.map (Rep.indFunctor ℤ H.subtype)).ShortExact := by
  classical
  haveI : H.FiniteIndex := inferInstance
  haveI : PreservesLimitsOfSize.{0, 0} (Rep.indFunctor ℤ H.subtype) := (Rep.resIndAdjunction ℤ H).rightAdjoint_preservesLimits
  haveI : PreservesColimitsOfSize.{0, 0} (Rep.indFunctor ℤ H.subtype) := (Rep.indResAdjunction ℤ H.subtype).leftAdjoint_preservesColimits
  exact hT₀.map_of_exact (Rep.indFunctor ℤ H.subtype)

end S_Rep_shortExact_map_indFunctor
end P2MW
end

-- merged from Theorems/Thm_Rep_shortExact_map_indFunctor.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open CategoryTheory NumberField IsDedekindDomain M4aHerbrand ExtCitation

theorem Rep.shortExact_map_indFunctor
    {G : Type} [Group G] [Fintype G] (H : Subgroup G) {T₀ : ShortComplex (Rep ℤ ↥H)} (hT₀ : T₀.ShortExact) :
    (T₀.map (Rep.indFunctor ℤ H.subtype)).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_Rep_shortExact_map_indFunctor.solution

end
