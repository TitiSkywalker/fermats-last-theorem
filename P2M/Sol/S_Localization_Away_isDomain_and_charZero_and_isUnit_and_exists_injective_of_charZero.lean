import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Localization_Away_isDomain_and_charZero_and_isUnit_and_exists_injective_of_charZero

set_option autoImplicit false

theorem solution
    (M : ℕ) [NeZero M] (k : Type) [Field k] [CharZero k] :
    IsDomain (Localization.Away ((M : ℕ) : ℤ)) ∧ CharZero (Localization.Away ((M : ℕ) : ℤ)) ∧
      IsUnit ((M : ℕ) : Localization.Away ((M : ℕ) : ℤ)) ∧
      ∃ sk : Localization.Away ((M : ℕ) : ℤ) →+* k, Function.Injective sk := by
  have hM : ((M : ℕ) : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne M
  have hMk : IsUnit ((Int.castRingHom k) ((M : ℕ) : ℤ)) := by
    rw [isUnit_iff_ne_zero]
    show (((M : ℕ) : ℤ) : k) ≠ 0
    exact_mod_cast NeZero.ne M
  have hg : ∀ y : Submonoid.powers ((M : ℕ) : ℤ), IsUnit ((Int.castRingHom k) y) := by
    rintro ⟨y, n, rfl⟩
    rw [map_pow]
    exact hMk.pow n
  have hle : Submonoid.powers ((M : ℕ) : ℤ) ≤ nonZeroDivisors ℤ := powers_le_nonZeroDivisors_of_noZeroDivisors hM
  let sk : Localization.Away ((M : ℕ) : ℤ) →+* k := IsLocalization.lift (S := Localization.Away ((M : ℕ) : ℤ)) hg
  have hsk : Function.Injective sk := by
    rw [IsLocalization.lift_injective_iff]
    intro x y
    constructor
    · intro h; rw [(IsLocalization.injective (Localization.Away ((M : ℕ) : ℤ)) hle) h]
    · intro h; rw [Int.cast_injective (α := k) h]
  have hdom : IsDomain (Localization.Away ((M : ℕ) : ℤ)) := Function.Injective.isDomain sk hsk
  refine ⟨hdom, sk.charZero, ?_, sk, hsk⟩
  have := IsLocalization.Away.algebraMap_isUnit (S := Localization.Away ((M : ℕ) : ℤ)) ((M : ℕ) : ℤ)
  rwa [map_natCast] at this

end S_Localization_Away_isDomain_and_charZero_and_isUnit_and_exists_injective_of_charZero
end P2MW

-- merged from Theorems/Thm_Localization_Away_isDomain_and_charZero_and_isUnit_and_exists_injective_of_charZero.lean
section
set_option autoImplicit false

theorem Localization.Away.isDomain_and_charZero_and_isUnit_and_exists_injective_of_charZero
    (M : ℕ) [NeZero M] (k : Type) [Field k] [CharZero k] :
    IsDomain (Localization.Away ((M : ℕ) : ℤ)) ∧ CharZero (Localization.Away ((M : ℕ) : ℤ)) ∧
      IsUnit ((M : ℕ) : Localization.Away ((M : ℕ) : ℤ)) ∧
      ∃ sk : Localization.Away ((M : ℕ) : ℤ) →+* k, Function.Injective sk := by p2m_exact_reverting @_root_.P2MW.S_Localization_Away_isDomain_and_charZero_and_isUnit_and_exists_injective_of_charZero.solution

end
