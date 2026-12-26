module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_frobSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instTopologicallyFGOfFiniteType

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem CerednikDrinfeld.FormalODModule.hasKernelOfDegree_frobSeries
    {r : ℕ} [Fact r.Prime] (B : Type) [CommRing B] [IsNoetherianRing B] (k : ℕ) :
    FormalODModule.HasKernelOfDegree (Rigidified.frobSeries (p := r) B k) (r ^ (2 * k)) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_frobSeries.solution
