import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_exists_bialgHom_coe_eq_of_comp_convMul

set_option autoImplicit false

universe u v

open IsLocalRing
open scoped TensorProduct

open Algebra.TensorProduct in

theorem L3b_conv_includeLeft_includeRight (R : Type u) [CommRing R] (C : Type u) [CommRing C] [Bialgebra R C] :
    (WithConv.toConv (includeLeft : C →ₐ[R] C ⊗[R] C) *
      WithConv.toConv (includeRight : C →ₐ[R] C ⊗[R] C)).ofConv = Bialgebra.comulAlgHom R C := by
  rw [AlgHom.convMul_def]
  show (lmul' R).comp ((map includeLeft includeRight).comp (Bialgebra.comulAlgHom R C)) = _
  have h : (lmul' R (S := C ⊗[R] C)).comp (map (includeLeft : C →ₐ[R] C ⊗[R] C) includeRight) =
      AlgHom.id R (C ⊗[R] C) := by
    apply Algebra.TensorProduct.ext'
    intro a b
    simp [tmul_mul_tmul]
  rw [← AlgHom.comp_assoc, h, AlgHom.id_comp]

open Algebra.TensorProduct in
theorem solution
    {R : Type u} [CommRing R] {H B : Type u} [CommRing H] [Bialgebra R H] [CommRing B] [Bialgebra R B]
    (ψ : H →ₐ[R] B)
    (hmul : ∀ (T : Type u) [CommRing T] [Algebra R T] (χ χ' : WithConv (B →ₐ[R] T)),
      WithConv.toConv ((χ * χ').ofConv.comp ψ) = WithConv.toConv (χ.ofConv.comp ψ) * WithConv.toConv (χ'.ofConv.comp ψ))
    (hone : ∀ (T : Type u) [CommRing T] [Algebra R T],
      WithConv.toConv ((1 : WithConv (B →ₐ[R] T)).ofConv.comp ψ) = (1 : WithConv (H →ₐ[R] T))) :
    ∃ ψ' : H →ₐc[R] B, (ψ' : H →ₐ[R] B) = ψ := by

  have hcounit : (Bialgebra.counitAlgHom R B).comp ψ = Bialgebra.counitAlgHom R H := by
    have h := congrArg WithConv.ofConv (hone R)
    simp only [WithConv.ofConv_toConv] at h
    rw [AlgHom.convOne_def, AlgHom.convOne_def] at h
    simp only [WithConv.ofConv_toConv, Algebra.ofId_self, AlgHom.id_comp] at h
    exact h

  have hcomul : (map ψ ψ).comp (Bialgebra.comulAlgHom R H) = (Bialgebra.comulAlgHom R B).comp ψ := by
    have h := congrArg WithConv.ofConv
      (hmul (B ⊗[R] B) (WithConv.toConv includeLeft) (WithConv.toConv includeRight))
    simp only [WithConv.ofConv_toConv] at h
    rw [L3b_conv_includeLeft_includeRight R B] at h
    rw [h]

    have h2 := AlgHom.comp_convMul_distrib (map ψ ψ)
      (WithConv.toConv (includeLeft : H →ₐ[R] H ⊗[R] H)) (WithConv.toConv (includeRight : H →ₐ[R] H ⊗[R] H))
    rw [L3b_conv_includeLeft_includeRight R H] at h2
    rw [h2]
    simp only [WithConv.ofConv_toConv, map_comp_includeLeft, map_comp_includeRight]
  exact ⟨BialgHom.ofAlgHom ψ hcounit hcomul, rfl⟩

end S_Bialgebra_exists_bialgHom_coe_eq_of_comp_convMul
end P2MW

-- merged from Theorems/Thm_Bialgebra_exists_bialgHom_coe_eq_of_comp_convMul.lean
section
set_option autoImplicit false

universe u v

open IsLocalRing

theorem Bialgebra.exists_bialgHom_coe_eq_of_comp_convMul
    {R : Type u} [CommRing R] {H B : Type u} [CommRing H] [Bialgebra R H] [CommRing B] [Bialgebra R B]
    (ψ : H →ₐ[R] B)
    (hmul : ∀ (T : Type u) [CommRing T] [Algebra R T] (χ χ' : WithConv (B →ₐ[R] T)),
      WithConv.toConv ((χ * χ').ofConv.comp ψ) = WithConv.toConv (χ.ofConv.comp ψ) * WithConv.toConv (χ'.ofConv.comp ψ))
    (hone : ∀ (T : Type u) [CommRing T] [Algebra R T],
      WithConv.toConv ((1 : WithConv (B →ₐ[R] T)).ofConv.comp ψ) = (1 : WithConv (H →ₐ[R] T))) :
    ∃ ψ' : H →ₐc[R] B, (ψ' : H →ₐ[R] B) = ψ := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_exists_bialgHom_coe_eq_of_comp_convMul.solution

end
