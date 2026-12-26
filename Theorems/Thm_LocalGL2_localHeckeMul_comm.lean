module
public import Mathlib
public import Definitions.Def_LocalLanglands_CartanDecomposition
public import Definitions.Def_LocalLanglands_HeckePair
public import Definitions.Def_LocalLanglands_GelfandInvolution
public import Definitions.Def_LocalLanglands_LocalHeckeInstance
public import P2M.Util
public import P2M.Sol.S_LocalGL2_localHeckeMul_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Matrix LocalGL2 HeckePair
theorem LocalGL2.localHeckeMul_comm
    {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    {R₀ : Type*} [CommRing R₀]
    (f₁ f₂ : HeckePair.HeckeAlgebra (integralSubgroup R K) R₀) :
    f₁ * f₂ = f₂ * f₁ := by p2m_exact_reverting @_root_.P2MW.S_LocalGL2_localHeckeMul_comm.solution
