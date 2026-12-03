import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_map_algebraMap_localization_atPrime_eq_of_map_comp_eq_of_faithfullyFlat

set_option autoImplicit false

theorem solution
    {R S : Type} [CommRing R] [CommRing S] (𝔭 : Ideal R) [𝔭.IsPrime]
    (ψ : Localization.AtPrime 𝔭 →+* S)
    (hψ : letI : Algebra (Localization.AtPrime 𝔭) S := ψ.toAlgebra;
      Module.FaithfullyFlat (Localization.AtPrime 𝔭) S)
    (I J : Ideal R)
    (h : I.map (ψ.comp (algebraMap R (Localization.AtPrime 𝔭))) = J.map (ψ.comp (algebraMap R (Localization.AtPrime 𝔭)))) :
    I.map (algebraMap R (Localization.AtPrime 𝔭)) = J.map (algebraMap R (Localization.AtPrime 𝔭)) := by
  letI inst : Algebra (Localization.AtPrime 𝔭) S := ψ.toAlgebra
  haveI : Module.FaithfullyFlat (Localization.AtPrime 𝔭) S := hψ
  have hψeq : ψ = algebraMap (Localization.AtPrime 𝔭) S := rfl
  have h' : (I.map (algebraMap R (Localization.AtPrime 𝔭))).map (algebraMap (Localization.AtPrime 𝔭) S) =
      (J.map (algebraMap R (Localization.AtPrime 𝔭))).map (algebraMap (Localization.AtPrime 𝔭) S) := by
    rw [Ideal.map_map, Ideal.map_map, ← hψeq]; exact h
  have := congrArg (Ideal.comap (algebraMap (Localization.AtPrime 𝔭) S)) h'
  simpa only [Ideal.comap_map_eq_self_of_faithfullyFlat] using this

end S_Ideal_map_algebraMap_localization_atPrime_eq_of_map_comp_eq_of_faithfullyFlat
end P2MW

-- merged from Theorems/Thm_Ideal_map_algebraMap_localization_atPrime_eq_of_map_comp_eq_of_faithfullyFlat.lean
section
set_option autoImplicit false

theorem Ideal.map_algebraMap_localization_atPrime_eq_of_map_comp_eq_of_faithfullyFlat
    {R S : Type} [CommRing R] [CommRing S] (𝔭 : Ideal R) [𝔭.IsPrime]
    (ψ : Localization.AtPrime 𝔭 →+* S)
    (hψ : letI : Algebra (Localization.AtPrime 𝔭) S := ψ.toAlgebra;
      Module.FaithfullyFlat (Localization.AtPrime 𝔭) S)
    (I J : Ideal R)
    (h : I.map (ψ.comp (algebraMap R (Localization.AtPrime 𝔭))) = J.map (ψ.comp (algebraMap R (Localization.AtPrime 𝔭)))) :
    I.map (algebraMap R (Localization.AtPrime 𝔭)) = J.map (algebraMap R (Localization.AtPrime 𝔭)) := by p2m_exact_reverting @_root_.P2MW.S_Ideal_map_algebraMap_localization_atPrime_eq_of_map_comp_eq_of_faithfullyFlat.solution

end
