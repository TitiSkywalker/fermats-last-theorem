import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.TensorProduct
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
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.TensorProduct
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_bialgEquiv_comp_eq_tensorProduct_map_comp_of_productMap

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    (k : Type*) [Field k] {A C A' C' : Type*} [CommRing A] [CommRing C] [CommRing A'] [CommRing C']
    [Bialgebra k A] [Bialgebra k C] [Bialgebra k A'] [Bialgebra k C']
    (ρ₀ ρ₁ : A →ₐc[k] C) (ρ₀' ρ₁' : A' →ₐc[k] C')
    (κ : C ≃ₐc[k] A ⊗[k] A) (κ' : C' ≃ₐc[k] A' ⊗[k] A')
    (hκ : ∀ x : A ⊗[k] A, κ.symm x = Algebra.TensorProduct.productMap (ρ₀ : A →ₐ[k] C) (ρ₁ : A →ₐ[k] C) x)
    (hκ' : ∀ x : A' ⊗[k] A', κ'.symm x = Algebra.TensorProduct.productMap (ρ₀' : A' →ₐ[k] C') (ρ₁' : A' →ₐ[k] C') x)
    (tA : A' →ₐc[k] A) (tC : C' →ₐc[k] C)
    (h₀ : ∀ a : A', tC (ρ₀' a) = ρ₀ (tA a)) (h₁ : ∀ a : A', tC (ρ₁' a) = ρ₁ (tA a)) :
    (κ : C →ₐc[k] A ⊗[k] A).comp tC = (Bialgebra.TensorProduct.map tA tA).comp (κ' : C' →ₐc[k] A' ⊗[k] A') := by

  have key : ∀ z : A' ⊗[k] A', κ.symm (Bialgebra.TensorProduct.map tA tA z) = tC (κ'.symm z) := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul a b =>
      rw [Bialgebra.TensorProduct.map_tmul, hκ, hκ', Algebra.TensorProduct.productMap_apply_tmul,
        Algebra.TensorProduct.productMap_apply_tmul, map_mul]
      show ρ₀ (tA a) * ρ₁ (tA b) = tC (ρ₀' a) * tC (ρ₁' b)
      rw [h₀, h₁]
    | add x y hx hy => rw [map_add, map_add, hx, hy, ← map_add, ← map_add]
  apply BialgHom.coe_algHom_injective
  apply AlgHom.ext
  intro y
  obtain ⟨z, rfl⟩ := κ'.symm.surjective y
  show κ (tC (κ'.symm z)) = Bialgebra.TensorProduct.map tA tA (κ' (κ'.symm z))
  rw [← key, BialgEquiv.apply_symm_apply, BialgEquiv.apply_symm_apply]

end S_Bialgebra_bialgEquiv_comp_eq_tensorProduct_map_comp_of_productMap
end P2MW

-- merged from Theorems/Thm_Bialgebra_bialgEquiv_comp_eq_tensorProduct_map_comp_of_productMap.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Bialgebra.bialgEquiv_comp_eq_tensorProduct_map_comp_of_productMap
    (k : Type*) [Field k] {A C A' C' : Type*} [CommRing A] [CommRing C] [CommRing A'] [CommRing C']
    [Bialgebra k A] [Bialgebra k C] [Bialgebra k A'] [Bialgebra k C']
    (ρ₀ ρ₁ : A →ₐc[k] C) (ρ₀' ρ₁' : A' →ₐc[k] C')
    (κ : C ≃ₐc[k] A ⊗[k] A) (κ' : C' ≃ₐc[k] A' ⊗[k] A')
    (hκ : ∀ x : A ⊗[k] A, κ.symm x = Algebra.TensorProduct.productMap (ρ₀ : A →ₐ[k] C) (ρ₁ : A →ₐ[k] C) x)
    (hκ' : ∀ x : A' ⊗[k] A', κ'.symm x = Algebra.TensorProduct.productMap (ρ₀' : A' →ₐ[k] C') (ρ₁' : A' →ₐ[k] C') x)
    (tA : A' →ₐc[k] A) (tC : C' →ₐc[k] C)
    (h₀ : ∀ a : A', tC (ρ₀' a) = ρ₀ (tA a)) (h₁ : ∀ a : A', tC (ρ₁' a) = ρ₁ (tA a)) :
    (κ : C →ₐc[k] A ⊗[k] A).comp tC = (Bialgebra.TensorProduct.map tA tA).comp (κ' : C' →ₐc[k] A' ⊗[k] A') := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_bialgEquiv_comp_eq_tensorProduct_map_comp_of_productMap.solution

end
