module
public import Mathlib.RingTheory.AdicCompletion.Functoriality
public import Mathlib.RingTheory.AdicCompletion.Noetherian
public import Mathlib.RingTheory.LocalRing.RingHom.Basic
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.BigOperators.Pi
public import P2M.Util
public import P2M.Sol.S_Module_Finite_of_finite_quotient_map_maximalIdeal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v
theorem Module.Finite.of_finite_quotient_map_maximalIdeal
    {𝒪 : Type u} {A : Type v} [CommRing 𝒪] [IsLocalRing 𝒪] [IsPrecomplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    [CommRing A] [Algebra 𝒪 A] [IsLocalRing A] [IsHausdorff (IsLocalRing.maximalIdeal A) A]
    [IsLocalHom (algebraMap 𝒪 A)]
    (hfin : Module.Finite 𝒪 (A ⧸ (IsLocalRing.maximalIdeal 𝒪).map (algebraMap 𝒪 A))) :
    Module.Finite 𝒪 A := by p2m_exact_reverting @_root_.P2MW.S_Module_Finite_of_finite_quotient_map_maximalIdeal.solution
