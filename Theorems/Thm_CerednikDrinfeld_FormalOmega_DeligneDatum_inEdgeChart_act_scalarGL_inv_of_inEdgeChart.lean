module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_inv_of_inEdgeChart
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

theorem CerednikDrinfeld.FormalOmega.DeligneDatum.inEdgeChart_act_scalarGL_inv_of_inEdgeChart
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K]
    (π : 𝒪) (hπ : Irreducible π) (c : Kˣ) (hc : (c : K) = algebraMap 𝒪 K π)
    {B : Type} [CommRing B] [Algebra 𝒪 B]
    (d : DeligneDatum (K := K) π B) (M' M : FullLattice 𝒪 K) (hd : d.InEdgeChart π M' M) :
    d.InEdgeChart π M (FullLattice.act (scalarGL c⁻¹) M') := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_inv_of_inEdgeChart.solution
