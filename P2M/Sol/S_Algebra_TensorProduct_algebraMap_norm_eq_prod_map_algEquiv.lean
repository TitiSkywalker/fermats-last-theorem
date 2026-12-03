import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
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
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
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
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Homotopy.Contractible
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_TensorProduct_algebraMap_norm_eq_prod_map_algEquiv

set_option autoImplicit false

open scoped TensorProduct
open Matrix

noncomputable section

namespace R3NormProd

variable (F M : Type*) [Field F] [Field M] [Algebra F M] [FiniteDimensional F M]
  (R : Type*) [CommRing R] [Algebra F R]

abbrev S := R ⊗[F] M

abbrev ψM : M →ₐ[F] R ⊗[F] M := Algebra.TensorProduct.includeRight

abbrev ψR : R →+* R ⊗[F] M := algebraMap R (R ⊗[F] M)

theorem ψR_apply (r : R) : ψR F M R r = r ⊗ₜ[F] (1 : M) := rfl

theorem ψM_apply (m : M) : ψM F M R m = (1 : R) ⊗ₜ[F] m := rfl

theorem ψM_algebraMap (f : F) : ψM F M R (algebraMap F M f) = algebraMap F (R ⊗[F] M) f :=
  AlgHom.commutes _ f

theorem ψR_algebraMap (f : F) : ψR F M R (algebraMap F R f) = algebraMap F (R ⊗[F] M) f :=
  (IsScalarTower.algebraMap_apply F R (R ⊗[F] M) f).symm

abbrev act (g : M ≃ₐ[F] M) : R ⊗[F] M →ₐ[F] R ⊗[F] M :=
  Algebra.TensorProduct.map (AlgHom.id F R) (g : M →ₐ[F] M)

theorem act_tmul (g : M ≃ₐ[F] M) (r : R) (m : M) : act F M R g (r ⊗ₜ[F] m) = r ⊗ₜ[F] g m := rfl

section Matrices

variable {n : ℕ} (b : Module.Basis (Fin n) F M) (e : (M ≃ₐ[F] M) ≃ Fin n)

abbrev A (x : M) : Matrix (Fin n) (Fin n) F := Algebra.leftMulMatrix b x

def P : Matrix (Fin n) (Fin n) M := fun i j => e.symm i (b j)

theorem P_mul_A (x : M) :
    P F M b e * (A F M b x).map (algebraMap F M) = diagonal (fun i => e.symm i x) * P F M b e := by
  ext i k
  rw [Matrix.mul_apply, diagonal_mul]
  have hx : x * b k = ∑ j, (A F M b x) j k • b j := by
    conv_lhs => rw [← b.sum_repr (x * b k)]
    simp only [Algebra.leftMulMatrix_eq_repr_mul]
  have := congrArg (e.symm i) hx
  rw [map_mul, map_sum] at this
  simp only [Algebra.smul_def] at this
  rw [P, this]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [Matrix.map_apply, P]
  rw [map_mul, AlgEquiv.commutes, mul_comm]

theorem det_P_ne_zero : (P F M b e).det ≠ 0 := by
  intro h0
  obtain ⟨c, hc0, hc⟩ := Matrix.exists_vecMul_eq_zero_iff.mpr h0

  have hli : LinearIndependent M fun i : Fin n => ((e.symm i : M ≃ₐ[F] M) : M →ₐ[F] M).toLinearMap := by
    have h := linearIndependent_algHom_toLinearMap F M M
    have hinj : Function.Injective fun i : Fin n => ((e.symm i : M ≃ₐ[F] M) : M →ₐ[F] M) := by
      intro i j hij
      apply e.symm.injective
      exact AlgEquiv.ext fun x => (congrArg (fun φ : M →ₐ[F] M => φ x) hij :)
    exact h.comp _ hinj
  rw [Fintype.linearIndependent_iff] at hli
  apply hc0
  funext i
  refine hli c ?_ i

  apply b.ext
  intro k
  have hk := congrFun hc k
  simp only [vecMul, dotProduct, P] at hk
  simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.smul_apply, AlgHom.toLinearMap_apply,
    LinearMap.zero_apply, smul_eq_mul]
  simpa [AlgEquiv.coe_algHom] using hk

variable (bR : Module.Basis (Fin n) R (R ⊗[F] M)) (hbR : ∀ i, bR i = 1 ⊗ₜ[F] b i)

include hbR in

theorem leftMulMatrix_tmul (r : R) (x : M) :
    Algebra.leftMulMatrix bR (r ⊗ₜ[F] x) = r • (A F M b x).map (algebraMap F R) := by
  have hb : bR = Algebra.TensorProduct.basis R b := by
    apply Module.Basis.eq_of_apply_eq
    intro i
    rw [hbR, Algebra.TensorProduct.basis_apply]
  subst hb
  ext i j
  rw [Algebra.leftMulMatrix_eq_repr_mul, Algebra.TensorProduct.basis_apply,
    Algebra.TensorProduct.tmul_mul_tmul, mul_one, Algebra.TensorProduct.basis_repr_tmul]
  simp [Algebra.leftMulMatrix_eq_repr_mul]

include hbR in

theorem P_mul_L (z : R ⊗[F] M) :
    (P F M b e).map (ψM F M R) * (Algebra.leftMulMatrix bR z).map (ψR F M R)
      = diagonal (fun i => act F M R (e.symm i) z) * (P F M b e).map (ψM F M R) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy =>
      rw [map_add, Matrix.map_add, Matrix.mul_add, hx, hy, ← Matrix.add_mul]
      · congr 1
        rw [diagonal_add]
        congr 1
        funext i
        simp
      · exact fun a₁ a₂ => map_add _ a₁ a₂
  | tmul r x =>
      rw [leftMulMatrix_tmul F M R b bR hbR r x]
      have hmap : (r • (A F M b x).map (algebraMap F R)).map (ψR F M R)
          = ψR F M R r • ((A F M b x).map (algebraMap F M)).map (ψM F M R) := by
        ext i j
        simp only [Matrix.map_apply, Matrix.smul_apply, smul_eq_mul, map_mul]
        rw [ψM_algebraMap, ψR_algebraMap]
      rw [hmap, Matrix.mul_smul, ← Matrix.map_mul, P_mul_A F M b e x, Matrix.map_mul, ← Matrix.smul_mul]
      congr 1
      ext i j
      simp only [Matrix.smul_apply, Matrix.map_apply, diagonal, of_apply, smul_eq_mul]
      split_ifs
      · rw [act_tmul, ψR_apply, ψM_apply, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]
      · rw [map_zero, mul_zero]

include b bR hbR in

theorem algebraMap_norm_eq_prod (z : R ⊗[F] M) :
    ψR F M R (Algebra.norm R z) = ∏ i, act F M R (e.symm i) z := by
  classical
  have hdet := congrArg Matrix.det (P_mul_L F M R b e bR hbR z)
  rw [det_mul, det_mul, det_diagonal] at hdet
  have hPunit : IsUnit ((P F M b e).map (ψM F M R)).det := by
    have : ((P F M b e).map (ψM F M R)).det = (ψM F M R : M →+* R ⊗[F] M) (P F M b e).det := by
      rw [RingHom.map_det]; rfl
    rw [this]
    exact (isUnit_iff_ne_zero.mpr (det_P_ne_zero F M b e)).map _
  have hL : (Algebra.leftMulMatrix bR z).det = Algebra.norm R z :=
    (Algebra.norm_eq_matrix_det bR z).symm
  have hLS : ((Algebra.leftMulMatrix bR z).map (ψR F M R)).det = ψR F M R (Algebra.norm R z) := by
    rw [← hL, RingHom.map_det]; rfl
  rw [hLS, mul_comm] at hdet
  exact hPunit.mul_right_cancel hdet

end Matrices

theorem result [IsGalois F M] (z : R ⊗[F] M) :
    algebraMap R (R ⊗[F] M) (Algebra.norm R z) =
      ∏ g : M ≃ₐ[F] M, Algebra.TensorProduct.map (AlgHom.id F R) (g : M →ₐ[F] M) z := by
  classical
  set n := Module.finrank F M
  let b : Module.Basis (Fin n) F M := Module.finBasis F M
  have hcard : Fintype.card (M ≃ₐ[F] M) = n := by
    rw [← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank]
  let e : (M ≃ₐ[F] M) ≃ Fin n := Fintype.equivFinOfCardEq hcard
  let bR : Module.Basis (Fin n) R (R ⊗[F] M) := Algebra.TensorProduct.basis R b
  have hbR : ∀ i, bR i = 1 ⊗ₜ[F] b i := fun i => Algebra.TensorProduct.basis_apply b i
  have h := algebraMap_norm_eq_prod F M R b e bR hbR z
  rw [h, ← Equiv.prod_comp e.symm]

end R3NormProd

end

theorem solution
    (F M : Type*) [Field F] [Field M] [Algebra F M] [FiniteDimensional F M] [IsGalois F M]
    (R : Type*) [CommRing R] [Algebra F R] (z : R ⊗[F] M) :
    algebraMap R (R ⊗[F] M) (Algebra.norm R z) =
      ∏ g : M ≃ₐ[F] M, Algebra.TensorProduct.map (AlgHom.id F R) (g : M →ₐ[F] M) z :=
  R3NormProd.result F M R z

end S_Algebra_TensorProduct_algebraMap_norm_eq_prod_map_algEquiv
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_algebraMap_norm_eq_prod_map_algEquiv.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.TensorProduct.algebraMap_norm_eq_prod_map_algEquiv
    (F M : Type*) [Field F] [Field M] [Algebra F M] [FiniteDimensional F M] [IsGalois F M]
    (R : Type*) [CommRing R] [Algebra F R] (z : R ⊗[F] M) :
    algebraMap R (R ⊗[F] M) (Algebra.norm R z) =
      ∏ g : M ≃ₐ[F] M, Algebra.TensorProduct.map (AlgHom.id F R) (g : M →ₐ[F] M) z := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_algebraMap_norm_eq_prod_map_algEquiv.solution

end
