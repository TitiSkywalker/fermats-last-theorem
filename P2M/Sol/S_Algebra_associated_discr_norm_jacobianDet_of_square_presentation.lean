module

public import Mathlib
public import Definitions.Def_PDivisibleGroup_Basic
public import Definitions.Def_PDivisibleGroup_Points
public import Definitions.Def_PDivisibleGroup_Dimension
public import Definitions.Def_PadicAlgCl_RingOfIntegers
public import P2M.Sol.S_Algebra_exists_dual_bijective_mul_and_trace_eq_jacobianDet_mul_of_square_presentation
public import P2M.Sol.S_Algebra_det_dual_mul_mul_eq_norm_mul_det
public import P2M.Sol.S_Algebra_isUnit_det_dual_mul_of_bijective
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_associated_discr_norm_jacobianDet_of_square_presentation

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {R : Type} [CommRing R] [IsDomain R] [IsNoetherianRing R] {A : Type} [CommRing A] [Algebra R A]
    [Module.Free R A] [Module.Finite R A]
    {ι : Type} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι R A)
    {m : ℕ} (f : Fin m → MvPolynomial (Fin m) R)
    (e : (MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) ≃ₐ[R] A) :
    Associated (Algebra.discr R b) (Algebra.norm R (e (Ideal.Quotient.mk _ (Matrix.det (Matrix.of fun i j => MvPolynomial.pderiv j (f i)))))) := by
  classical

  haveI : Module.Free R (MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) := Module.Free.of_equiv e.toLinearEquiv.symm
  haveI : Module.Finite R (MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) := Module.Finite.equiv e.toLinearEquiv.symm

  obtain ⟨τ, hτbij, htr⟩ :=
    Algebra.exists_dual_bijective_mul_and_trace_eq_jacobianDet_mul_of_square_presentation R f
  set J : MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f) :=
    Ideal.Quotient.mk (Ideal.span (Set.range f)) (Matrix.det (Matrix.of fun i j => MvPolynomial.pderiv j (f i))) with hJ

  let b' : Module.Basis ι R (MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) := b.map e.toLinearEquiv.symm
  have hb' : ∀ i, b' i = e.symm (b i) := fun i => by simp [b']

  have hdisc : Algebra.discr R b = (Matrix.of fun i j => τ (J * b' i * b' j)).det := by
    rw [Algebra.discr_eq_discr_of_algEquiv b e.symm, Algebra.discr_def]
    congr 1
    ext i j
    rw [Algebra.traceMatrix_apply, Algebra.traceForm_apply, Matrix.of_apply, htr, mul_assoc]
    simp only [Function.comp_apply, hb']

  have hnorm : Algebra.norm R (e J) = Algebra.norm R J := Algebra.norm_eq_of_algEquiv e J
  rw [hdisc, Algebra.det_dual_mul_mul_eq_norm_mul_det R _ b' τ J]
  show Associated (Algebra.norm R J * (Matrix.of fun i j => τ (b' i * b' j)).det) (Algebra.norm R (e _))
  rw [hnorm]
  obtain ⟨u, hu⟩ := Algebra.isUnit_det_dual_mul_of_bijective R _ b' τ hτbij
  rw [← hu]
  exact (associated_mul_unit_right (Algebra.norm R J) u u.isUnit).symm

end S_Algebra_associated_discr_norm_jacobianDet_of_square_presentation
end P2MW
end

-- merged from Theorems/Thm_Algebra_associated_discr_norm_jacobianDet_of_square_presentation.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.associated_discr_norm_jacobianDet_of_square_presentation
    {R : Type} [CommRing R] [IsDomain R] [IsNoetherianRing R] {A : Type} [CommRing A] [Algebra R A]
    [Module.Free R A] [Module.Finite R A]
    {ι : Type} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι R A)
    {m : ℕ} (f : Fin m → MvPolynomial (Fin m) R)
    (e : (MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) ≃ₐ[R] A) :
    Associated (Algebra.discr R b) (Algebra.norm R (e (Ideal.Quotient.mk _ (Matrix.det (Matrix.of fun i j => MvPolynomial.pderiv j (f i)))))) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_associated_discr_norm_jacobianDet_of_square_presentation.solution

end
