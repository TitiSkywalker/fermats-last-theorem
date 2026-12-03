import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_WeierstrassCurve_FormalGroupLaw
import Definitions.Def_WeierstrassCurve_FormalGroup
import P2M.Util
namespace P2MW.S_WeierstrassCurve_subst_fgInv_formalW_mul_fgInvDenom

set_option autoImplicit false

open FormalGroup

noncomputable section

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "a₃ a₁ a₄ a₂ a₆ formalW constantCoeff_formalW formalW_eq fgInvDenom fgInv constantCoeff_fgInv eq_subst_formalW obl0"
p2m_open "WeierstrassCurve"

namespace FgInvBranch

open PowerSeries

variable {R : Type*} [CommRing R] (W : WeierstrassCurve R)

theorem eq_subst_formalW_of_constantCoeff_eq_zero {c : R⟦X⟧} (hc : constantCoeff c = 0)
    {u : R⟦X⟧} (hu : constantCoeff u = 0)
    (heq : u = c ^ 3 + C W.a₁ * c * u + C W.a₂ * c ^ 2 * u
      + C W.a₃ * u ^ 2 + C W.a₄ * c * u ^ 2 + C W.a₆ * u ^ 3) :
    u = PowerSeries.subst c W.formalW := by
  have hcs : PowerSeries.HasSubst c := PowerSeries.HasSubst.of_constantCoeff_zero' hc
  set v : R⟦X⟧ := PowerSeries.subst c W.formalW with hv

  have hveq : v = c ^ 3 + C W.a₁ * c * v + C W.a₂ * c ^ 2 * v
      + C W.a₃ * v ^ 2 + C W.a₄ * c * v ^ 2 + C W.a₆ * v ^ 3 := by
    have h := congrArg (PowerSeries.substAlgHom (R := R) hcs) W.formalW_eq
    simp only [map_add, map_mul, map_pow, PowerSeries.substAlgHom_X,
      PowerSeries.coe_substAlgHom, PowerSeries.subst_C] at h
    rw [hv]
    exact h

  have hvc : constantCoeff v = 0 := by
    rw [hv]
    exact PowerSeries.constantCoeff_subst_eq_zero hc W.formalW W.constantCoeff_formalW

  set M : R⟦X⟧ :=
    C W.a₁ * c + C W.a₂ * c ^ 2 + C W.a₃ * (u + v)
      + C W.a₄ * c * (u + v) + C W.a₆ * (u ^ 2 + u * v + v ^ 2) with hM
  have hMδ : (1 - M) * (u - v) = 0 := by
    rw [hM]
    linear_combination heq - hveq
  have hMconst : constantCoeff (1 - M) = 1 := by
    rw [hM]
    simp [map_sub, map_add, map_mul, map_pow, hc, hu, hvc]
  have hunit : IsUnit (1 - M) := by
    rw [PowerSeries.isUnit_iff_constantCoeff, hMconst]
    exact isUnit_one
  have hδ : u - v = 0 := (IsUnit.mul_right_eq_zero hunit).mp hMδ
  exact sub_eq_zero.mp hδ

theorem constantCoeff_fgInvDenom : constantCoeff W.fgInvDenom = 1 := by
  simp only [fgInvDenom, map_sub, map_mul, map_one, PowerSeries.constantCoeff_C,
    PowerSeries.constantCoeff_X, W.constantCoeff_formalW, mul_zero, sub_zero]

theorem fgInvDenom_mul_invOfUnit :
    W.fgInvDenom * PowerSeries.invOfUnit W.fgInvDenom 1 = 1 :=
  PowerSeries.mul_invOfUnit W.fgInvDenom 1 (by rw [constantCoeff_fgInvDenom W]; simp)

theorem neg_formalW_mul_invOfUnit_eq_chart :
    (-W.formalW * PowerSeries.invOfUnit W.fgInvDenom 1)
      = W.fgInv ^ 3 + C W.a₁ * W.fgInv * (-W.formalW * PowerSeries.invOfUnit W.fgInvDenom 1)
        + C W.a₂ * W.fgInv ^ 2 * (-W.formalW * PowerSeries.invOfUnit W.fgInvDenom 1)
        + C W.a₃ * (-W.formalW * PowerSeries.invOfUnit W.fgInvDenom 1) ^ 2
        + C W.a₄ * W.fgInv * (-W.formalW * PowerSeries.invOfUnit W.fgInvDenom 1) ^ 2
        + C W.a₆ * (-W.formalW * PowerSeries.invOfUnit W.fgInvDenom 1) ^ 3 := by
  set E : R⟦X⟧ := PowerSeries.invOfUnit W.fgInvDenom 1 with hE
  set w : R⟦X⟧ := W.formalW with hw
  have hDE : (1 - C W.a₁ * X - C W.a₃ * w) * E = 1 := by
    have h := fgInvDenom_mul_invOfUnit W
    rwa [show W.fgInvDenom = 1 - C W.a₁ * X - C W.a₃ * w from rfl] at h
  have hweq := W.formalW_eq
  rw [← hw] at hweq
  rw [show W.fgInv = -X * E from rfl]
  linear_combination (-E ^ 3) * hweq
    + (w * E * (1 + (1 - C W.a₁ * X - C W.a₃ * w) * E) + C W.a₁ * X * w * E ^ 2
        + C W.a₃ * w ^ 2 * E ^ 2) * hDE

theorem subst_fgInv_formalW_mul_fgInvDenom' :
    PowerSeries.subst W.fgInv W.formalW * W.fgInvDenom = -W.formalW := by
  have hu : constantCoeff (-W.formalW * PowerSeries.invOfUnit W.fgInvDenom 1) = 0 := by
    simp [map_mul, map_neg, W.constantCoeff_formalW]
  have hfix := eq_subst_formalW_of_constantCoeff_eq_zero W W.constantCoeff_fgInv hu
    (neg_formalW_mul_invOfUnit_eq_chart W)
  rw [← hfix, mul_assoc, mul_comm (PowerSeries.invOfUnit W.fgInvDenom 1) W.fgInvDenom,
    fgInvDenom_mul_invOfUnit W, neg_mul, mul_one]

end FgInvBranch

end WeierstrassCurve

end

theorem solution
    {R : Type*} [CommRing R] (W : WeierstrassCurve R) :
    PowerSeries.subst W.fgInv W.formalW * W.fgInvDenom = -W.formalW :=
  WeierstrassCurve.FgInvBranch.subst_fgInv_formalW_mul_fgInvDenom' W
