import Mathlib.Algebra.Category.Ring.FilteredColimits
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
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Completeness
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Exactness
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPowerSeries.Equiv
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AdicCompletion_ringEquiv_eq_of_forall_apply_algebraMap_eq_of_isLocalRing
set_option autoImplicit false

open IsLocalRing

namespace FltWs21
namespace ComplUniq

variable {R : Type*} [CommRing R] (I : Ideal R)

theorem map_mem_pow_smul_top (e : AdicCompletion I R →+* AdicCompletion I R)
    (he : ∀ r : R, e (algebraMap R (AdicCompletion I R) r) = algebraMap R (AdicCompletion I R) r) (n : ℕ)
    {x : AdicCompletion I R} (hx : x ∈ (I ^ n • ⊤ : Submodule R (AdicCompletion I R))) :
    e x ∈ (I ^ n • ⊤ : Submodule R (AdicCompletion I R)) := by
  refine Submodule.smul_induction_on hx ?_ ?_
  · intro r hr y _
    rw [Algebra.smul_def, map_mul, he, ← Algebra.smul_def]
    exact Submodule.smul_mem_smul hr Submodule.mem_top
  · intro a b ha hb
    rw [map_add]
    exact Submodule.add_mem _ ha hb

theorem apply_eq_self_of_forall_apply_algebraMap (hI : I.FG) (e : AdicCompletion I R →+* AdicCompletion I R)
    (he : ∀ r : R, e (algebraMap R (AdicCompletion I R) r) = algebraMap R (AdicCompletion I R) r)
    (x : AdicCompletion I R) : e x = x := by
  apply AdicCompletion.ext
  intro n
  obtain ⟨r, hr⟩ := Submodule.Quotient.mk_surjective _ (x.val n)
  have hval : (algebraMap R (AdicCompletion I R) r).val n = x.val n := by
    rw [AdicCompletion.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, AdicCompletion.of_apply]
    exact hr
  have hmem : x - algebraMap R (AdicCompletion I R) r ∈ (I ^ n • ⊤ : Submodule R (AdicCompletion I R)) := by
    rw [AdicCompletion.pow_smul_top_eq_ker_eval hI, LinearMap.mem_ker, map_sub, AdicCompletion.eval_apply,
      AdicCompletion.eval_apply, hval, sub_self]
  have hmem' := map_mem_pow_smul_top I e he n hmem
  rw [map_sub, he, AdicCompletion.pow_smul_top_eq_ker_eval hI, LinearMap.mem_ker, map_sub, sub_eq_zero,
    AdicCompletion.eval_apply, AdicCompletion.eval_apply, hval] at hmem'
  exact hmem'

end FltWs21.ComplUniq

theorem solution
    {R : Type*} [CommRing R] [IsNoetherianRing R] [IsLocalRing R]
    (e₁ e₂ : AdicCompletion (IsLocalRing.maximalIdeal R) R ≃+* AdicCompletion (IsLocalRing.maximalIdeal R) R)
    (h : ∀ r : R, e₁ (algebraMap R (AdicCompletion (IsLocalRing.maximalIdeal R) R) r)
      = e₂ (algebraMap R (AdicCompletion (IsLocalRing.maximalIdeal R) R) r)) :
    e₁ = e₂ := by
  have hI : (IsLocalRing.maximalIdeal R).FG := IsNoetherian.noetherian _
  apply RingEquiv.ext
  intro x
  have key := FltWs21.ComplUniq.apply_eq_self_of_forall_apply_algebraMap (IsLocalRing.maximalIdeal R) hI
    ((e₂.symm : AdicCompletion (IsLocalRing.maximalIdeal R) R ≃+* _).toRingHom.comp e₁.toRingHom)
    (fun r => by
      show e₂.symm (e₁ (algebraMap R _ r)) = algebraMap R _ r
      rw [h r, RingEquiv.symm_apply_apply]) x
  have key' : e₂.symm (e₁ x) = x := key
  have := congrArg e₂ key'
  rwa [RingEquiv.apply_symm_apply] at this

end S_AdicCompletion_ringEquiv_eq_of_forall_apply_algebraMap_eq_of_isLocalRing
end P2MW

-- merged from Theorems/Thm_AdicCompletion_ringEquiv_eq_of_forall_apply_algebraMap_eq_of_isLocalRing.lean
section
set_option autoImplicit false

theorem AdicCompletion.ringEquiv_eq_of_forall_apply_algebraMap_eq_of_isLocalRing
    {R : Type*} [CommRing R] [IsNoetherianRing R] [IsLocalRing R]
    (e₁ e₂ : AdicCompletion (IsLocalRing.maximalIdeal R) R ≃+* AdicCompletion (IsLocalRing.maximalIdeal R) R)
    (h : ∀ r : R, e₁ (algebraMap R (AdicCompletion (IsLocalRing.maximalIdeal R) R) r)
      = e₂ (algebraMap R (AdicCompletion (IsLocalRing.maximalIdeal R) R) r)) :
    e₁ = e₂ := by p2m_exact_reverting @_root_.P2MW.S_AdicCompletion_ringEquiv_eq_of_forall_apply_algebraMap_eq_of_isLocalRing.solution

end
