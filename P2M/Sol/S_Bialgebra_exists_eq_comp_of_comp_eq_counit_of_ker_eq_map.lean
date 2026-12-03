import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Quotient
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
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_exists_eq_comp_of_comp_eq_counit_of_ker_eq_map

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

open scoped TensorProduct

universe u v w x

theorem S42L5.algMap_eq {R : Type*} [CommRing R] {A₁ A₂ B₁ B₂ : Type*} [CommRing A₁] [CommRing A₂] [CommRing B₁] [CommRing B₂]
    [Algebra R A₁] [Algebra R A₂] [Algebra R B₁] [Algebra R B₂]
    (f : A₁ →ₐ[R] B₁) (g : A₂ →ₐ[R] B₂) (t : A₁ ⊗[R] A₂) :
    Algebra.TensorProduct.map f g t = TensorProduct.map f.toLinearMap g.toLinearMap t := by
  induction t using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]
  | tmul a b => rfl
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem solution
    {R : Type u} [CommRing R]
    {B : Type v} [CommRing B] [Bialgebra R B]
    {G₁ : Type w} [CommRing G₁] [Bialgebra R G₁]
    {G₂ : Type x} [CommRing G₂] [Bialgebra R G₂]
    (π : B →ₐc[R] G₁) (hπ : Function.Surjective π)
    (j : G₂ →ₐc[R] B)
    (hex : RingHom.ker (π : B →ₐ[R] G₁) =
      Ideal.map (j : G₂ →ₐ[R] B) (RingHom.ker (Bialgebra.counitAlgHom R G₂)))
    (x : B →ₐc[R] B)
    (hx : (x : B →ₐ[R] B).comp (j : G₂ →ₐ[R] B) = (Algebra.ofId R B).comp (Bialgebra.counitAlgHom R G₂)) :
    ∃ y : G₁ →ₐc[R] B, x = y.comp π := by
  classical

  have hle : RingHom.ker (π : B →ₐ[R] G₁) ≤ RingHom.ker (x : B →ₐ[R] B) := by
    rw [hex, Ideal.map_le_iff_le_comap]
    intro g hg
    rw [RingHom.mem_ker, Bialgebra.counitAlgHom_apply] at hg
    rw [Ideal.mem_comap, RingHom.mem_ker]
    have := AlgHom.congr_fun hx g
    simp only [AlgHom.comp_apply, Algebra.ofId_apply, Bialgebra.counitAlgHom_apply, BialgHom.coe_toAlgHom] at this
    show x (j g) = 0
    rw [this, hg, map_zero]

  let qe : (B ⧸ RingHom.ker (π : B →ₐ[R] G₁)) ≃ₐ[R] G₁ := Ideal.quotientKerAlgEquivOfSurjective hπ
  let y₀ : G₁ →ₐ[R] B :=
    (Ideal.Quotient.liftₐ (RingHom.ker (π : B →ₐ[R] G₁)) (x : B →ₐ[R] B) fun b hb => hle hb).comp (qe.symm : G₁ →ₐ[R] _)
  have hy₀ : ∀ b : B, y₀ (π b) = x b := by
    intro b
    have h1 : qe.symm (π b) = Ideal.Quotient.mk (RingHom.ker (π : B →ₐ[R] G₁)) b := by
      apply qe.injective
      rw [AlgEquiv.apply_symm_apply]
      rfl
    show Ideal.Quotient.liftₐ (RingHom.ker (π : B →ₐ[R] G₁)) (x : B →ₐ[R] B) (fun b hb => hle hb) (qe.symm (π b)) = x b
    rw [h1]
    rfl

  have hcounit : (Bialgebra.counitAlgHom R B).comp y₀ = Bialgebra.counitAlgHom R G₁ := by
    apply AlgHom.ext
    intro g
    obtain ⟨b, rfl⟩ := hπ g
    rw [AlgHom.comp_apply, hy₀, Bialgebra.counitAlgHom_apply, Bialgebra.counitAlgHom_apply,
      CoalgHomClass.counit_comp_apply, CoalgHomClass.counit_comp_apply]
  have hcomulB : ∀ (φ : B →ₐc[R] B) (b : B), Coalgebra.comul (R := R) (φ b) =
      Algebra.TensorProduct.map (φ : B →ₐ[R] B) (φ : B →ₐ[R] B) (Coalgebra.comul (R := R) b) := by
    intro φ b; rw [S42L5.algMap_eq]; exact (CoalgHomClass.map_comp_comul_apply φ b).symm
  have hcomulπ : ∀ (b : B), Coalgebra.comul (R := R) (π b) =
      Algebra.TensorProduct.map (π : B →ₐ[R] G₁) (π : B →ₐ[R] G₁) (Coalgebra.comul (R := R) b) := by
    intro b; rw [S42L5.algMap_eq]; exact (CoalgHomClass.map_comp_comul_apply π b).symm
  have hcomul : (Algebra.TensorProduct.map y₀ y₀).comp (Bialgebra.comulAlgHom R G₁) = (Bialgebra.comulAlgHom R B).comp y₀ := by
    apply AlgHom.ext
    intro g
    obtain ⟨b, rfl⟩ := hπ g
    rw [AlgHom.comp_apply, AlgHom.comp_apply, Bialgebra.comulAlgHom_apply, Bialgebra.comulAlgHom_apply, hy₀]
    erw [hcomulB x b, hcomulπ b]
    rw [← AlgHom.comp_apply, ← Algebra.TensorProduct.map_comp]
    congr 2 <;> exact AlgHom.ext fun b' => hy₀ b'
  refine ⟨BialgHom.ofAlgHom y₀ hcounit hcomul, ?_⟩
  apply BialgHom.ext
  intro b
  exact (hy₀ b).symm

end S_Bialgebra_exists_eq_comp_of_comp_eq_counit_of_ker_eq_map
end P2MW

-- merged from Theorems/Thm_Bialgebra_exists_eq_comp_of_comp_eq_counit_of_ker_eq_map.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v w x

theorem Bialgebra.exists_eq_comp_of_comp_eq_counit_of_ker_eq_map
    {R : Type u} [CommRing R]
    {B : Type v} [CommRing B] [Bialgebra R B]
    {G₁ : Type w} [CommRing G₁] [Bialgebra R G₁]
    {G₂ : Type x} [CommRing G₂] [Bialgebra R G₂]
    (π : B →ₐc[R] G₁) (hπ : Function.Surjective π)
    (j : G₂ →ₐc[R] B)
    (hex : RingHom.ker (π : B →ₐ[R] G₁) =
      Ideal.map (j : G₂ →ₐ[R] B) (RingHom.ker (Bialgebra.counitAlgHom R G₂)))
    (x : B →ₐc[R] B)
    (hx : (x : B →ₐ[R] B).comp (j : G₂ →ₐ[R] B) = (Algebra.ofId R B).comp (Bialgebra.counitAlgHom R G₂)) :
    ∃ y : G₁ →ₐc[R] B, x = y.comp π := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_exists_eq_comp_of_comp_eq_counit_of_ker_eq_map.solution

end
