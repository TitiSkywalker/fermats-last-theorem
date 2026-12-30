module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_FunctionFieldWeilPairingDivisorial
public import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
public import Definitions.Def_AlgebraicCurve_BaseChangeGalois
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_DivisorialWeilPairingData_pair_semilinearSmul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem AlgebraicCurve.DivisorialWeilPairingData.pair_semilinearSmul {K F : Type*} [Field K] [Field F] [Algebra K F] {n : ℕ} [NeZero n]
    [HasPrincipalDivisors K F]
    (e : DivisorialWeilPairingData K F n) (g : SemilinearAut K F)
    (x y : Pic0.torsion K F n) :
    e.pair (g • x) (g • y) = SemilinearAut.baseAut g (e.pair x y) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_DivisorialWeilPairingData_pair_semilinearSmul.solution
