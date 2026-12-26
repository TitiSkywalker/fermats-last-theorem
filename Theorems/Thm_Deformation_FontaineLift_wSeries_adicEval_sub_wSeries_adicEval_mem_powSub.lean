module
public import Mathlib
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_WittVectorHom
public import Definitions.Def_Dieudonne_WittHomColimit
public import Definitions.Def_Dieudonne_FontaineHodge
public import Definitions.Def_Dieudonne_UnipotentWittCovector
public import Definitions.Def_Dieudonne_FontaineFunctor
public import Definitions.Def_MvFormalGroup_BasicV2
public import Definitions.Def_MvFormalGroup_EndRingV2
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_PointsV2
public import P2M.Util
public import P2M.Sol.S_Deformation_FontaineLift_wSeries_adicEval_sub_wSeries_adicEval_mem_powSub
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

theorem Deformation.FontaineLift.wSeries_adicEval_sub_wSeries_adicEval_mem_powSub
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] {d : ℕ}
    (a : ℕ → MvPowerSeries (Fin d) 𝓞) (ha : ∀ n, MvPowerSeries.constantCoeff (a n) = 0)
    (g : Type v) [CommRing g] [Algebra 𝓞 g] (hpg : (p : g) ∈ nonZeroDivisors g)
    [IsAdicComplete (Ideal.span {(p : g)}) g]
    (x x' : Fin d → g) (hx : ∀ j, x j ∈ (Ideal.span {(p : g)}).radical)
    (hx' : ∀ j, x' j ∈ (Ideal.span {(p : g)}).radical)
    (r : ℕ) (hr : 1 ≤ r) (hxx' : ∀ j, x j - x' j ∈ Ideal.span {(p : g) ^ r}) :
    Deformation.PLoc.wSeries p (fun n => MvFormalGroup.adicEval (Ideal.span {(p : g)}) x (a n)) -
        Deformation.PLoc.wSeries p (fun n => MvFormalGroup.adicEval (Ideal.span {(p : g)}) x' (a n)) ∈
      Deformation.PLoc.powSub p g r := by p2m_exact_reverting @_root_.P2MW.S_Deformation_FontaineLift_wSeries_adicEval_sub_wSeries_adicEval_mem_powSub.solution
