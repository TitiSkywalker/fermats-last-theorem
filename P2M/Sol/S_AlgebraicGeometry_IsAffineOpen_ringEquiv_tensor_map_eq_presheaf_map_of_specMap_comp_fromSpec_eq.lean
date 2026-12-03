import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_IsAffineOpen_ringEquiv_tensor_map_eq_presheaf_map_of_specMap_comp_fromSpec_eq

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.Scheme.TwoAffineOpenCover TensorProduct IsLocalRing"

universe u

namespace SigmaTransport

theorem ringHom_tmul_ext {R A B C : Type u} [CommRing R] [CommRing A] [CommRing B] [Algebra R A] [Algebra R B]
    [Semiring C] (f g : A ⊗[R] B →+* C)
    (h₁ : ∀ a : A, f (a ⊗ₜ 1) = g (a ⊗ₜ 1)) (h₂ : ∀ b : B, f (1 ⊗ₜ b) = g (1 ⊗ₜ b)) (z : A ⊗[R] B) :
    f z = g z := by
  induction z using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]
  | tmul a b =>
    have : a ⊗ₜ[R] b = (a ⊗ₜ[R] (1 : B)) * ((1 : A) ⊗ₜ[R] b) := by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [this, map_mul, map_mul, h₁, h₂]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem ringHom_eq_of_specMap_comp_eq {X Y : Scheme.{u}} {OU : Y.Opens} (hOU : IsAffineOpen OU) {W' : X.Opens} (hW' : IsAffineOpen W')
    (ψ ψ' : Γ(Y, OU) →+* Γ(X, W'))
    (h : hW'.isoSpec.hom ≫ Spec.map (CommRingCat.ofHom ψ) ≫ hOU.fromSpec =
      hW'.isoSpec.hom ≫ Spec.map (CommRingCat.ofHom ψ') ≫ hOU.fromSpec) : ψ = ψ' := by
  rw [Iso.cancel_iso_hom_left, cancel_mono] at h
  have := Spec.map_injective h
  exact congrArg CommRingCat.Hom.hom this

end SigmaTransport

open SigmaTransport in
theorem solution
    {T' : Type u} [CommRing T'] [IsLocalRing T']
    {Y Y' Ak : Scheme.{u}} (qY : Y ⟶ Spec (CommRingCat.of T')) (qY' : Y' ⟶ Spec (CommRingCat.of T'))
    (fk : Ak ⟶ Spec (CommRingCat.of (ResidueField T')))
    (OU : Y.Opens) (hOU : IsAffineOpen OU) (OU' : Y'.Opens) (hOU' : IsAffineOpen OU')
    (W W' : Ak.Opens) (hW : IsAffineOpen W) (hW' : IsAffineOpen W') (hWW : W' ≤ W)
    (m : (W : Scheme.{u}) ⟶ Y)
    (h : letI := algebraOfHom qY OU; letI := algebraOfHom qY' OU'
      Γ(Y, OU) →ₐ[T'] Γ(Y', OU'))
    (σ : letI := algebraOfHom qY OU
      (ResidueField T') ⊗[T'] Γ(Y, OU) ≃+* Γ(Ak, W))
    (σ' : letI := algebraOfHom qY' OU'
      (ResidueField T') ⊗[T'] Γ(Y', OU') ≃+* Γ(Ak, W'))
    (hσ₁ : letI := algebraOfHom qY OU
      hW.isoSpec.hom ≫ Spec.map (CommRingCat.ofHom σ.toRingHom) ≫
          Spec.map (CommRingCat.ofHom
            (Algebra.TensorProduct.includeRight : Γ(Y, OU) →ₐ[T'] (ResidueField T') ⊗[T'] Γ(Y, OU)).toRingHom) ≫
          hOU.fromSpec = m)
    (hσ₂ : letI := algebraOfHom qY OU
      letI := algebraOfHom fk W
      ∀ x : ResidueField T', σ (x ⊗ₜ[T'] (1 : Γ(Y, OU))) = algebraMap (ResidueField T') Γ(Ak, W) x)
    (hσ'₂ : letI := algebraOfHom qY' OU'
      letI := algebraOfHom fk W'
      ∀ x : ResidueField T', σ' (x ⊗ₜ[T'] (1 : Γ(Y', OU'))) = algebraMap (ResidueField T') Γ(Ak, W') x)
    (hcomp : letI := algebraOfHom qY OU
      letI := algebraOfHom qY' OU'
      hW'.isoSpec.hom ≫ Spec.map (CommRingCat.ofHom σ'.toRingHom) ≫
          Spec.map (CommRingCat.ofHom
            (Algebra.TensorProduct.includeRight : Γ(Y', OU') →ₐ[T'] (ResidueField T') ⊗[T'] Γ(Y', OU')).toRingHom) ≫
          Spec.map (CommRingCat.ofHom h.toRingHom) ≫ hOU.fromSpec = Ak.homOfLE hWW ≫ m) :
    letI := algebraOfHom qY OU
    letI := algebraOfHom qY' OU'
    ∀ z : (ResidueField T') ⊗[T'] Γ(Y, OU),
      σ' (Algebra.TensorProduct.map (AlgHom.id (ResidueField T') (ResidueField T')) h z) =
        (Ak.presheaf.map (homOfLE hWW).op).hom (σ z) := by
  classical
  letI iOU := algebraOfHom qY OU
  letI iOU' := algebraOfHom qY' OU'
  letI iW := algebraOfHom fk W
  letI iW' := algebraOfHom fk W'
  intro z

  let ψ₁ : Γ(Y, OU) →+* Γ(Ak, W') :=
    (Ak.presheaf.map (homOfLE hWW).op).hom.comp (σ.toRingHom.comp
      (Algebra.TensorProduct.includeRight : Γ(Y, OU) →ₐ[T'] (ResidueField T') ⊗[T'] Γ(Y, OU)).toRingHom)
  let ψ₂ : Γ(Y, OU) →+* Γ(Ak, W') :=
    σ'.toRingHom.comp ((Algebra.TensorProduct.includeRight :
      Γ(Y', OU') →ₐ[T'] (ResidueField T') ⊗[T'] Γ(Y', OU')).toRingHom.comp h.toRingHom)
  have hψ : ψ₁ = ψ₂ := by
    apply ringHom_eq_of_specMap_comp_eq hOU hW'

    have h2 : hW'.isoSpec.hom ≫ Spec.map (CommRingCat.ofHom ψ₂) ≫ hOU.fromSpec = Ak.homOfLE hWW ≫ m := by
      rw [← hcomp]
      simp only [ψ₂, CommRingCat.ofHom_comp, Spec.map_comp, Category.assoc]

    have h1 : hW'.isoSpec.hom ≫ Spec.map (CommRingCat.ofHom ψ₁) ≫ hOU.fromSpec = Ak.homOfLE hWW ≫ m := by
      have key : Spec.map (CommRingCat.ofHom σ.toRingHom) ≫
          Spec.map (CommRingCat.ofHom
            (Algebra.TensorProduct.includeRight : Γ(Y, OU) →ₐ[T'] (ResidueField T') ⊗[T'] Γ(Y, OU)).toRingHom) ≫
          hOU.fromSpec = hW.isoSpec.inv ≫ m := by
        rw [← hσ₁, Iso.inv_hom_id_assoc]
      have nat : Spec.map (Ak.presheaf.map (homOfLE hWW).op) ≫ hW.isoSpec.inv = hW'.isoSpec.inv ≫ Ak.homOfLE hWW := by
        rw [← cancel_mono W.ι, Category.assoc, Category.assoc, IsAffineOpen.isoSpec_inv_ι, IsAffineOpen.map_fromSpec hW hW',
          Scheme.homOfLE_ι, IsAffineOpen.isoSpec_inv_ι]
      simp only [ψ₁, CommRingCat.ofHom_comp, Spec.map_comp, Category.assoc, CommRingCat.ofHom_hom]
      rw [key, ← Category.assoc (Spec.map _), nat, ← Category.assoc, ← Category.assoc, Iso.hom_inv_id, Category.id_comp]
    rw [h1, h2]

  refine ringHom_tmul_ext
    (σ'.toRingHom.comp (Algebra.TensorProduct.map (AlgHom.id (ResidueField T') (ResidueField T')) h).toRingHom)
    ((Ak.presheaf.map (homOfLE hWW).op).hom.comp σ.toRingHom) ?_ ?_ z
  · intro x
    show σ' (Algebra.TensorProduct.map (AlgHom.id (ResidueField T') (ResidueField T')) h (x ⊗ₜ 1)) =
      (Ak.presheaf.map (homOfLE hWW).op).hom (σ (x ⊗ₜ 1))
    rw [Algebra.TensorProduct.map_tmul, map_one, AlgHom.id_apply, hσ'₂, hσ₂, algebraMap_algebraOfHom, algebraMap_algebraOfHom]
    show _ = (fk.appLE ⊤ W le_top ≫ Ak.presheaf.map (homOfLE hWW).op).hom _
    rw [Scheme.Hom.appLE_map]
  · intro y
    show σ' (Algebra.TensorProduct.map (AlgHom.id (ResidueField T') (ResidueField T')) h (1 ⊗ₜ y)) =
      (Ak.presheaf.map (homOfLE hWW).op).hom (σ (1 ⊗ₜ y))
    rw [Algebra.TensorProduct.map_tmul, map_one]
    exact (RingHom.congr_fun hψ y).symm
