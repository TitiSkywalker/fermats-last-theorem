import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_bijective_baseChange_baseChange_of_bijective_baseChange_fractionRing

set_option autoImplicit false

open scoped TensorProduct

universe u v

namespace A3

theorem main
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {M N : Type v} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] (f : M →ₗ[R] N)
    (hf : Function.Bijective (f.baseChange K))
    (R₂ : Type u) [CommRing R₂] [IsDomain R₂] [Algebra R R₂] (hinj : Function.Injective (algebraMap R R₂))
    (K₂ : Type u) [Field K₂] [Algebra R₂ K₂] [IsFractionRing R₂ K₂] :
    Function.Bijective ((f.baseChange R₂).baseChange K₂) := by

  letI algRK₂ : Algebra R K₂ := ((algebraMap R₂ K₂).comp (algebraMap R R₂)).toAlgebra
  haveI : IsScalarTower R R₂ K₂ := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  have hinj₂ : Function.Injective (algebraMap R K₂) :=
    (IsFractionRing.injective R₂ K₂).comp hinj
  have hunits : ∀ y : nonZeroDivisors R, IsUnit (algebraMap R K₂ y) := by
    intro y
    refine isUnit_iff_ne_zero.mpr fun h => ?_
    exact nonZeroDivisors.ne_zero y.2 (hinj₂ (by rw [h, map_zero]))
  let ι : K →+* K₂ := IsLocalization.lift (M := nonZeroDivisors R) hunits
  letI algKK₂ : Algebra K K₂ := ι.toAlgebra
  haveI : IsScalarTower R K K₂ := IsScalarTower.of_algebraMap_eq (fun r => by
    show algebraMap R K₂ r = ι (algebraMap R K r)
    rw [IsLocalization.lift_eq])

  let EM : K₂ ⊗[R₂] (R₂ ⊗[R] M) ≃ₗ[K₂] K₂ ⊗[K] (K ⊗[R] M) :=
    (TensorProduct.AlgebraTensorModule.cancelBaseChange R R₂ K₂ K₂ M).trans
      (TensorProduct.AlgebraTensorModule.cancelBaseChange R K K₂ K₂ M).symm
  let EN : K₂ ⊗[R₂] (R₂ ⊗[R] N) ≃ₗ[K₂] K₂ ⊗[K] (K ⊗[R] N) :=
    (TensorProduct.AlgebraTensorModule.cancelBaseChange R R₂ K₂ K₂ N).trans
      (TensorProduct.AlgebraTensorModule.cancelBaseChange R K K₂ K₂ N).symm
  let e : K₂ ⊗[R₂] (R₂ ⊗[R] M) ≃ₗ[K₂] K₂ ⊗[R₂] (R₂ ⊗[R] N) :=
    EM.trans ((LinearEquiv.baseChange K K₂ (K ⊗[R] M) (K ⊗[R] N)
      (LinearEquiv.ofBijective (f.baseChange K) hf)).trans EN.symm)

  have hsq : ∀ z, (f.baseChange R₂).baseChange K₂ z = e z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul k w =>
        induction w using TensorProduct.induction_on with
        | zero => simp only [TensorProduct.tmul_zero, map_zero]
        | add x y hx hy => simp only [TensorProduct.tmul_add, map_add, hx, hy]
        | tmul r m =>
            simp only [e, EM, EN, LinearEquiv.trans_apply, LinearMap.baseChange_tmul,
              TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul,
              TensorProduct.AlgebraTensorModule.cancelBaseChange_symm_tmul,
              LinearEquiv.baseChange_tmul, LinearEquiv.ofBijective_apply, LinearEquiv.symm_trans_apply,
              LinearEquiv.symm_symm]
            rw [one_smul, TensorProduct.smul_tmul, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  have hfun : ⇑((f.baseChange R₂).baseChange K₂) = ⇑e := funext hsq
  rw [hfun]
  exact e.bijective

end A3

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {M N : Type v} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] (f : M →ₗ[R] N)
    (hf : Function.Bijective (f.baseChange K))
    (R₂ : Type u) [CommRing R₂] [IsDomain R₂] [Algebra R R₂] (hinj : Function.Injective (algebraMap R R₂))
    (K₂ : Type u) [Field K₂] [Algebra R₂ K₂] [IsFractionRing R₂ K₂] :
    Function.Bijective ((f.baseChange R₂).baseChange K₂) :=
  A3.main K f hf R₂ hinj K₂

end S_LinearMap_bijective_baseChange_baseChange_of_bijective_baseChange_fractionRing
end P2MW

-- merged from Theorems/Thm_LinearMap_bijective_baseChange_baseChange_of_bijective_baseChange_fractionRing.lean
section
universe u v

theorem LinearMap.bijective_baseChange_baseChange_of_bijective_baseChange_fractionRing
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {M N : Type v} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] (f : M →ₗ[R] N)
    (hf : Function.Bijective (f.baseChange K))
    (R₂ : Type u) [CommRing R₂] [IsDomain R₂] [Algebra R R₂] (hinj : Function.Injective (algebraMap R R₂))
    (K₂ : Type u) [Field K₂] [Algebra R₂ K₂] [IsFractionRing R₂ K₂] :
    Function.Bijective ((f.baseChange R₂).baseChange K₂) := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_bijective_baseChange_baseChange_of_bijective_baseChange_fractionRing.solution

end
