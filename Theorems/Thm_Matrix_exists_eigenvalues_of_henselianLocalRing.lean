module
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.RingTheory.Henselian
public import P2M.Util
public import P2M.Sol.S_Matrix_exists_eigenvalues_of_henselianLocalRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.exists_eigenvalues_of_henselianLocalRing {A : Type*} [CommRing A] [IsLocalRing A]
    [HenselianLocalRing A] (M : Matrix (Fin 2) (Fin 2) A) {α β : IsLocalRing.ResidueField A}
    (hne : α ≠ β) (htr : IsLocalRing.residue A M.trace = α + β)
    (hdet : IsLocalRing.residue A M.det = α * β) :
    ∃ a b : A, M.trace = a + b ∧ M.det = a * b ∧ IsUnit (a - b) ∧
      IsLocalRing.residue A a = α ∧ IsLocalRing.residue A b = β := by p2m_exact_reverting @_root_.P2MW.S_Matrix_exists_eigenvalues_of_henselianLocalRing.solution
