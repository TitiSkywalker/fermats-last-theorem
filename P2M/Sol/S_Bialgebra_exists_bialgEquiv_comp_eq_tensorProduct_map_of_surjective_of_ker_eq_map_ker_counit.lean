import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_exists_bialgEquiv_comp_eq_tensorProduct_map_of_surjective_of_ker_eq_map_ker_counit

set_option autoImplicit false

open scoped TensorProduct

namespace CokernelBaseChange

section
variable {R : Type*} [CommRing R] {S : Type*} [CommRing S] [Algebra R S]
  {B C : Type*} [CommRing B] [CommRing C] [Algebra R B] [Algebra R C]

theorem map_id_apply_eq (g : B →ₐ[R] C) (x : S ⊗[R] B) :
    Algebra.TensorProduct.map (AlgHom.id S S) g x = Algebra.TensorProduct.map (AlgHom.id R S) g x := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul s b => simp
  | add x y hx hy => simp [map_add, hx, hy]

private theorem _root_.Ideal.map_algHom_eq_map_ringHom {X Y : Type*} [Semiring X] [Semiring Y] [Algebra R X] [Algebra R Y]
    (f : X →ₐ[R] Y) (I : Ideal X) : Ideal.map f I = Ideal.map (f : X →+* Y) I := rfl

p2m_alias "P2MW.S_Bialgebra_exists_bialgEquiv_comp_eq_tensorProduct_map_of_surjective_of_ker_eq_map_ker_counit.Ideal.map_algHom_eq_map_ringHom" "Ideal.map_algHom_eq_map_ringHom"
theorem ker_map_id_eq (g : B →ₐ[R] C) :
    RingHom.ker (Algebra.TensorProduct.map (AlgHom.id S S) g) = RingHom.ker (Algebra.TensorProduct.map (AlgHom.id R S) g) := by
  ext x
  simp only [RingHom.mem_ker]
  change Algebra.TensorProduct.map (AlgHom.id S S) g x = 0 ↔ Algebra.TensorProduct.map (AlgHom.id R S) g x = 0
  rw [map_id_apply_eq]

theorem algHom_eq_of_comp_eq {X Y Z : Type*} [Semiring X] [Semiring Y] [Semiring Z] [Algebra S X] [Algebra S Y] [Algebra S Z]
    (π : X →ₐ[S] Y) (hπ : Function.Surjective π) (f g : Y →ₐ[S] Z) (h : f.comp π = g.comp π) : f = g := by
  ext t
  obtain ⟨x, rfl⟩ := hπ t
  exact DFunLike.congr_fun h x

end

section
variable {R : Type*} [CommRing R] (S : Type*) [CommRing S] [Algebra R S] {B : Type*} [CommRing B] [Bialgebra R B]

theorem ker_counitAlgHom_baseChange :
    RingHom.ker (Bialgebra.counitAlgHom S (S ⊗[R] B)) =
      (RingHom.ker (Bialgebra.counitAlgHom R B)).map (Algebra.TensorProduct.includeRight : B →ₐ[R] S ⊗[R] B) := by
  have hsurj : Function.Surjective (Bialgebra.counitAlgHom R B) := fun r =>
    ⟨algebraMap R B r, by rw [Bialgebra.counitAlgHom_apply, Bialgebra.counit_algebraMap]⟩
  rw [← Algebra.TensorProduct.lTensor_ker (A := S) (Bialgebra.counitAlgHom R B) hsurj]
  ext x
  simp only [RingHom.mem_ker]
  rw [Bialgebra.TensorProduct.counitAlgHom_def]
  change (Algebra.TensorProduct.rid R S S) (Algebra.TensorProduct.map (Bialgebra.counitAlgHom S S) (Bialgebra.counitAlgHom R B) x) = 0 ↔
    Algebra.TensorProduct.map (AlgHom.id R S) (Bialgebra.counitAlgHom R B) x = 0
  rw [map_eq_zero_iff _ (Algebra.TensorProduct.rid R S S).injective]
  have h1 : Bialgebra.counitAlgHom S S = AlgHom.id S S := AlgHom.ext fun _ => rfl
  rw [h1, map_id_apply_eq]

end

end CokernelBaseChange

open Bialgebra in
open CokernelBaseChange in

theorem solution
    {R : Type*} [CommRing R] (S : Type*) [CommRing S] [Algebra R S]
    {B C H : Type*} [CommRing B] [CommRing C] [CommRing H] [Bialgebra R B] [Bialgebra R C] [Bialgebra R H]
    (ψ : B →ₐc[R] C) (q : C →ₐc[R] H) (hq : Function.Surjective q)
    (hkerq : RingHom.ker (q : C →+* H) = Ideal.map (ψ : B →ₐ[R] C) (RingHom.ker (Bialgebra.counitAlgHom R B)))
    {T : Type*} [CommRing T] [Bialgebra S T]
    (π : S ⊗[R] C →ₐc[S] T) (hπ : Function.Surjective π)
    (hkerπ : RingHom.ker (π : S ⊗[R] C →ₐ[S] T) =
      Ideal.map (Bialgebra.TensorProduct.map (BialgHom.id S S) ψ : S ⊗[R] B →ₐ[S] S ⊗[R] C)
        (RingHom.ker (Bialgebra.counitAlgHom S (S ⊗[R] B)))) :
    ∃ e : T ≃ₐc[S] S ⊗[R] H, ∀ x : S ⊗[R] C, e (π x) = Bialgebra.TensorProduct.map (BialgHom.id S S) q x := by
  classical

  set Q : S ⊗[R] C →ₐ[S] S ⊗[R] H := (Bialgebra.TensorProduct.map (BialgHom.id S S) q : S ⊗[R] C →ₐ[S] S ⊗[R] H) with hQ
  have hQdef : Q = Algebra.TensorProduct.map (AlgHom.id S S) (q : C →ₐ[R] H) := rfl
  have hQsurj : Function.Surjective Q := by
    rw [hQdef]
    intro y
    induction y using TensorProduct.induction_on with
    | zero => exact ⟨0, map_zero _⟩
    | tmul s h =>
        obtain ⟨c, rfl⟩ := hq h
        exact ⟨s ⊗ₜ c, by simp⟩
    | add x y hx hy =>
        obtain ⟨a, rfl⟩ := hx; obtain ⟨b, rfl⟩ := hy
        exact ⟨a + b, map_add _ _ _⟩
  have hkerQ : RingHom.ker Q = RingHom.ker (π : S ⊗[R] C →ₐ[S] T) := by
    rw [hQdef, ker_map_id_eq, Algebra.TensorProduct.lTensor_ker _ hq]
    change Ideal.map _ (RingHom.ker (q : C →+* H)) = _
    rw [hkerq, hkerπ, ker_counitAlgHom_baseChange]
    simp only [Ideal.map_algHom_eq_map_ringHom, Ideal.map_map]
    congr 1

  let eAlg : T ≃ₐ[S] S ⊗[R] H :=
    (Ideal.quotientKerAlgEquivOfSurjective hπ).symm.trans
      ((Ideal.quotientEquivAlgOfEq S hkerQ.symm).trans (Ideal.quotientKerAlgEquivOfSurjective hQsurj))
  have heAlg : ∀ x, eAlg (π x) = Q x := by
    intro x
    simp only [eAlg, AlgEquiv.trans_apply]
    rw [show (π x) = (π : S ⊗[R] C →ₐ[S] T) x from rfl, Ideal.quotientKerAlgEquivOfSurjective_symm_apply,
      Ideal.quotientEquivAlgOfEq_mk, Ideal.quotientKerAlgEquivOfSurjective_mk]
  have heAlg' : (eAlg : T →ₐ[S] S ⊗[R] H).comp (π : S ⊗[R] C →ₐ[S] T) = Q := AlgHom.ext heAlg
  refine ⟨BialgEquiv.ofAlgEquiv eAlg ?_ ?_, fun x => heAlg x⟩
  · apply algHom_eq_of_comp_eq (π : S ⊗[R] C →ₐ[S] T) hπ
    rw [AlgHom.comp_assoc, heAlg', hQ, BialgHom.counitAlgHom_comp, BialgHom.counitAlgHom_comp]
  · apply algHom_eq_of_comp_eq (π : S ⊗[R] C →ₐ[S] T) hπ
    rw [AlgHom.comp_assoc, AlgHom.comp_assoc, heAlg', ← BialgHom.map_comp_comulAlgHom, ← AlgHom.comp_assoc,
      ← Algebra.TensorProduct.map_comp, heAlg', hQ, BialgHom.map_comp_comulAlgHom]

end S_Bialgebra_exists_bialgEquiv_comp_eq_tensorProduct_map_of_surjective_of_ker_eq_map_ker_counit
end P2MW

-- merged from Theorems/Thm_Bialgebra_exists_bialgEquiv_comp_eq_tensorProduct_map_of_surjective_of_ker_eq_map_ker_counit.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Bialgebra.exists_bialgEquiv_comp_eq_tensorProduct_map_of_surjective_of_ker_eq_map_ker_counit
    {R : Type*} [CommRing R] (S : Type*) [CommRing S] [Algebra R S]
    {B C H : Type*} [CommRing B] [CommRing C] [CommRing H] [Bialgebra R B] [Bialgebra R C] [Bialgebra R H]
    (ψ : B →ₐc[R] C) (q : C →ₐc[R] H) (hq : Function.Surjective q)
    (hkerq : RingHom.ker (q : C →+* H) = Ideal.map (ψ : B →ₐ[R] C) (RingHom.ker (Bialgebra.counitAlgHom R B)))
    {T : Type*} [CommRing T] [Bialgebra S T]
    (π : S ⊗[R] C →ₐc[S] T) (hπ : Function.Surjective π)
    (hkerπ : RingHom.ker (π : S ⊗[R] C →ₐ[S] T) =
      Ideal.map (Bialgebra.TensorProduct.map (BialgHom.id S S) ψ : S ⊗[R] B →ₐ[S] S ⊗[R] C)
        (RingHom.ker (Bialgebra.counitAlgHom S (S ⊗[R] B)))) :
    ∃ e : T ≃ₐc[S] S ⊗[R] H, ∀ x : S ⊗[R] C, e (π x) = Bialgebra.TensorProduct.map (BialgHom.id S S) q x := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_exists_bialgEquiv_comp_eq_tensorProduct_map_of_surjective_of_ker_eq_map_ker_counit.solution

end
