module
public import Mathlib.RingTheory.Etale.Field
public import Mathlib.RingTheory.Etale.Pi
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Galois.Infinite
public import Mathlib.FieldTheory.AbsoluteGaloisGroup
public import P2M.Util
public import P2M.Sol.S_Algebra_Etale_eq_of_forall_algHom_apply_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Algebra.Etale.eq_of_forall_algHom_apply_eq
    {K : Type*} [Field K] {Ω : Type*} [Field Ω] [Algebra K Ω] [IsAlgClosed Ω]
    {B : Type*} [CommRing B] [Algebra K B] [Algebra.Etale K B]
    {x y : B} (h : ∀ χ : B →ₐ[K] Ω, χ x = χ y) : x = y := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_eq_of_forall_algHom_apply_eq.solution
