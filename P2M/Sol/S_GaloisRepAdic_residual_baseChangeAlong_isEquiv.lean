import Definitions.Def_GaloisRep_Adic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Definitions.Def_GaloisRep_ResidualEquiv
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RepresentationTheory.Irreducible
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import P2M.Util
import Theorems.Thm_ResidualGaloisRep_IsAbsolutelyIrreducible_baseChangeAlong
namespace P2MW.S_GaloisRepAdic_residual_baseChangeAlong_isEquiv

open scoped TensorProduct
open Polynomial

namespace ResidualGaloisRep
p2m_export "ResidualGaloisRep" "IsIrreducible baseChange baseChangeAlong IsAbsolutelyIrreducible V ρ Equiv IsEquiv"
p2m_open "ResidualGaloisRep"

variable {k : Type} [Field k]

namespace Equiv p2m_export "ResidualGaloisRep.Equiv" "symm trans baseChangeAlong toLinearEquiv map_apply" end Equiv
namespace Equiv
p2m_open_scoped "ResidualGaloisRep.Equiv" in

private noncomputable def _root_.ResidualGaloisRep.Equiv.baseChange' (k' : Type) [Field k'] [Algebra k k']
    {ρ₁ ρ₂ : ResidualGaloisRep k} (e : Equiv ρ₁ ρ₂) :
    Equiv (ρ₁.baseChange k') (ρ₂.baseChange k') :=
  { toLinearEquiv := e.toLinearEquiv.baseChange k k' ρ₁.V ρ₂.V
    map_apply := fun σ x => by
      show e.toLinearEquiv.baseChange k k' ρ₁.V ρ₂.V ((ρ₁.ρ σ).baseChange k' x) =
        (ρ₂.ρ σ).baseChange k' (e.toLinearEquiv.baseChange k k' ρ₁.V ρ₂.V x)
      induction x using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | tmul b v =>
        rw [LinearMap.baseChange_tmul, LinearEquiv.baseChange_tmul, LinearEquiv.baseChange_tmul,
          LinearMap.baseChange_tmul, e.map_apply]
      | add x y hx hy => simp only [map_add, hx, hy] }

end Equiv
p2m_export "ResidualGaloisRep" "Equiv.baseChange'"
namespace IsAbsolutelyIrreducible p2m_export "ResidualGaloisRep.IsAbsolutelyIrreducible" "baseChangeAlong" end IsAbsolutelyIrreducible
end ResidualGaloisRep

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "baseChangeAlong residual Equiv IsEquiv ρ V"
p2m_open "GaloisRepAdic"

theorem _root_.P2MW.S_GaloisRepAdic_residual_baseChangeAlong_isEquiv.solution
    {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A) :
    (ρ.baseChangeAlong φ hφ).residual.IsEquiv
      (ρ.residual.baseChangeAlong (haveI := hφ; IsLocalRing.ResidueField.map φ)) := by
  haveI := hφ
  letI : Algebra A B := φ.toAlgebra
  letI : Algebra (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) :=
    (IsLocalRing.ResidueField.map φ).toAlgebra
  letI : Module (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) := Algebra.toModule
  letI : Algebra A (IsLocalRing.ResidueField B) := ((IsLocalRing.residue B).comp φ).toAlgebra
  letI : Module A (IsLocalRing.ResidueField B) := Algebra.toModule
  haveI : IsScalarTower A (IsLocalRing.ResidueField B) (IsLocalRing.ResidueField B) :=
    IsScalarTower.right
  haveI : SMulCommClass (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B)
      (IsLocalRing.ResidueField B) := Algebra.to_smulCommClass
  haveI : IsScalarTower A B (IsLocalRing.ResidueField B) :=
    IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower A (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField B) :=
    IsScalarTower.of_algebraMap_eq fun _ => rfl
  let e₁ := TensorProduct.AlgebraTensorModule.cancelBaseChange A B (IsLocalRing.ResidueField B)
    (IsLocalRing.ResidueField B) ρ.V
  let e₂ := TensorProduct.AlgebraTensorModule.cancelBaseChange A (IsLocalRing.ResidueField A)
    (IsLocalRing.ResidueField B) (IsLocalRing.ResidueField B) ρ.V
  refine ⟨{ toLinearEquiv := e₁.trans e₂.symm, map_apply := fun σ => ?_ }⟩
  change ∀ x : IsLocalRing.ResidueField B ⊗[B] (B ⊗[A] ρ.V),
    (e₁.trans e₂.symm) (((ρ.ρ σ).baseChange B).baseChange (IsLocalRing.ResidueField B) x) =
    ((ρ.ρ σ).baseChange (IsLocalRing.ResidueField A)).baseChange (IsLocalRing.ResidueField B)
      ((e₁.trans e₂.symm) x)
  intro x
  induction x using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul c y =>
    induction y using TensorProduct.induction_on with
    | zero => simp only [TensorProduct.tmul_zero, map_zero]
    | tmul b v =>
      simp only [LinearEquiv.trans_apply, LinearMap.baseChange_tmul,
        TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul,
        TensorProduct.AlgebraTensorModule.cancelBaseChange_symm_tmul, e₁, e₂]
    | add y z hy hz => simp only [TensorProduct.tmul_add, map_add, hy, hz]
  | add x y hx hy => simp only [map_add, hx, hy]

end GaloisRepAdic
