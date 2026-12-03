import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Coalgebra.CoassocSimps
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_toConv_id_pow_eq_one_baseChange

set_option autoImplicit false

universe u v w

namespace HopfAlgebra
namespace UniversalPointBC
p2m_open "HopfAlgebra"

open scoped TensorProduct

variable {R : Type u} [CommRing R] (R' : Type w) [CommRing R'] [Algebra R R']
variable {H : Type v} [CommRing H] [HopfAlgebra R H]

noncomputable abbrev bc (u : H →ₐ[R] H) : R' ⊗[R] H →ₐ[R'] R' ⊗[R] H :=
  Algebra.TensorProduct.map (AlgHom.id R' R') u

theorem convMul_bc_tmul (u v : WithConv (H →ₐ[R] H)) (s : R') (h : H) :
    (WithConv.toConv (bc R' u.ofConv) * WithConv.toConv (bc R' v.ofConv)).ofConv (s ⊗ₜ[R] h) =
      s ⊗ₜ[R] (u * v).ofConv h := by
  classical
  rw [AlgHom.convMul_apply, AlgHom.convMul_apply, TensorProduct.comul_tmul]
  let ρ := Coalgebra.Repr.arbitrary R h
  rw [← ρ.eq]
  change (Algebra.TensorProduct.lift (bc R' u.ofConv) (bc R' v.ofConv) _)
      ((TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R' R R' R' R' H H)
        ((1 ⊗ₜ[R'] s) ⊗ₜ[R] ∑ i ∈ ρ.index, ρ.left i ⊗ₜ[R] ρ.right i)) =
    s ⊗ₜ[R] (Algebra.TensorProduct.lift u.ofConv v.ofConv _) (∑ i ∈ ρ.index, ρ.left i ⊗ₜ[R] ρ.right i)
  rw [TensorProduct.tmul_sum, map_sum, map_sum, map_sum, TensorProduct.tmul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [TensorProduct.AlgebraTensorModule.tensorTensorTensorComm_tmul, Algebra.TensorProduct.lift_tmul,
    Algebra.TensorProduct.lift_tmul]
  simp [bc, Algebra.TensorProduct.tmul_mul_tmul]

theorem convMul_bc (u v : WithConv (H →ₐ[R] H)) :
    WithConv.toConv (bc R' u.ofConv) * WithConv.toConv (bc R' v.ofConv) =
      WithConv.toConv (bc R' (u * v).ofConv) := by
  apply WithConv.ext
  apply AlgHom.toLinearMap_injective
  apply TensorProduct.AlgebraTensorModule.ext
  intro s h
  change (WithConv.toConv (bc R' u.ofConv) * WithConv.toConv (bc R' v.ofConv)).ofConv (s ⊗ₜ[R] h) =
    (bc R' (u * v).ofConv) (s ⊗ₜ[R] h)
  rw [convMul_bc_tmul]
  simp [bc]

theorem convOne_bc :
    (1 : WithConv (R' ⊗[R] H →ₐ[R'] R' ⊗[R] H)) =
      WithConv.toConv (bc R' (1 : WithConv (H →ₐ[R] H)).ofConv) := by
  apply WithConv.ext
  apply AlgHom.toLinearMap_injective
  apply TensorProduct.AlgebraTensorModule.ext
  intro s h
  rw [AlgHom.convOne_def, AlgHom.convOne_def]
  change algebraMap R' (R' ⊗[R] H) (Coalgebra.counit (s ⊗ₜ[R] h)) =
    s ⊗ₜ[R] algebraMap R H (Coalgebra.counit h)
  rw [TensorProduct.counit_tmul]
  change algebraMap R' (R' ⊗[R] H) (Coalgebra.counit (R := R) h • s) = _
  rw [Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply,
    TensorProduct.smul_tmul, Algebra.algebraMap_eq_smul_one]

theorem pow_bc (u : WithConv (H →ₐ[R] H)) (k : ℕ) :
    (WithConv.toConv (bc R' u.ofConv)) ^ k = WithConv.toConv (bc R' (u ^ k).ofConv) := by
  induction k with
  | zero => rw [pow_zero, pow_zero, convOne_bc]
  | succ k ih => rw [pow_succ, pow_succ, ih, convMul_bc]

end HopfAlgebra.UniversalPointBC

open scoped TensorProduct in
open HopfAlgebra.UniversalPointBC in
theorem solution
    {R : Type u} [CommRing R] (R' : Type w) [CommRing R'] [Algebra R R']
    {H : Type v} [CommRing H] [HopfAlgebra R H] (m : ℕ)
    (h : (WithConv.toConv (AlgHom.id R H)) ^ m = 1) :
    (WithConv.toConv (AlgHom.id R' (TensorProduct R R' H))) ^ m = 1 := by
  have hid : AlgHom.id R' (R' ⊗[R] H) = bc R' (WithConv.toConv (AlgHom.id R H)).ofConv := by
    change AlgHom.id R' (R' ⊗[R] H) = Algebra.TensorProduct.map (AlgHom.id R' R') (AlgHom.id R H)
    exact Algebra.TensorProduct.map_id.symm
  rw [hid]
  change (WithConv.toConv (bc R' (WithConv.toConv (AlgHom.id R H)).ofConv)) ^ m = 1
  rw [pow_bc, h, ← convOne_bc]

end S_HopfAlgebra_toConv_id_pow_eq_one_baseChange
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_toConv_id_pow_eq_one_baseChange.lean
section
universe u v w

theorem HopfAlgebra.toConv_id_pow_eq_one_baseChange
    {R : Type u} [CommRing R] (R' : Type w) [CommRing R'] [Algebra R R']
    {H : Type v} [CommRing H] [HopfAlgebra R H] (m : ℕ)
    (h : (WithConv.toConv (AlgHom.id R H)) ^ m = 1) :
    (WithConv.toConv (AlgHom.id R' (TensorProduct R R' H))) ^ m = 1 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_toConv_id_pow_eq_one_baseChange.solution

end
