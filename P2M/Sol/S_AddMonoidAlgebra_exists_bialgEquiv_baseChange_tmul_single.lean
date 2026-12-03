import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidAlgebra_exists_bialgEquiv_baseChange_tmul_single

set_option autoImplicit false

open scoped TensorProduct

open AddMonoidAlgebra in
set_option maxHeartbeats 4000000 in

theorem solution
    (R S : Type*) [CommRing R] [CommRing S] [Algebra R S] (G : Type*) [AddCommMonoid G] :
    ∃ e : S ⊗[R] AddMonoidAlgebra R G ≃ₐc[S] AddMonoidAlgebra S G,
      ∀ (s : S) (g : G) (r : R), e (s ⊗ₜ AddMonoidAlgebra.single g r) = AddMonoidAlgebra.single g (r • s) := by
  classical
  let e₀ : S ⊗[R] AddMonoidAlgebra R G ≃ₐ[S] AddMonoidAlgebra S G := AddMonoidAlgebra.scalarTensorEquiv R S
  have he₀ : ∀ (s : S) (g : G) (r : R), e₀ (s ⊗ₜ AddMonoidAlgebra.single g r) = AddMonoidAlgebra.single g (r • s) := by
    intro s g r
    simp only [e₀, AddMonoidAlgebra.scalarTensorEquiv_tmul, AddMonoidAlgebra.mapAlgHom_single, Algebra.ofId_apply,
      Algebra.smul_def, AddMonoidAlgebra.coe_algebraMap, Function.comp_apply, AddMonoidAlgebra.single_mul_single,
      zero_add, Algebra.algebraMap_self, RingHom.id_apply, mul_comm s]
  have he₁ : ∀ g : G, e₀ (1 ⊗ₜ AddMonoidAlgebra.single g 1) = AddMonoidAlgebra.single g 1 := fun g => by
    simpa using he₀ 1 g 1
  refine ⟨BialgEquiv.ofAlgEquiv e₀ ?_ ?_, he₀⟩
  · apply Algebra.TensorProduct.ext
    · ext
    · refine AddMonoidAlgebra.algHom_ext (fun g => ?_) (Subsingleton.elim _ _)
      simp only [AlgHom.coe_comp, AlgHom.coe_restrictScalars', Function.comp_apply,
        Algebra.TensorProduct.includeRight_apply, AlgEquiv.coe_algHom, Bialgebra.counitAlgHom_apply]
      rw [he₁]
      simp [AddMonoidAlgebra.counit_single]
  · apply Algebra.TensorProduct.ext
    · ext
    · refine AddMonoidAlgebra.algHom_ext (fun g => ?_) (Subsingleton.elim _ _)
      simp only [AlgHom.coe_comp, AlgHom.coe_restrictScalars', Function.comp_apply,
        Algebra.TensorProduct.includeRight_apply, AlgEquiv.coe_algHom, Bialgebra.comulAlgHom_apply]
      rw [he₁]
      simp [AddMonoidAlgebra.comul_single, CommSemiring.comul_apply, he₁]

end S_AddMonoidAlgebra_exists_bialgEquiv_baseChange_tmul_single
end P2MW

-- merged from Theorems/Thm_AddMonoidAlgebra_exists_bialgEquiv_baseChange_tmul_single.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem AddMonoidAlgebra.exists_bialgEquiv_baseChange_tmul_single
    (R S : Type*) [CommRing R] [CommRing S] [Algebra R S] (G : Type*) [AddCommMonoid G] :
    ∃ e : S ⊗[R] AddMonoidAlgebra R G ≃ₐc[S] AddMonoidAlgebra S G,
      ∀ (s : S) (g : G) (r : R), e (s ⊗ₜ AddMonoidAlgebra.single g r) = AddMonoidAlgebra.single g (r • s) := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidAlgebra_exists_bialgEquiv_baseChange_tmul_single.solution

end
