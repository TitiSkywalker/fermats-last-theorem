import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import P2M.Util
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PNat.Order
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module

namespace P2MW.S_AlgebraicGeometry_Scheme_finite_of_isClosed_of_genericPoint_notMem

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Topology

namespace OneDimAux

private lemma isClosed_singleton_of_ne_genericPoint {X : Scheme.{u}} [IsIntegral X]
    [IsLocallyNoetherian X] (hdim : ∀ x : X, ringKrullDim (X.presheaf.stalk x) ≤ 1)
    {z : X} (hz : z ≠ genericPoint X) : IsClosed ({z} : Set X) := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hzx : z ⤳ x := specializes_iff_mem_closure.mpr hx
  obtain ⟨U, hU, hxU, -⟩ := exists_isAffineOpen_mem_and_subset (X := X) (x := x) (U := ⊤) trivial
  have hzU : z ∈ U := hzx.mem_open U.isOpen hxU
  have hηU : genericPoint X ∈ U := (genericPoint_specializes x).mem_open U.isOpen hxU
  haveI : Nonempty U := ⟨⟨x, hxU⟩⟩
  haveI : IsNoetherianRing Γ(X, U) := IsLocallyNoetherian.component_noetherian ⟨U, hU⟩
  letI := TopCat.Presheaf.algebra_section_stalk X.presheaf (⟨x, hxU⟩ : U)

  set px := hU.primeIdealOf ⟨x, hxU⟩ with hpx
  set pz := hU.primeIdealOf ⟨z, hzU⟩ with hpz
  have hle : pz ≤ px := by
    rw [PrimeSpectrum.le_iff_specializes, hpz, hpx]
    refine Specializes.map ?_ hU.isoSpec.hom.base.hom.continuous
    exact (IsInducing.subtypeVal.specializes_iff).mp hzx

  have hloc := hU.isLocalization_stalk ⟨x, hxU⟩
  have hheight : (px.asIdeal.height : WithBot ℕ∞) ≤ 1 := by
    rw [← IsLocalization.AtPrime.ringKrullDim_eq_height px.asIdeal
      (X.presheaf.stalk ((⟨x, hxU⟩ : U) : X))]
    exact hdim x
  rcases eq_or_ne pz px with h | h
  ·
    have := congrArg hU.fromSpec h
    rw [hpz, hpx, hU.fromSpec_primeIdealOf, hU.fromSpec_primeIdealOf] at this
    exact Set.mem_singleton_iff.mpr this.symm
  · exfalso
    have hlt : pz < px := lt_of_le_of_ne hle h
    rcases eq_or_ne pz.asIdeal ⊥ with hbot | hbot
    ·
      apply hz
      have hgen : pz = genericPoint (Spec Γ(X, U)) := by
        rw [genericPoint_eq_bot_of_affine]; exact PrimeSpectrum.ext hbot
      have := hU.fromSpec_primeIdealOf ⟨z, hzU⟩
      rw [← hpz, hgen, ← hU.primeIdealOf_genericPoint, hU.fromSpec_primeIdealOf] at this
      exact this.symm
    ·
      have h1 : (⊥ : Ideal Γ(X, U)).height < pz.asIdeal.height :=
        Ideal.height_strict_mono_of_isPrime_of_isPrime (bot_lt_iff_ne_bot.mpr hbot)
      have h2 : pz.asIdeal.height < px.asIdeal.height :=
        Ideal.height_strict_mono_of_isPrime_of_isPrime hlt
      rw [Ideal.height_bot] at h1
      have e1 : (1 : ℕ∞) ≤ pz.asIdeal.height := by
        have := Order.add_one_le_of_lt h1; rwa [zero_add] at this
      have e2 : pz.asIdeal.height + 1 ≤ px.asIdeal.height := Order.add_one_le_of_lt h2
      have h3 : (2 : ℕ∞) ≤ px.asIdeal.height :=
        calc (2 : ℕ∞) = 1 + 1 := one_add_one_eq_two.symm
          _ ≤ pz.asIdeal.height + 1 := by gcongr
          _ ≤ px.asIdeal.height := e2
      have h4 : ((2 : ℕ∞) : WithBot ℕ∞) ≤ ((1 : ℕ∞) : WithBot ℕ∞) :=
        (WithBot.coe_le_coe.mpr h3).trans hheight
      rw [WithBot.coe_le_coe] at h4
      exact absurd h4 (by norm_num)

end OneDimAux

open OneDimAux in
theorem solution {X : Scheme.{u}} [IsIntegral X]
    [IsLocallyNoetherian X] [CompactSpace X]
    (hdim : ∀ x : X, ringKrullDim (X.presheaf.stalk x) ≤ 1)
    {Z : Set X} (hZ : IsClosed Z) (hη : genericPoint X ∉ Z) : Z.Finite := by
  haveI : IsNoetherian X := {}
  suffices H : ∀ C : Closeds X, genericPoint X ∉ (C : Set X) → (C : Set X).Finite from
    H ⟨Z, hZ⟩ hη
  intro C
  induction C using WellFoundedLT.induction with
  | ind C ih =>
    intro hC
    by_cases hirr : IsPreirreducible (C : Set X)
    · rcases (C : Set X).eq_empty_or_nonempty with h | hne
      · rw [h]; exact Set.finite_empty
      · obtain ⟨w, hw⟩ := QuasiSober.sober ⟨hne, hirr⟩ C.isClosed
        have hwC : w ∈ (C : Set X) := hw.mem
        have hwη : w ≠ genericPoint X := fun h => hC (h ▸ hwC)
        have : (C : Set X) = {w} := by
          rw [← isGenericPoint_def.mp hw,
            (isClosed_singleton_of_ne_genericPoint hdim hwη).closure_eq]
        rw [this]; exact Set.finite_singleton w
    · rw [isPreirreducible_iff_isClosed_union_isClosed] at hirr
      push Not at hirr
      obtain ⟨z₁, z₂, hz₁, hz₂, hsub, h₁, h₂⟩ := hirr
      have lt₁ : C ⊓ ⟨z₁, hz₁⟩ < C := by
        refine lt_of_le_of_ne inf_le_left fun h => h₁ ?_
        have := congrArg (fun D : Closeds X => (D : Set X)) h
        simp only [Closeds.coe_inf, Closeds.coe_mk] at this
        rw [← this]; exact Set.inter_subset_right
      have lt₂ : C ⊓ ⟨z₂, hz₂⟩ < C := by
        refine lt_of_le_of_ne inf_le_left fun h => h₂ ?_
        have := congrArg (fun D : Closeds X => (D : Set X)) h
        simp only [Closeds.coe_inf, Closeds.coe_mk] at this
        rw [← this]; exact Set.inter_subset_right
      have f₁ := ih _ lt₁ (fun h => hC h.1)
      have f₂ := ih _ lt₂ (fun h => hC h.1)
      refine (f₁.union f₂).subset fun y hy => ?_
      rcases hsub hy with h | h
      · exact Or.inl ⟨hy, h⟩
      · exact Or.inr ⟨hy, h⟩

end S_AlgebraicGeometry_Scheme_finite_of_isClosed_of_genericPoint_notMem
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_finite_of_isClosed_of_genericPoint_notMem.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace

theorem AlgebraicGeometry.Scheme.finite_of_isClosed_of_genericPoint_notMem {X : Scheme.{u}} [IsIntegral X]
    [IsLocallyNoetherian X] [CompactSpace X]
    (hdim : ∀ x : X, ringKrullDim (X.presheaf.stalk x) ≤ 1)
    {Z : Set X} (hZ : IsClosed Z) (hη : genericPoint X ∉ Z) : Z.Finite := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_finite_of_isClosed_of_genericPoint_notMem.solution

end
