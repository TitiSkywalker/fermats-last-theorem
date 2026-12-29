module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_isReduced_residueField_tensorProduct_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing TensorProduct

theorem IsLocalRing.isReduced_residueField_tensorProduct_iff
    {A : Type*} [CommRing A] [IsLocalRing A]
    (R : Type*) [CommRing R] [Algebra A R] :
    IsReduced (ResidueField A ⊗[A] R) ↔ IsReduced (R ⧸ (maximalIdeal A).map (algebraMap A R)) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isReduced_residueField_tensorProduct_iff.solution
