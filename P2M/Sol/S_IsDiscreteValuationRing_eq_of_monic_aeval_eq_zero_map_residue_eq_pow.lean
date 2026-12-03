import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_eq_of_monic_aeval_eq_zero_map_residue_eq_pow

set_option autoImplicit false

open Polynomial IsLocalRing

namespace Ws50RT

theorem eq_of_monic_aeval_eq_zero_map_residue_eq_pow
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {F : Type} [Field F] [Algebra 𝒪 F] (hinj : Function.Injective (algebraMap 𝒪 F))
    (x : F) (c c' : ResidueField 𝒪)
    (R : Polynomial 𝒪) (hR : R.Monic) (hRx : aeval x R = 0)
    (hRc : R.map (residue 𝒪) = (X - C c) ^ R.natDegree)
    (R' : Polynomial 𝒪) (hR' : R'.Monic) (hR'x : aeval x R' = 0)
    (hR'c : R'.map (residue 𝒪) = (X - C c') ^ R'.natDegree) :
    c = c' := by
  haveI : Module.IsTorsionFree 𝒪 F := Module.isTorsionFree_iff_algebraMap_injective.mpr hinj
  have hint : IsIntegral 𝒪 x := ⟨R, hR, by rwa [← aeval_def]⟩
  set m := minpoly 𝒪 x with hm
  have hmR : m ∣ R := (minpoly.isIntegrallyClosed_dvd_iff hint R).mp hRx
  have hmR' : m ∣ R' := (minpoly.isIntegrallyClosed_dvd_iff hint R').mp hR'x
  have hmmonic : m.Monic := minpoly.monic hint
  have hdeg : 0 < m.natDegree := minpoly.natDegree_pos hint

  set mb := m.map (residue 𝒪) with hmb
  have hmb1 : mb ∣ (X - C c) ^ R.natDegree := hRc ▸ Polynomial.map_dvd (residue 𝒪) hmR
  have hmb2 : mb ∣ (X - C c') ^ R'.natDegree := hR'c ▸ Polynomial.map_dvd (residue 𝒪) hmR'
  have hmbdeg : mb.natDegree = m.natDegree := hmmonic.natDegree_map (residue 𝒪)
  by_contra hcc
  have hcop : IsCoprime ((X - C c) ^ R.natDegree) ((X - C c') ^ R'.natDegree) := by
    apply IsCoprime.pow
    have := Polynomial.pairwise_coprime_X_sub_C (K := ResidueField 𝒪) (s := id) Function.injective_id hcc
    exact this
  have hunit : IsUnit mb := hcop.isUnit_of_dvd' hmb1 hmb2
  have : mb.natDegree = 0 := Polynomial.natDegree_eq_zero_of_isUnit hunit
  omega

end Ws50RT

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {F : Type} [Field F] [Algebra 𝒪 F] (hinj : Function.Injective (algebraMap 𝒪 F))
    (x : F) (c c' : IsLocalRing.ResidueField 𝒪)
    (R : Polynomial 𝒪) (hR : R.Monic) (hRx : Polynomial.aeval x R = 0)
    (hRc : R.map (IsLocalRing.residue 𝒪) = (Polynomial.X - Polynomial.C c) ^ R.natDegree)
    (R' : Polynomial 𝒪) (hR' : R'.Monic) (hR'x : Polynomial.aeval x R' = 0)
    (hR'c : R'.map (IsLocalRing.residue 𝒪) = (Polynomial.X - Polynomial.C c') ^ R'.natDegree) :
    c = c' :=
  Ws50RT.eq_of_monic_aeval_eq_zero_map_residue_eq_pow hinj x c c' R hR hRx hRc R' hR' hR'x hR'c

end S_IsDiscreteValuationRing_eq_of_monic_aeval_eq_zero_map_residue_eq_pow
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_eq_of_monic_aeval_eq_zero_map_residue_eq_pow.lean
section
set_option autoImplicit false

open Polynomial IsLocalRing

theorem IsDiscreteValuationRing.eq_of_monic_aeval_eq_zero_map_residue_eq_pow
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {F : Type} [Field F] [Algebra 𝒪 F] (hinj : Function.Injective (algebraMap 𝒪 F))
    (x : F) (c c' : IsLocalRing.ResidueField 𝒪)
    (R : Polynomial 𝒪) (hR : R.Monic) (hRx : Polynomial.aeval x R = 0)
    (hRc : R.map (IsLocalRing.residue 𝒪) = (Polynomial.X - Polynomial.C c) ^ R.natDegree)
    (R' : Polynomial 𝒪) (hR' : R'.Monic) (hR'x : Polynomial.aeval x R' = 0)
    (hR'c : R'.map (IsLocalRing.residue 𝒪) = (Polynomial.X - Polynomial.C c') ^ R'.natDegree) :
    c = c' := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_eq_of_monic_aeval_eq_zero_map_residue_eq_pow.solution

end
