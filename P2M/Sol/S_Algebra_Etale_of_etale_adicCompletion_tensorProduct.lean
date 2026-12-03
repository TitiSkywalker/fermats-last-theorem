import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Completeness
import Mathlib.RingTheory.Etale.Descent
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Extension.Cotangent.BaseChange
import Mathlib.RingTheory.Finiteness.Descent
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPowerSeries.Equiv
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Etale
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_Etale_of_etale_adicCompletion_tensorProduct

set_option autoImplicit false

universe u v

open scoped TensorProduct in
open IsLocalRing in
theorem solution
    {R : Type u} {S : Type v} [CommRing R] [IsNoetherianRing R] [IsLocalRing R] [CommRing S] [Algebra R S]
    (h : Algebra.Etale (AdicCompletion (IsLocalRing.maximalIdeal R) R)
      ((AdicCompletion (IsLocalRing.maximalIdeal R) R) ⊗[R] S)) :
    Algebra.Etale R S := by
  haveI := h
  haveI : Module.Flat R (AdicCompletion (maximalIdeal R) R) := AdicCompletion.flat_of_isNoetherian _
  haveI : Module.FaithfullyFlat R (AdicCompletion (maximalIdeal R) R) := by
    refine (Module.FaithfullyFlat.iff_flat_and_ideal_smul_eq_top R _).mpr ⟨inferInstance, fun I hI => ?_⟩
    by_contra hne
    have hle : I ≤ maximalIdeal R := IsLocalRing.le_maximalIdeal hne
    have h0 : I • (⊤ : Submodule R (AdicCompletion (maximalIdeal R) R)) ≤ maximalIdeal R ^ 1 • ⊤ :=
      Submodule.smul_mono (by rw [pow_one]; exact hle) le_rfl
    rw [hI] at h0
    have h1 : (maximalIdeal R ^ 1) • (⊤ : Submodule R (AdicCompletion (maximalIdeal R) R)) = ⊤ := top_le_iff.mp h0
    rw [AdicCompletion.pow_smul_top_eq_ker_eval (IsNoetherian.noetherian (maximalIdeal R))] at h1
    obtain ⟨x, hx⟩ := AdicCompletion.eval_surjective (maximalIdeal R) R 1 (Submodule.Quotient.mk 1)
    have hx0 : AdicCompletion.eval (maximalIdeal R) R 1 x = 0 := by
      have hmem : x ∈ LinearMap.ker (AdicCompletion.eval (maximalIdeal R) R 1) := h1 ▸ Submodule.mem_top
      exact hmem
    rw [hx0] at hx
    have h2 : (1 : R) ∈ (maximalIdeal R ^ 1 • ⊤ : Submodule R R) := (Submodule.Quotient.mk_eq_zero _).mp hx.symm
    rw [pow_one, Ideal.smul_eq_mul, Ideal.mul_top] at h2
    exact (maximalIdeal.isMaximal R).ne_top ((Ideal.eq_top_iff_one _).mpr h2)
  exact Algebra.Etale.of_etale_tensorProduct_of_faithfullyFlat (AdicCompletion (maximalIdeal R) R)

end S_Algebra_Etale_of_etale_adicCompletion_tensorProduct
end P2MW

-- merged from Theorems/Thm_Algebra_Etale_of_etale_adicCompletion_tensorProduct.lean
section
set_option autoImplicit false

universe u v

open scoped TensorProduct in

theorem Algebra.Etale.of_etale_adicCompletion_tensorProduct
    {R : Type u} {S : Type v} [CommRing R] [IsNoetherianRing R] [IsLocalRing R] [CommRing S] [Algebra R S]
    (h : Algebra.Etale (AdicCompletion (IsLocalRing.maximalIdeal R) R)
      ((AdicCompletion (IsLocalRing.maximalIdeal R) R) ⊗[R] S)) :
    Algebra.Etale R S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_of_etale_adicCompletion_tensorProduct.solution

end
