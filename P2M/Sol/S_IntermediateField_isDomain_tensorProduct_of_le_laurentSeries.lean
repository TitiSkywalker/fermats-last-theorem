import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LinearDisjoint
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Algebra.Subalgebra.MulOpposite
import Mathlib.Algebra.Algebra.Subalgebra.Rank
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Polynomial.Basis
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.TensorProduct.Subalgebra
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
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.TensorProduct.Nontrivial
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_LaurentCoeff
import P2M.Util

namespace P2MW.S_IntermediateField_isDomain_tensorProduct_of_le_laurentSeries

set_option autoImplicit false

open scoped TensorProduct

namespace RegExt

variable (κ k : Type*) [Field κ] [Field k] [Algebra κ k]

theorem algebraMap_laurent (c : κ) :
    algebraMap κ (LaurentSeries k) c = HahnSeries.C (algebraMap κ k c) := by
  have h1 : algebraMap κ (PowerSeries k) c = PowerSeries.C (algebraMap κ k c) := PowerSeries.algebraMap_apply
  rw [HahnSeries.algebraMap_apply', h1, HahnSeries.ofPowerSeries_C]

noncomputable def coeffAlgHom : LaurentSeries κ →ₐ[κ] LaurentSeries k :=
  { ModularCurve.coeffMap (algebraMap κ k) with
    commutes' := fun c => by
      show ModularCurve.coeffMap (algebraMap κ k) (algebraMap κ (LaurentSeries κ) c) = algebraMap κ (LaurentSeries k) c
      rw [algebraMap_laurent κ κ c, algebraMap_laurent κ k c, Algebra.algebraMap_self, RingHom.id_apply,
        HahnSeries.C_apply, HahnSeries.C_apply, ModularCurve.coeffMap_single] }

theorem coeffAlgHom_coeff (x : LaurentSeries κ) (n : ℤ) :
    (coeffAlgHom κ k x).coeff n = algebraMap κ k (x.coeff n) := rfl

noncomputable def constAlgHom : k →ₐ[κ] LaurentSeries k :=
  { (HahnSeries.C : k →+* LaurentSeries k) with
    commutes' := fun c => by
      show HahnSeries.C (algebraMap κ k c) = algebraMap κ (LaurentSeries k) c
      rw [algebraMap_laurent] }

theorem linearDisjoint_range :
    (coeffAlgHom κ k).range.LinearDisjoint (constAlgHom κ k).range := by
  classical

  let b := Module.Basis.ofVectorSpace κ k

  let e : k ≃ₐ[κ] (constAlgHom κ k).range := AlgEquiv.ofInjective (constAlgHom κ k) (RingHom.injective _)
  let b' : Module.Basis _ κ (constAlgHom κ k).range := b.map e.toLinearEquiv
  refine Subalgebra.LinearDisjoint.of_basis_right _ _ b' ?_
  rw [linearIndependent_iff']
  intro s g hsum i hi

  have hx : ∀ j, ∃ x : LaurentSeries κ, coeffAlgHom κ k x = ((g j : (coeffAlgHom κ k).range) : LaurentSeries k) :=
    fun j => (AlgHom.mem_range _).mp (g j).2
  choose x hxg using hx

  have hval : ∀ j, ((constAlgHom κ k).range.val (b' j) : LaurentSeries k) = HahnSeries.C (b j) := by
    intro j
    show (((b.map e.toLinearEquiv) j : (constAlgHom κ k).range) : LaurentSeries k) = HahnSeries.C (b j)
    rw [Module.Basis.map_apply]
    show ((e (b j) : (constAlgHom κ k).range) : LaurentSeries k) = _
    rw [AlgEquiv.ofInjective_apply]
    rfl

  have hcoef : ∀ n : ℤ, ∑ j ∈ s, (x j).coeff n • b j = 0 := by
    intro n
    have h := congrArg (fun z : LaurentSeries k => z.coeff n) hsum
    simp only [Function.comp_apply, HahnSeries.coeff_zero] at h
    rw [HahnSeries.coeff_sum] at h
    rw [← h]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Subalgebra.smul_def, hval j, smul_eq_mul, mul_comm, HahnSeries.C_mul_eq_smul, HahnSeries.coeff_smul,
      ← hxg j, coeffAlgHom_coeff, smul_eq_mul, Algebra.smul_def, mul_comm]
  have hzero : ∀ n : ℤ, (x i).coeff n = 0 := fun n =>
    linearIndependent_iff'.mp b.linearIndependent s (fun j => (x j).coeff n) (hcoef n) i hi
  have hxi : x i = 0 := HahnSeries.ext (funext hzero)
  apply Subtype.ext
  show ((g i : (coeffAlgHom κ k).range) : LaurentSeries k) = 0
  rw [← hxg i, hxi, map_zero]

end RegExt

namespace RegExt

theorem isDomain (κ k : Type*) [Field κ] [Field k] [Algebra κ k] (R : IntermediateField κ (LaurentSeries κ)) :
    IsDomain (↥R ⊗[κ] k) := by
  let fa : ↥R →ₐ[κ] LaurentSeries k := (coeffAlgHom κ k).comp R.val
  let fb : k →ₐ[κ] LaurentSeries k := constAlgHom κ k
  have hle : fa.range ≤ (coeffAlgHom κ k).range := by
    rintro _ ⟨r, rfl⟩
    exact ⟨(r : LaurentSeries κ), rfl⟩
  have H : fa.range.LinearDisjoint fb.range := (linearDisjoint_range κ k).of_le_left_of_flat hle
  exact H.isDomain_of_injective fa.injective fb.injective

end RegExt

theorem solution
    (κ : Type*) [Field κ] (k : Type*) [Field k] [Algebra κ k]
    (R : IntermediateField κ (LaurentSeries κ)) :
    IsDomain (↥R ⊗[κ] k) :=
  RegExt.isDomain κ k R

end S_IntermediateField_isDomain_tensorProduct_of_le_laurentSeries
end P2MW

-- merged from Theorems/Thm_IntermediateField_isDomain_tensorProduct_of_le_laurentSeries.lean
section
attribute [-simp] ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single

set_option autoImplicit false

open scoped TensorProduct

theorem IntermediateField.isDomain_tensorProduct_of_le_laurentSeries
    (κ : Type*) [Field κ] (k : Type*) [Field k] [Algebra κ k]
    (R : IntermediateField κ (LaurentSeries κ)) :
    IsDomain (↥R ⊗[κ] k) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_isDomain_tensorProduct_of_le_laurentSeries.solution

end
