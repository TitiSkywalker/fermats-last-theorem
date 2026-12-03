import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_counit_finitePartIdempotent
set_option maxHeartbeats 1600000

open scoped TensorProduct

open IsLocalRing

namespace FinitePart

section Away
variable {H : Type*} [CommRing H]

end Away

section Local
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [Algebra R H]

end Local

end FinitePart

section Counit
open IsLocalRing
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

theorem FinitePart.counit_eq_one {e : H} (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (maximalIdeal R) = ⊤) :
    Coalgebra.counit (R := R) e = 1 := by

  set c : R := Coalgebra.counit (R := R) e with hc
  have hcid : IsIdempotentElem c := by
    change c * c = c
    rw [hc, ← Bialgebra.counitAlgHom_apply, ← map_mul, he.eq]
  rcases IsLocalRing.isUnit_or_isUnit_one_sub_self c with hu | hu
  ·
    exact hu.mul_left_cancel (by rw [hcid.eq, mul_one])
  ·
    exfalso
    have hc0 : c = 0 := by
      have h := hu.mul_left_cancel (show (1 - c) * c = (1 - c) * 0 by
        rw [mul_zero, sub_mul, one_mul, hcid.eq, sub_self])
      exact h

    have hunit : IsUnit (Bialgebra.counitAlgHom R H (1 - e)) := by
      rw [map_sub, map_one, Bialgebra.counitAlgHom_apply, ← hc, hc0, sub_zero]
      exact isUnit_one
    let ε' : Localization.Away (1 - e) →+* R :=
      IsLocalization.Away.lift (1 - e) (g := (Bialgebra.counitAlgHom R H : H →+* R)) hunit
    have hε' : ∀ r : R, ε' (algebraMap R (Localization.Away (1 - e)) r) = r := fun r => by
      rw [IsScalarTower.algebraMap_apply R H (Localization.Away (1 - e)), IsLocalization.Away.lift_eq]
      exact (Bialgebra.counitAlgHom R H).commutes r
    have h1 : Ideal.map ε' (Ideal.map (algebraMap R (Localization.Away (1 - e))) (maximalIdeal R)) = ⊤ := by
      rw [hgen, Ideal.map_top]
    rw [Ideal.map_map, show ε'.comp (algebraMap R (Localization.Away (1 - e))) = RingHom.id R from RingHom.ext hε',
      Ideal.map_id] at h1
    exact (maximalIdeal.isMaximal R).ne_top h1

end Counit

section MapAlong
open IsLocalRing
variable {R : Type*} [CommRing R] {H H' : Type*} [CommRing H] [CommRing H'] [Algebra R H] [Algebra R H']

end MapAlong

section Antipode
open IsLocalRing HopfAlgebra

variable {R : Type*} [CommRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

noncomputable def FinitePart.antipodeAlgHom : H →ₐ[R] H :=
  AlgHom.ofLinearMap (HopfAlgebraStruct.antipode R) antipode_one (fun a b => by rw [antipode_mul, mul_comm])

@[scoped simp] theorem FinitePart.antipodeAlgHom_apply (a : H) :
    FinitePart.antipodeAlgHom (R := R) a = HopfAlgebraStruct.antipode R a := rfl

p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

variable [IsLocalRing R]

end Antipode
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

section Galois
open HopfAlgebra

variable {R : Type*} [CommRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

namespace FinitePart

local notation "L" => (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H)
local notation "Rg" => (Algebra.TensorProduct.includeRight : H →ₐ[R] H ⊗[R] H)
local notation "Sₐ" => (FinitePart.antipodeAlgHom (R := R) (H := H))

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"
end Galois
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

section DeltaMain
open IsLocalRing HopfAlgebra

namespace FinitePart

variable {R : Type*} [CommRing R]

variable {H : Type*} [CommRing H]

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"
end DeltaMain
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

section DeltaCard
open IsLocalRing HopfAlgebra

namespace FinitePart
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

local notation "L" => (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H)
local notation "Rg" => (Algebra.TensorProduct.includeRight : H →ₐ[R] H ⊗[R] H)

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"
end DeltaCard
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

theorem solution
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    Coalgebra.counit (R := R) e = 1 :=
  FinitePart.counit_eq_one he hgen

end S_HopfAlgebra_counit_finitePartIdempotent
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_counit_finitePartIdempotent.lean
section
open scoped TensorProduct

theorem HopfAlgebra.counit_finitePartIdempotent
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    Coalgebra.counit (R := R) e = 1 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_counit_finitePartIdempotent.solution

end
