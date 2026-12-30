module
public import Definitions.Def_AutomorphicForm_GL2TwistedOrbitalTransforms
public import Definitions.Def_AutomorphicForm_GL2TwistedMonomialFibres
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_GL2Twisted_twistedTransforms_monomialInput_eq_fibreSides
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Analysis.SpecialFunctions.PolarCoord
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
public import Mathlib.MeasureTheory.Integral.IntegralEqImproper
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AutomorphicForm.GL2Twisted

theorem
AutomorphicForm.GL2Twisted.twistedTransforms_monomialInput_eq_fibreSides
    (i l : ℕ) (c : ℝ → ℂ) (hc : Continuous c) (hcs : HasCompactSupport c) (a₁ a₂ r θ : ℝ)
    (ha₁ : 0 < a₁) (ha₂ : 0 < a₂) (hr : 0 < r) (hθ : θ ∈ Set.Ioo (0 : ℝ) Real.pi) :
    twistedSplitTransform (fun g : GL (Fin 2) ℂ => c (invFrobSq g) * ((monomialInput i l g : ℝ) : ℂ)) a₁ a₂ =
        splitFibreSide i l c a₁ a₂ ∧
    twistedEllipticTransform (fun g : GL (Fin 2) ℂ => c (invFrobSq g) * ((monomialInput i l g : ℝ) : ℂ)) r θ =
        ellipticFibreSide i l c r θ := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_GL2Twisted_twistedTransforms_monomialInput_eq_fibreSides.solution
