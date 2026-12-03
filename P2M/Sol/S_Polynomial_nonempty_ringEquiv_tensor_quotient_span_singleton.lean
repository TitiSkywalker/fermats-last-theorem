import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_nonempty_ringEquiv_tensor_quotient_span_singleton

p2m_open "Polynomial P2MW.S_Polynomial_nonempty_ringEquiv_tensor_quotient_span_singleton.Polynomial"
open scoped TensorProduct

section PolyQuotBaseChange
p2m_open "Polynomial P2MW.S_Polynomial_nonempty_ringEquiv_tensor_quotient_span_singleton.Polynomial TensorProduct"

universe u₁ u₂

namespace Polynomial p2m_export "Polynomial" "X C_eq_algebraMap algebraMap_eq map_C map eval₂_X comp coe_mapRingHom map_X algebraMap_apply mapRingHom ringHom_ext" end Polynomial
p2m_open_scoped "Polynomial" in

theorem Polynomial.nonempty_ringEquiv_tensor_quotient_span_singleton
    (κ : Type u₁) (D : Type u₂) [CommRing κ] [CommRing D] [Algebra κ D] (f : κ[X]) :
    Nonempty (D ⊗[κ] (κ[X] ⧸ Ideal.span {f}) ≃+* D[X] ⧸ Ideal.span {f.map (algebraMap κ D)}) := by
  letI algXX : Algebra κ[X] D[X] := (mapRingHom (algebraMap κ D)).toAlgebra
  have halg : ∀ p : κ[X], algebraMap κ[X] D[X] p = p.map (algebraMap κ D) := fun _ => rfl
  haveI : IsScalarTower κ κ[X] D[X] := IsScalarTower.of_algebraMap_eq fun c => by
    rw [halg, Polynomial.algebraMap_apply, Polynomial.algebraMap_eq, Polynomial.map_C]

  let e₀ : D[X] ≃ₐ[κ] κ[X] ⊗[κ] D :=
    (polyEquivTensor κ D).trans (Algebra.TensorProduct.comm κ D κ[X])
  have he₀ : ∀ p : κ[X], e₀ (algebraMap κ[X] D[X] p) = algebraMap κ[X] (κ[X] ⊗[κ] D) p := by
    intro p
    rw [halg, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply]
    change Algebra.TensorProduct.comm κ D κ[X] (polyEquivTensor κ D (p.map (algebraMap κ D))) = _
    have hF : (polyEquivTensor κ D).toAlgHom.toRingHom.comp (mapRingHom (algebraMap κ D)) =
        (Algebra.TensorProduct.includeRight (R := κ) (A := D) (B := κ[X])).toRingHom := by
      apply Polynomial.ringHom_ext
      · intro c
        rw [RingHom.comp_apply, coe_mapRingHom, Polynomial.map_C, AlgHom.toRingHom_eq_coe,
          AlgHom.coe_toRingHom, AlgEquiv.toAlgHom_eq_coe, AlgEquiv.coe_algHom,
          ← Polynomial.algebraMap_apply, AlgEquiv.commutes, AlgHom.toRingHom_eq_coe,
          AlgHom.coe_toRingHom, Polynomial.C_eq_algebraMap, AlgHom.commutes]
      · rw [RingHom.comp_apply, coe_mapRingHom, Polynomial.map_X, AlgHom.toRingHom_eq_coe,
          AlgHom.coe_toRingHom, AlgEquiv.toAlgHom_eq_coe, AlgEquiv.coe_algHom, polyEquivTensor_apply,
          eval₂_X]
        rfl
    have h1 : polyEquivTensor κ D (p.map (algebraMap κ D)) = (1 : D) ⊗ₜ[κ] p := by
      have := RingHom.congr_fun hF p
      simpa using this
    rw [h1]
    rfl
  let e₁ : D[X] ≃ₐ[κ[X]] κ[X] ⊗[κ] D := AlgEquiv.ofRingEquiv (f := e₀.toRingEquiv) he₀

  have hI : (Ideal.span {f}).map (algebraMap κ[X] D[X]) = Ideal.span {f.map (algebraMap κ D)} := by
    rw [Ideal.map_span, Set.image_singleton, halg]

  let e₂ : (D[X] ⧸ Ideal.span {f.map (algebraMap κ D)}) ≃+*
      D[X] ⊗[κ[X]] (κ[X] ⧸ Ideal.span {f}) :=
    (Ideal.quotEquivOfEq hI).symm.trans
      (Algebra.TensorProduct.quotIdealMapEquivTensorQuot D[X] (Ideal.span {f})).toRingEquiv
  let e₃ : D[X] ⊗[κ[X]] (κ[X] ⧸ Ideal.span {f}) ≃+* D ⊗[κ] (κ[X] ⧸ Ideal.span {f}) :=
    (Algebra.TensorProduct.comm κ[X] D[X] (κ[X] ⧸ Ideal.span {f})).toRingEquiv.trans <|
      ((Algebra.TensorProduct.congr (AlgEquiv.refl (R := κ[X]) (A₁ := κ[X] ⧸ Ideal.span {f})) e₁).toRingEquiv.trans <|
        ((Algebra.TensorProduct.cancelBaseChange κ κ[X] κ[X] (κ[X] ⧸ Ideal.span {f}) D).toRingEquiv.trans
          (Algebra.TensorProduct.comm κ (κ[X] ⧸ Ideal.span {f}) D).toRingEquiv))
  exact ⟨(e₂.trans e₃).symm⟩

end PolyQuotBaseChange

universe u₁ u₂ in
theorem solution
    (κ : Type u₁) (D : Type u₂) [CommRing κ] [CommRing D] [Algebra κ D] (f : κ[X]) :
    Nonempty (D ⊗[κ] (κ[X] ⧸ Ideal.span {f}) ≃+* D[X] ⧸ Ideal.span {f.map (algebraMap κ D)}) :=
  Polynomial.nonempty_ringEquiv_tensor_quotient_span_singleton κ D f

end S_Polynomial_nonempty_ringEquiv_tensor_quotient_span_singleton
end P2MW

-- merged from Theorems/Thm_Polynomial_nonempty_ringEquiv_tensor_quotient_span_singleton.lean
section
open Polynomial
open scoped TensorProduct

universe u₁ u₂

theorem Polynomial.nonempty_ringEquiv_tensor_quotient_span_singleton
    (κ : Type u₁) (D : Type u₂) [CommRing κ] [CommRing D] [Algebra κ D] (f : κ[X]) :
    Nonempty (D ⊗[κ] (κ[X] ⧸ Ideal.span {f}) ≃+* D[X] ⧸ Ideal.span {f.map (algebraMap κ D)}) := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_nonempty_ringEquiv_tensor_quotient_span_singleton.solution

end
