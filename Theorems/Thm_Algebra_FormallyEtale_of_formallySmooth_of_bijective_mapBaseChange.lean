module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Algebra_FormallyEtale_of_formallySmooth_of_bijective_mapBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Algebra.FormallyEtale.of_formallySmooth_of_bijective_mapBaseChange
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Algebra S T] [IsScalarTower R S T]
    [Algebra.FormallySmooth R T]
    (h : Function.Bijective (KaehlerDifferential.mapBaseChange R S T)) :
    Algebra.FormallyEtale S T := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallyEtale_of_formallySmooth_of_bijective_mapBaseChange.solution
