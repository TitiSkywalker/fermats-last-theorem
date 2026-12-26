module
public import Definitions.Def_FLTPrelim_GaloisRep
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_galoisRepIsIrreducible_iff_of_variableChange_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem WeierstrassCurve.galoisRepIsIrreducible_iff_of_variableChange_eq {F : Type*} [Field F] (K : Type*) [Field K] [Algebra F K] [DecidableEq K] {E E' : WeierstrassCurve F} (C : VariableChange F) (hC : C • E = E') (n : ℕ) : Affine.Point.GaloisRepIsIrreducible (K := K) F E n ↔ Affine.Point.GaloisRepIsIrreducible (K := K) F E' n := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_galoisRepIsIrreducible_iff_of_variableChange_eq.solution
