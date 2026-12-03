import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_isPrime_span_algebraMap_of_isDomain_tensor

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {R : Type*} [CommRing R] {A : Type*} [CommRing A] [Algebra R A] {κ : Type*} [Field κ] [Algebra R κ]
    (ϖ : R) (hker : RingHom.ker (algebraMap R κ) = Ideal.span {ϖ}) (hmax : (Ideal.span {ϖ} : Ideal R).IsMaximal)
    [IsDomain (κ ⊗[R] A)] : (Ideal.span {algebraMap R A ϖ} : Ideal A).IsPrime := by
  classical
  set I : Ideal R := Ideal.span {ϖ} with hI
  haveI : I.IsMaximal := hmax
  letI : Field (R ⧸ I) := Ideal.Quotient.field I

  let qk : R ⧸ I →+* κ := Ideal.Quotient.lift I (algebraMap R κ) (fun r hr => by
    rwa [← RingHom.mem_ker, hker])
  letI : Algebra (R ⧸ I) κ := qk.toAlgebra
  haveI : IsScalarTower R (R ⧸ I) κ :=
    IsScalarTower.of_algebraMap_eq (fun r => (Ideal.Quotient.lift_mk I _ _).symm)

  let g : A →ₐ[R] κ ⊗[R] A := Algebra.TensorProduct.includeRight
  have hP : (RingHom.ker g).IsPrime := RingHom.ker_isPrime _
  suffices h : RingHom.ker g = Ideal.span {algebraMap R A ϖ} by rwa [← h]
  apply le_antisymm
  · intro a ha
    rw [RingHom.mem_ker] at ha
    change (1 : κ) ⊗ₜ[R] a = 0 at ha

    let e1 : (A ⧸ I.map (algebraMap R A)) ≃ₐ[A] A ⊗[R] (R ⧸ I) :=
      Algebra.TensorProduct.quotIdealMapEquivTensorQuot A I
    let e2 : A ⊗[R] (R ⧸ I) ≃ₐ[R] (R ⧸ I) ⊗[R] A := Algebra.TensorProduct.comm R A (R ⧸ I)
    let j : (R ⧸ I) ⊗[R] A →ₐ[R ⧸ I] κ ⊗[R ⧸ I] ((R ⧸ I) ⊗[R] A) := Algebra.TensorProduct.includeRight
    haveI : Module.Free (R ⧸ I) ((R ⧸ I) ⊗[R] A) := Module.Free.of_divisionRing _ _
    have hj : Function.Injective j := Algebra.TensorProduct.includeRight_injective qk.injective
    let e3 : κ ⊗[R ⧸ I] ((R ⧸ I) ⊗[R] A) ≃ₗ[κ] κ ⊗[R] A :=
      TensorProduct.AlgebraTensorModule.cancelBaseChange R (R ⧸ I) κ κ A

    have hcomp : ∀ b : A, e3 (j (e2 (e1 (Ideal.Quotient.mk _ b)))) = (1 : κ) ⊗ₜ[R] b := by
      intro b
      have h1 : e1 (Ideal.Quotient.mk _ b) = b ⊗ₜ[R] (1 : R ⧸ I) :=
        Algebra.TensorProduct.quotIdealMapEquivTensorQuot_mk A I b
      rw [h1]
      change e3 ((1 : κ) ⊗ₜ[R ⧸ I] (Algebra.TensorProduct.comm R A (R ⧸ I) (b ⊗ₜ[R] (1 : R ⧸ I)))) = _
      rw [Algebra.TensorProduct.comm_tmul, TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul, one_smul]
    have h0 : e3 (j (e2 (e1 (Ideal.Quotient.mk _ a)))) = 0 := by rw [hcomp, ha]
    rw [LinearEquiv.map_eq_zero_iff, ← map_zero j, hj.eq_iff, EmbeddingLike.map_eq_zero_iff,
      EmbeddingLike.map_eq_zero_iff, Ideal.Quotient.eq_zero_iff_mem, Ideal.map_span, Set.image_singleton] at h0
    exact h0
  · rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, RingHom.mem_ker]
    change (1 : κ) ⊗ₜ[R] (algebraMap R A ϖ) = 0
    have hϖ0 : algebraMap R κ ϖ = 0 := by
      rw [← RingHom.mem_ker, hker]; exact Ideal.mem_span_singleton_self ϖ
    rw [Algebra.algebraMap_eq_smul_one, TensorProduct.tmul_smul, TensorProduct.smul_tmul', Algebra.smul_def, mul_one, hϖ0,
      TensorProduct.zero_tmul]

end S_Ideal_isPrime_span_algebraMap_of_isDomain_tensor
end P2MW

-- merged from Theorems/Thm_Ideal_isPrime_span_algebraMap_of_isDomain_tensor.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Ideal.isPrime_span_algebraMap_of_isDomain_tensor
    {R : Type*} [CommRing R] {A : Type*} [CommRing A] [Algebra R A] {κ : Type*} [Field κ] [Algebra R κ]
    (ϖ : R) (hker : RingHom.ker (algebraMap R κ) = Ideal.span {ϖ}) (hmax : (Ideal.span {ϖ} : Ideal R).IsMaximal)
    [IsDomain (κ ⊗[R] A)] : (Ideal.span {algebraMap R A ϖ} : Ideal A).IsPrime := by p2m_exact_reverting @_root_.P2MW.S_Ideal_isPrime_span_algebraMap_of_isDomain_tensor.solution

end
