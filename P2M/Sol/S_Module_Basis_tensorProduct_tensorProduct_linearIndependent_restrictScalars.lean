module

public import Mathlib.RingTheory.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.LinearIndependent.Basic
public import Mathlib.Algebra.Algebra.Defs
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Module_Basis_tensorProduct_tensorProduct_linearIndependent_restrictScalars

open scoped TensorProduct

theorem solution
    (R : Type) (K : Type) (A : Type) [CommRing R] [CommRing K] [Algebra R K] [CommRing A]
    [Algebra K A] [Algebra R A] [IsScalarTower R K A]
    (hinj : Function.Injective (algebraMap R K))
    {n : ℕ} (b : Module.Basis (Fin n) K A) :
    LinearIndependent R ((b.tensorProduct (b.tensorProduct b)) :
      Fin n × Fin n × Fin n → A ⊗[K] (A ⊗[K] A)) :=
  (b.tensorProduct (b.tensorProduct b)).linearIndependent.restrict_scalars
    (Algebra.algebraMap_eq_smul_one' (R := R) (A := K) ▸ hinj)

end S_Module_Basis_tensorProduct_tensorProduct_linearIndependent_restrictScalars
end P2MW
end

-- merged from Theorems/Thm_Module_Basis_tensorProduct_tensorProduct_linearIndependent_restrictScalars.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct
theorem Module.Basis.tensorProduct_tensorProduct_linearIndependent_restrictScalars
    (R : Type) (K : Type) (A : Type) [CommRing R] [CommRing K] [Algebra R K] [CommRing A]
    [Algebra K A] [Algebra R A] [IsScalarTower R K A]
    (hinj : Function.Injective (algebraMap R K))
    {n : ℕ} (b : Module.Basis (Fin n) K A) :
    LinearIndependent R ((b.tensorProduct (b.tensorProduct b)) :
      Fin n × Fin n × Fin n → A ⊗[K] (A ⊗[K] A)) := by p2m_exact_reverting @_root_.P2MW.S_Module_Basis_tensorProduct_tensorProduct_linearIndependent_restrictScalars.solution

end
