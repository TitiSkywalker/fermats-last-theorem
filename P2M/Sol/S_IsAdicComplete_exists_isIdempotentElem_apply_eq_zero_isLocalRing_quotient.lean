import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.AdicCompletion.Noetherian
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_Algebra_finite_maximalSpectrum_and_bijective_localization_of_module_finite_univ
namespace P2MW.S_IsAdicComplete_exists_isIdempotentElem_apply_eq_zero_isLocalRing_quotient

set_option autoImplicit false

universe u v

namespace E89C1
open IsLocalRing

theorem main {R : Type u} [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    {S : Type v} [CommRing S] [Algebra R S] [Module.Finite R S] (φ : S →ₐ[R] R) :
    ∃ e : S, IsIdempotentElem e ∧ φ e = 0 ∧ IsLocalRing (S ⧸ Ideal.span ({e} : Set S)) := by
  classical
  obtain ⟨hfin, hbij, -, -⟩ :=
    Algebra.finite_maximalSpectrum_and_bijective_localization_of_module_finite_univ (𝒪 := R) S
  haveI := hfin

  let Ψ : S →+* (Π I : MaximalSpectrum S, Localization.AtPrime I.asIdeal) :=
    RingHom.pi fun I : MaximalSpectrum S => algebraMap S (Localization.AtPrime I.asIdeal)
  let E : S ≃+* (Π I : MaximalSpectrum S, Localization.AtPrime I.asIdeal) :=
    RingEquiv.ofBijective Ψ hbij
  have hE : ∀ (x : S) (I : MaximalSpectrum S), E x I = algebraMap S (Localization.AtPrime I.asIdeal) x :=
    fun x I => rfl

  have hφ : Function.Surjective φ := fun r => ⟨algebraMap R S r, AlgHom.commutes φ r⟩
  let 𝔪₀ : Ideal S := (maximalIdeal R).comap φ
  haveI h𝔪₀ : 𝔪₀.IsMaximal := Ideal.comap_isMaximal_of_surjective (φ : S →+* R) hφ
  let I₀ : MaximalSpectrum S := ⟨𝔪₀, h𝔪₀⟩

  let ind : Π I : MaximalSpectrum S, Localization.AtPrime I.asIdeal :=
    fun I => if I = I₀ then 0 else 1
  have hind : IsIdempotentElem ind := by
    funext I
    by_cases h : I = I₀ <;> simp [ind, h]
  let e : S := E.symm ind
  have hEe : E e = ind := E.apply_symm_apply ind
  have he : IsIdempotentElem e := by
    apply E.injective
    rw [map_mul, hEe]
    exact hind

  have he0 : algebraMap S (Localization.AtPrime 𝔪₀) e = 0 := by
    have := congrFun hEe I₀
    rw [hE] at this
    simpa [ind] using this
  have hφe : φ e = 0 := by
    rw [IsLocalization.map_eq_zero_iff 𝔪₀.primeCompl] at he0
    obtain ⟨⟨s, hs⟩, hse⟩ := he0
    have hs' : φ s ∉ maximalIdeal R := hs
    have hu : IsUnit (φ s) := by
      by_contra h
      exact hs' h
    have : φ s * φ e = 0 := by rw [← map_mul]; simpa using congrArg φ hse
    exact (hu.mul_right_eq_zero).mp this

  let q : S →+* Localization.AtPrime 𝔪₀ := algebraMap S (Localization.AtPrime 𝔪₀)
  have hq : Function.Surjective q := by
    intro t
    refine ⟨E.symm (Function.update ind I₀ t), ?_⟩
    have := congrFun (E.apply_symm_apply (Function.update ind I₀ t)) I₀
    rw [hE] at this
    simpa using this
  have hker : RingHom.ker q = Ideal.span ({e} : Set S) := by
    ext x
    rw [RingHom.mem_ker, Ideal.mem_span_singleton']
    constructor
    · intro hx
      refine ⟨x, ?_⟩
      apply E.injective
      rw [map_mul, hEe]
      funext I
      by_cases h : I = I₀
      · subst h
        simp only [Pi.mul_apply, ind, if_true, mul_zero]
        rw [hE]
        exact hx.symm
      · simp [ind, h]
    · rintro ⟨y, rfl⟩
      rw [map_mul]
      change q y * algebraMap S (Localization.AtPrime 𝔪₀) e = 0
      rw [he0, mul_zero]
  let F : (S ⧸ Ideal.span ({e} : Set S)) ≃+* Localization.AtPrime 𝔪₀ :=
    (Ideal.quotEquivOfEq hker.symm).trans (RingHom.quotientKerEquivOfSurjective hq)
  haveI : Nontrivial (S ⧸ Ideal.span ({e} : Set S)) := F.symm.injective.nontrivial
  have hloc : IsLocalRing (S ⧸ Ideal.span ({e} : Set S)) :=
    IsLocalRing.of_surjective' F.symm.toRingHom F.symm.surjective
  exact ⟨e, he, hφe, hloc⟩

end E89C1

theorem solution
    {R : Type u} [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    {S : Type v} [CommRing S] [Algebra R S] [Module.Finite R S] (φ : S →ₐ[R] R) :
    ∃ e : S, IsIdempotentElem e ∧ φ e = 0 ∧ IsLocalRing (S ⧸ Ideal.span ({e} : Set S)) :=
  E89C1.main φ
