module
public import Mathlib
public import Definitions.Def_PDivisibleGroup_Points
public import P2M.Util
public import P2M.Sol.S_PDivisibleGroup_isOpen_setOf_restrictScalars_smul_points_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PDivisibleGroup.isOpen_setOf_restrictScalars_smul_points_eq
    {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h)
    (K L : Type) [Field K] [Field L] [Algebra R K] [Algebra R L] [Algebra K L]
    [IsScalarTower R K L] [Algebra.IsAlgebraic K L] (z : G.Points L) :
    IsOpen {σ : L ≃ₐ[K] L | σ.restrictScalars R • z = z} := by p2m_exact_reverting @_root_.P2MW.S_PDivisibleGroup_isOpen_setOf_restrictScalars_smul_points_eq.solution
