import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_forall_germ_mul_mem_map_imp_and_germ_mem_nonZeroDivisors_of_forall_mul_mem_imp

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry IsLocalRing

universe u

namespace StalkifyKit

theorem forall_mul_mem_map_imp {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] (M : Submonoid R) [IsLocalization M S]
    (I : Ideal R) (t : R) (hsat : ∀ s : R, t * s ∈ I → s ∈ I) :
    ∀ r : S, algebraMap R S t * r ∈ I.map (algebraMap R S) → r ∈ I.map (algebraMap R S) := by
  intro r hr
  obtain ⟨⟨a, m⟩, hr'⟩ := IsLocalization.surj M r

  have hta : algebraMap R S (t * a) ∈ I.map (algebraMap R S) := by
    rw [map_mul, ← hr', ← mul_assoc]
    exact Ideal.mul_mem_right _ _ hr
  obtain ⟨⟨b, n⟩, hb⟩ := (IsLocalization.mem_map_algebraMap_iff M S).mp hta

  obtain ⟨c, hc⟩ := (IsLocalization.eq_iff_exists M S).mp (by
    rw [← map_mul] at hb
    exact hb : algebraMap R S (t * a * n) = algebraMap R S b)
  have hmem : (c : R) * (n : R) * a ∈ I := by
    apply hsat
    have : t * ((c : R) * (n : R) * a) = (c : R) * (t * a * (n : R)) := by ring
    rw [this, hc]
    exact Ideal.mul_mem_left _ _ b.2

  have hu : IsUnit (algebraMap R S ((c : R) * (n : R) * (m : R))) :=
    IsLocalization.map_units S ⟨_, Submonoid.mul_mem _ (Submonoid.mul_mem _ c.2 n.2) m.2⟩
  have key : r * algebraMap R S ((c : R) * (n : R) * (m : R)) = algebraMap R S ((c : R) * (n : R) * a) := by
    rw [map_mul, ← mul_assoc, mul_comm r, mul_assoc, hr', ← map_mul]
  have : r = algebraMap R S ((c : R) * (n : R) * a) * ↑(hu.unit⁻¹) := by
    rw [← key, mul_assoc, IsUnit.mul_val_inv, mul_one]
  rw [this]
  exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ hmem)

end StalkifyKit

theorem solution
    {X : Scheme.{u}} (I : X.IdealSheafData) (U : X.affineOpens) (x : ↥X) (hx : x ∈ (U : X.Opens)) (t : Γ(X, U))
    (hsat : ∀ s : Γ(X, U), t * s ∈ I.ideal U → s ∈ I.ideal U) (ht : t ∈ nonZeroDivisors Γ(X, U)) :
    (∀ r : X.presheaf.stalk x,
        X.presheaf.germ (U : X.Opens) x hx t * r ∈ (I.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom →
          r ∈ (I.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom) ∧
      X.presheaf.germ (U : X.Opens) x hx t ∈ nonZeroDivisors (X.presheaf.stalk x) := by
  classical
  letI alg : Algebra Γ(X, U) (X.presheaf.stalk x) := TopCat.Presheaf.algebra_section_stalk X.presheaf ⟨x, hx⟩
  haveI hloc : IsLocalization.AtPrime (X.presheaf.stalk x) (U.2.primeIdealOf ⟨x, hx⟩).asIdeal := U.2.isLocalization_stalk ⟨x, hx⟩
  have halg : (algebraMap Γ(X, U) (X.presheaf.stalk x)) = (X.presheaf.germ (U : X.Opens) x hx).hom := rfl
  refine ⟨?_, ?_⟩
  · intro r hr
    have := StalkifyKit.forall_mul_mem_map_imp (U.2.primeIdealOf ⟨x, hx⟩).asIdeal.primeCompl (I.ideal U) t hsat r
    rw [halg] at this
    exact this hr
  · have := IsLocalization.nonZeroDivisors_le_comap (M := (U.2.primeIdealOf ⟨x, hx⟩).asIdeal.primeCompl)
      (S := X.presheaf.stalk x) ht
    rw [Submonoid.mem_comap, halg] at this
    exact this

end S_AlgebraicGeometry_Scheme_IdealSheafData_forall_germ_mul_mem_map_imp_and_germ_mem_nonZeroDivisors_of_forall_mul_mem_imp
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_IdealSheafData_forall_germ_mul_mem_map_imp_and_germ_mem_nonZeroDivisors_of_forall_mul_mem_imp.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry IsLocalRing

universe u

theorem AlgebraicGeometry.Scheme.IdealSheafData.forall_germ_mul_mem_map_imp_and_germ_mem_nonZeroDivisors_of_forall_mul_mem_imp
    {X : Scheme.{u}} (I : X.IdealSheafData) (U : X.affineOpens) (x : ↥X) (hx : x ∈ (U : X.Opens)) (t : Γ(X, U))
    (hsat : ∀ s : Γ(X, U), t * s ∈ I.ideal U → s ∈ I.ideal U) (ht : t ∈ nonZeroDivisors Γ(X, U)) :
    (∀ r : X.presheaf.stalk x,
        X.presheaf.germ (U : X.Opens) x hx t * r ∈ (I.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom →
          r ∈ (I.ideal U).map (X.presheaf.germ (U : X.Opens) x hx).hom) ∧
      X.presheaf.germ (U : X.Opens) x hx t ∈ nonZeroDivisors (X.presheaf.stalk x) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_forall_germ_mul_mem_map_imp_and_germ_mem_nonZeroDivisors_of_forall_mul_mem_imp.solution

end
