module
public import Definitions.Def_AlgebraicCurve_JacobianH1Autoduality
public import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Pic0_torsion_bijective_of_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicCurve.Pic0.torsion.bijective_of_injective {K F : Type*} [Field K] [Field F] [Algebra K F] {n : ℕ} [NeZero n] [HasEnoughRootsOfUnity K n] [Finite (Pic0.torsion K F n)] (f : Pic0.torsion K F n →+ Additive (HomPic0Gm K F n)) (hf : Function.Injective f) :
    Function.Bijective f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Pic0_torsion_bijective_of_injective.solution
