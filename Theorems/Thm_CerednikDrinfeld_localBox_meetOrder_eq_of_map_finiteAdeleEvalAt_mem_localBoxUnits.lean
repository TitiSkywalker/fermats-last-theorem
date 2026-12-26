module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_ClassSetGraph
public import Definitions.Def_Submodule_LocalBox
public import Definitions.Def_CerednikDrinfeld_CosetGraphAtPrime
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_localBox_meetOrder_eq_of_map_finiteAdeleEvalAt_mem_localBoxUnits
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul LocalGL2.swapUnit_val

set_option autoImplicit false

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

theorem CerednikDrinfeld.localBox_meetOrder_eq_of_map_finiteAdeleEvalAt_mem_localBoxUnits
    {a b : ℚ} (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (u : HeightOneSpectrum (𝓞 ℚ)) (n : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hn : Units.map (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits R u) :
    Submodule.localBox (CerednikDrinfeld.meetOrder R n) u = Submodule.localBox R u := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_map_finiteAdeleEvalAt_mem_localBoxUnits.solution
