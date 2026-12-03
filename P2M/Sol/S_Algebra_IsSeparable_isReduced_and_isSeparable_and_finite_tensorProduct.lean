import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_Algebra_IsSeparable_isReduced_and_isSeparable_and_finite_tensorProduct

set_option autoImplicit false

open scoped TensorProduct
open Polynomial

theorem Ws44.SepBC.isSeparable_of_finite_of_isReduced_of_formallyUnramified
    (E A : Type*) [Field E] [CommRing A] [Algebra E A] [Module.Finite E A] [IsReduced A]
    [Algebra.FormallyUnramified E A] : Algebra.IsSeparable E A := by
  classical
  haveI : IsArtinianRing A := IsArtinianRing.of_finite E A
  rw [Algebra.isSeparable_iff]
  intro x
  refine ⟨IsIntegral.of_finite E x, ?_⟩
  have hMfin : {I : Ideal A | I.IsMaximal}.Finite := IsArtinianRing.setOf_isMaximal_finite A
  let p : Ideal A → E[X] := fun I => minpoly E (Ideal.Quotient.mkₐ E I x)
  let s : Finset E[X] := hMfin.toFinset.image p
  have hp : ∀ I : Ideal A, I.IsMaximal → (p I).Monic ∧ Irreducible (p I) ∧ (p I).Separable := by
    intro I hI
    haveI : I.IsMaximal := hI
    letI : Field (A ⧸ I) := Ideal.Quotient.field I
    haveI : Algebra.IsSeparable E (A ⧸ I) :=
      (Algebra.FormallyUnramified.iff_isSeparable E (A ⧸ I)).mp inferInstance
    have hint : IsIntegral E (Ideal.Quotient.mkₐ E I x) := IsIntegral.of_finite E _
    exact ⟨minpoly.monic hint, minpoly.irreducible hint, Algebra.IsSeparable.isSeparable E _⟩
  have hs : ∀ q ∈ s, q.Monic ∧ Irreducible q ∧ q.Separable := by
    intro q hq
    obtain ⟨I, hI, rfl⟩ := Finset.mem_image.mp hq
    exact hp I (hMfin.mem_toFinset.mp hI)
  let P : E[X] := ∏ q ∈ s, q
  have hPsep : P.Separable := by
    apply Polynomial.separable_prod'
    · intro q₁ h₁ q₂ h₂ hne
      obtain ⟨hm₁, hi₁, -⟩ := hs q₁ h₁
      obtain ⟨hm₂, hi₂, -⟩ := hs q₂ h₂
      rw [hi₁.coprime_iff_not_dvd]
      intro hdvd
      exact hne (Polynomial.eq_of_monic_of_associated hm₁ hm₂ (hi₁.associated_of_dvd hi₂ hdvd))
    · intro q hq
      exact (hs q hq).2.2
  have hdvdAll : ∀ I : Ideal A, I.IsMaximal → p I ∣ P := fun I hI =>
    Finset.dvd_prod_of_mem _ (Finset.mem_image.mpr ⟨I, hMfin.mem_toFinset.mpr hI, rfl⟩)
  clear_value P
  have hmem : ∀ I : Ideal A, I.IsMaximal → aeval x P ∈ I := by
    intro I hI
    have h2 : aeval (Ideal.Quotient.mkₐ E I x) P = 0 :=
      Polynomial.aeval_eq_zero_of_dvd_aeval_eq_zero (hdvdAll I hI) (minpoly.aeval E _)
    rw [Polynomial.aeval_algHom_apply, Ideal.Quotient.mkₐ_eq_mk] at h2
    exact Ideal.Quotient.eq_zero_iff_mem.mp h2
  have hjac : aeval x P ∈ (⊥ : Ideal A).jacobson := by
    rw [Ideal.jacobson, Ideal.mem_sInf]
    intro J hJ
    exact hmem J hJ.2
  have hnil : IsNilpotent (aeval x P) := by
    obtain ⟨n, hn⟩ := IsArtinianRing.isNilpotent_jacobson_bot (R := A)
    refine ⟨n, ?_⟩
    have : aeval x P ^ n ∈ (⊥ : Ideal A).jacobson ^ n := Ideal.pow_mem_pow hjac n
    rw [hn] at this
    simpa using this
  exact hPsep.of_dvd (minpoly.dvd E x hnil.eq_zero)

theorem solution
    (K₁ K E : Type*) [Field K₁] [Field K] [Field E] [Algebra K₁ K] [Algebra K₁ E]
    [FiniteDimensional K₁ K] [Algebra.IsSeparable K₁ K] :
    IsReduced (E ⊗[K₁] K) ∧ Algebra.IsSeparable E (E ⊗[K₁] K) ∧ Module.Finite E (E ⊗[K₁] K) := by
  haveI : Algebra.FormallyUnramified K₁ K := Algebra.FormallyUnramified.of_isSeparable K₁ K
  haveI hred : IsReduced (E ⊗[K₁] K) := Algebra.FormallyUnramified.isReduced_of_field E (E ⊗[K₁] K)
  exact ⟨hred, Ws44.SepBC.isSeparable_of_finite_of_isReduced_of_formallyUnramified E (E ⊗[K₁] K),
    inferInstance⟩

end S_Algebra_IsSeparable_isReduced_and_isSeparable_and_finite_tensorProduct
end P2MW

-- merged from Theorems/Thm_Algebra_IsSeparable_isReduced_and_isSeparable_and_finite_tensorProduct.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.IsSeparable.isReduced_and_isSeparable_and_finite_tensorProduct
    (K₁ K E : Type*) [Field K₁] [Field K] [Field E] [Algebra K₁ K] [Algebra K₁ E]
    [FiniteDimensional K₁ K] [Algebra.IsSeparable K₁ K] :
    IsReduced (E ⊗[K₁] K) ∧ Algebra.IsSeparable E (E ⊗[K₁] K) ∧ Module.Finite E (E ⊗[K₁] K) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsSeparable_isReduced_and_isSeparable_and_finite_tensorProduct.solution

end
