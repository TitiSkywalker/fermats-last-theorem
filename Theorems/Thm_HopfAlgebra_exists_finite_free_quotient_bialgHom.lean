module
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Bialgebra.Hom
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Finiteness.Basic
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_exists_finite_free_quotient_bialgHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w
theorem HopfAlgebra.exists_finite_free_quotient_bialgHom
    (R : Type u) (A : Type v) [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    [CommRing A] [HopfAlgebra R A] [Module.Finite R A] :
    ∃ (B : Type v) (_ : CommRing B) (_ : HopfAlgebra R B) (π : A →ₐc[R] B),
      Module.Finite R B ∧ Module.Free R B ∧ Module.Flat R B ∧
      (Coalgebra.IsCocomm R A → Coalgebra.IsCocomm R B) ∧
      Function.Surjective ⇑π ∧
      ∀ (L : Type w) [CommRing L] [Algebra R L] [Module.IsTorsionFree R L],
        Function.Bijective (fun f : B →ₐ[R] L => f.comp (π : A →ₐ[R] B)) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_finite_free_quotient_bialgHom.solution
