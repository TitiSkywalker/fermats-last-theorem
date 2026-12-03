import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ringKrullDim_localization_eq_one_of_isPrincipalIdealRing_of_flat

theorem ringKrullDim_localization_eq_one_of_isPrincipalIdealRing_of_flat
    (D : Type*) {C : Type*} [CommRing D] [IsDomain D] [IsPrincipalIdealRing D] (hD : ¬ IsField D)
    [CommRing C] [Algebra D C] [Module.Finite D C] [Module.Flat D C]
    (m : Ideal C) [m.IsMaximal] :
    ringKrullDim (Localization.AtPrime m) = 1 := by
  have hle : m.height ≤ (1 : ℕ) := by
    rw [Ideal.height_le_iff]
    intro q hq hqm
    have hlt : q.comap (algebraMap D C) < m.comap (algebraMap D C) :=
      Ideal.IsIntegral.comap_lt_comap hqm
    have hqbot : q.comap (algebraMap D C) = ⊥ := by
      by_contra hne
      have hmax : (q.comap (algebraMap D C)).IsMaximal :=
        Ring.DimensionLEOne.maximalOfPrime hne inferInstance
      exact hlt.ne (hmax.eq_of_le (Ideal.IsPrime.ne_top inferInstance) hlt.le)
    have h0 : q.height = 0 := by
      rw [Ideal.height_eq_zero_iff]
      refine ⟨⟨hq, bot_le⟩, fun q' hq' hle' => ?_⟩
      by_contra hnot
      haveI := hq'.1
      have hlt' : q' < q := lt_of_le_of_ne hle' (fun e => hnot (e ▸ le_rfl))
      have := Ideal.IsIntegral.comap_lt_comap (R := D) hlt'
      rw [hqbot] at this
      exact not_lt_bot this
    simp [h0]
  have hge : (1 : ℕ∞) ≤ m.height := by
    have hmu : (m.under D).IsMaximal := Ideal.IsMaximal.under D m
    have hne : m.under D ≠ ⊥ := Ring.ne_bot_of_isMaximal_of_not_isField hmu hD
    haveI : Algebra.HasGoingDown D C := Algebra.HasGoingDown.of_flat
    obtain ⟨P, hPm, hP, -⟩ := Ideal.exists_ideal_lt_liesOver_of_lt (p := (⊥ : Ideal D))
      (q := m.under D) m (bot_lt_iff_ne_bot.mpr hne)
    by_contra hlt1
    have h0 : m.height = 0 := ENat.lt_one_iff_eq_zero.mp (not_le.mp hlt1)
    rw [Ideal.height_eq_zero_iff] at h0
    exact hPm.ne (le_antisymm hPm.le (h0.2 ⟨hP, bot_le⟩ hPm.le))
  have h1 : m.height = 1 := le_antisymm (by exact_mod_cast hle) hge
  rw [IsLocalization.AtPrime.ringKrullDim_eq_height m (Localization.AtPrime m), h1]
  rfl

theorem solution
    (D : Type*) {C : Type*} [CommRing D] [IsDomain D] [IsPrincipalIdealRing D] (hD : ¬ IsField D)
    [CommRing C] [Algebra D C] [Module.Finite D C] [Module.Flat D C]
    (m : Ideal C) [m.IsMaximal] :
    ringKrullDim (Localization.AtPrime m) = 1 :=
  ringKrullDim_localization_eq_one_of_isPrincipalIdealRing_of_flat D hD m

end S_ringKrullDim_localization_eq_one_of_isPrincipalIdealRing_of_flat
end P2MW

-- merged from Theorems/Thm_ringKrullDim_localization_eq_one_of_isPrincipalIdealRing_of_flat.lean
section
theorem ringKrullDim_localization_eq_one_of_isPrincipalIdealRing_of_flat
    (D : Type*) {C : Type*} [CommRing D] [IsDomain D] [IsPrincipalIdealRing D] (hD : ¬ IsField D)
    [CommRing C] [Algebra D C] [Module.Finite D C] [Module.Flat D C]
    (m : Ideal C) [m.IsMaximal] :
    ringKrullDim (Localization.AtPrime m) = 1 := by p2m_exact_reverting @_root_.P2MW.S_ringKrullDim_localization_eq_one_of_isPrincipalIdealRing_of_flat.solution

end
