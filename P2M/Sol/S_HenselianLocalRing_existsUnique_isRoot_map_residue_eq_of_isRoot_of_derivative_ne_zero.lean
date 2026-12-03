import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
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
import P2M.Util

namespace P2MW.S_HenselianLocalRing_existsUnique_isRoot_map_residue_eq_of_isRoot_of_derivative_ne_zero

set_option autoImplicit false

open IsLocalRing Polynomial

theorem solution
    {A₀ : Type*} [CommRing A₀] (W : Type*) [CommRing W] [Algebra A₀ W] [IsLocalRing W] [HenselianLocalRing W]
    (h : A₀[X]) (hmonic : h.Monic) (tbar : ResidueField W)
    (hroot : ((h.map (algebraMap A₀ W)).map (IsLocalRing.residue W)).IsRoot tbar)
    (hsimple : ¬ ((h.map (algebraMap A₀ W)).derivative.map (IsLocalRing.residue W)).IsRoot tbar) :
    ∃! t : W, (h.map (algebraMap A₀ W)).IsRoot t ∧ IsLocalRing.residue W t = tbar := by
  classical
  set g : W[X] := h.map (algebraMap A₀ W) with hg
  have hgm : g.Monic := hmonic.map _

  have hres : ∀ (p : W[X]) (x : W),
      (p.map (IsLocalRing.residue W)).eval (IsLocalRing.residue W x) = IsLocalRing.residue W (p.eval x) := by
    intro p x; rw [Polynomial.eval_map, Polynomial.eval₂_at_apply]

  obtain ⟨a₀, ha₀⟩ := IsLocalRing.residue_surjective (R := W) tbar

  have h1 : g.eval a₀ ∈ maximalIdeal W := by
    rw [← IsLocalRing.residue_eq_zero_iff, ← hres, ha₀]; exact hroot
  have h2 : IsUnit (g.derivative.eval a₀) := by
    by_contra hnu
    apply hsimple
    have : IsLocalRing.residue W (g.derivative.eval a₀) = 0 :=
      (IsLocalRing.residue_eq_zero_iff _).mpr ((IsLocalRing.mem_maximalIdeal _).mpr hnu)
    rw [← hres, ha₀] at this
    exact this
  obtain ⟨t, ht, hta⟩ := HenselianLocalRing.is_henselian g hgm a₀ h1 h2
  have htres : IsLocalRing.residue W t = tbar := by
    rw [← ha₀, ← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff]; exact hta
  refine ⟨t, ⟨ht, htres⟩, ?_⟩

  rintro t' ⟨ht', ht'res⟩

  obtain ⟨k, hk⟩ := Polynomial.binomExpansion g t (t' - t)
  rw [add_sub_cancel, show g.eval t' = 0 from ht', show g.eval t = 0 from ht, zero_add] at hk

  have hfac : (t' - t) * (g.derivative.eval t + k * (t' - t)) = 0 := by
    have := hk; linear_combination (exp := 1) -this

  have hd : t' - t ∈ maximalIdeal W := by
    rw [← IsLocalRing.residue_eq_zero_iff, map_sub, htres, ht'res, sub_self]
  have hunit : IsUnit (g.derivative.eval t + k * (t' - t)) := by
    by_contra hnu
    apply hsimple
    have hm : g.derivative.eval t + k * (t' - t) ∈ maximalIdeal W := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have hm2 : g.derivative.eval t ∈ maximalIdeal W := by
      have := (maximalIdeal W).sub_mem hm ((maximalIdeal W).mul_mem_left k hd)
      simpa using this
    have : IsLocalRing.residue W (g.derivative.eval t) = 0 := (IsLocalRing.residue_eq_zero_iff _).mpr hm2
    rw [← hres, htres] at this
    exact this
  have : t' - t = 0 := by
    have := congrArg (· * hunit.unit⁻¹.val) hfac
    simpa [mul_assoc, IsUnit.mul_val_inv] using this
  exact (sub_eq_zero.mp this)

end S_HenselianLocalRing_existsUnique_isRoot_map_residue_eq_of_isRoot_of_derivative_ne_zero
end P2MW

-- merged from Theorems/Thm_HenselianLocalRing_existsUnique_isRoot_map_residue_eq_of_isRoot_of_derivative_ne_zero.lean
section
set_option autoImplicit false

open IsLocalRing Polynomial

theorem HenselianLocalRing.existsUnique_isRoot_map_residue_eq_of_isRoot_of_derivative_ne_zero
    {A₀ : Type*} [CommRing A₀] (W : Type*) [CommRing W] [Algebra A₀ W] [IsLocalRing W] [HenselianLocalRing W]
    (h : A₀[X]) (hmonic : h.Monic) (tbar : ResidueField W)
    (hroot : ((h.map (algebraMap A₀ W)).map (IsLocalRing.residue W)).IsRoot tbar)
    (hsimple : ¬ ((h.map (algebraMap A₀ W)).derivative.map (IsLocalRing.residue W)).IsRoot tbar) :
    ∃! t : W, (h.map (algebraMap A₀ W)).IsRoot t ∧ IsLocalRing.residue W t = tbar := by p2m_exact_reverting @_root_.P2MW.S_HenselianLocalRing_existsUnique_isRoot_map_residue_eq_of_isRoot_of_derivative_ne_zero.solution

end
