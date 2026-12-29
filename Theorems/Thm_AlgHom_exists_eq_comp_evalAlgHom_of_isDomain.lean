module
public import Mathlib.RingTheory.Etale.Field
public import Mathlib.RingTheory.Etale.Pi
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Galois.Infinite
public import Mathlib.FieldTheory.AbsoluteGaloisGroup
public import P2M.Util
public import P2M.Sol.S_AlgHom_exists_eq_comp_evalAlgHom_of_isDomain
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgHom.exists_eq_comp_evalAlgHom_of_isDomain
    {K : Type*} [Field K] {Ω : Type*} [CommRing Ω] [Algebra K Ω] [IsDomain Ω]
    {J : Type*} [_root_.Finite J] {A : J → Type*} [∀ j, CommRing (A j)] [∀ j, Algebra K (A j)]
    (φ : (Π j, A j) →ₐ[K] Ω) :
    ∃ (j : J) (φ₀ : A j →ₐ[K] Ω), φ = φ₀.comp (Pi.evalAlgHom K A j) := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_exists_eq_comp_evalAlgHom_of_isDomain.solution
