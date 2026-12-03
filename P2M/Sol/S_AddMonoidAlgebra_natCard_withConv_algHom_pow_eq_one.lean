import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidAlgebra_natCard_withConv_algHom_pow_eq_one

set_option autoImplicit false

open AddMonoidAlgebra WithConv

namespace SplitTorusTorsionCount

universe u v w

section Char

variable (k : Type u) [CommRing k] (M : Type v) [AddCommGroup M]
  (A : Type w) [CommRing A] [Algebra k A]

noncomputable def convEquivChar :
    WithConv (AddMonoidAlgebra k M →ₐ[k] A) ≃* (Multiplicative M →* A) where
  toEquiv := (WithConv.equiv _).trans (AddMonoidAlgebra.lift k A M).symm
  map_mul' φ ψ := by
    refine MonoidHom.ext fun x => ?_
    rw [MonoidHom.mul_apply]
    change (AddMonoidAlgebra.lift k A M).symm (φ * ψ).ofConv x =
      (AddMonoidAlgebra.lift k A M).symm φ.ofConv x * (AddMonoidAlgebra.lift k A M).symm ψ.ofConv x
    rw [AddMonoidAlgebra.lift_symm_apply, AddMonoidAlgebra.lift_symm_apply,
      AddMonoidAlgebra.lift_symm_apply, AlgHom.convMul_apply]
    erw [AddMonoidAlgebra.comul_single]
    simp

end Char

section Count

variable {M : Type v} [AddCommGroup M] {A : Type w} [CommRing A]

theorem char_ext {ι : Type*} (b : Module.Basis ι ℤ M) (ψ ψ' : Multiplicative M →* A)
    (h : ∀ i, ψ (Multiplicative.ofAdd (b i)) = ψ' (Multiplicative.ofAdd (b i))) : ψ = ψ' := by

  have key : (MonoidHom.toAdditiveRight ψ.toHomUnits).toIntLinearMap =
      (MonoidHom.toAdditiveRight ψ'.toHomUnits).toIntLinearMap := by
    refine b.ext fun i => ?_
    simp only [AddMonoidHom.coe_toIntLinearMap]
    change Additive.ofMul (ψ.toHomUnits (Multiplicative.ofAdd (b i))) =
      Additive.ofMul (ψ'.toHomUnits (Multiplicative.ofAdd (b i)))
    congr 1
    exact Units.ext (h i)
  refine MonoidHom.ext fun x => ?_
  have hx := LinearMap.congr_fun key (Multiplicative.toAdd x)
  simp only [AddMonoidHom.coe_toIntLinearMap] at hx
  have hx' : ψ.toHomUnits x = ψ'.toHomUnits x := Additive.ofMul.injective hx
  have := congrArg (fun u : Aˣ => (u : A)) hx'
  simpa using this

variable (M A)

theorem natCard_char_pow_eq_one [Module.Free ℤ M] [Module.Finite ℤ M]
    (m : ℕ) [NeZero m] [HasEnoughRootsOfUnity A m] :
    Nat.card {ψ : Multiplicative M →* A // ψ ^ m = 1} = m ^ Module.finrank ℤ M := by
  classical
  let ι := Module.Free.ChooseBasisIndex ℤ M
  let b : Module.Basis ι ℤ M := Module.Free.chooseBasis ℤ M
  haveI : Fintype ι := inferInstance

  have hpow : ∀ (ψ : Multiplicative M →* A) (x : Multiplicative M) (n : ℕ),
      (ψ ^ n) x = ψ x ^ n := fun ψ x n => MonoidHom.pow_apply ψ n x
  let F : {ψ : Multiplicative M →* A // ψ ^ m = 1} → (ι → rootsOfUnity m A) := fun ψ i =>
    ⟨ψ.1.toHomUnits (Multiplicative.ofAdd (b i)), by
      rw [mem_rootsOfUnity]
      ext
      rw [Units.val_pow_eq_pow_val, MonoidHom.coe_toHomUnits, ← hpow, ψ.2, Units.val_one,
        MonoidHom.one_apply]⟩
  have hF : ∀ ψ i, ((F ψ i : Aˣ) : A) = ψ.1 (Multiplicative.ofAdd (b i)) := fun ψ i => rfl

  have hinj : Function.Injective F := by
    intro ψ ψ' hψ
    apply Subtype.ext
    refine char_ext b _ _ fun i => ?_
    rw [← hF ψ i, ← hF ψ' i, hψ]

  have hsurj : Function.Surjective F := by
    intro ζ

    let θ : M →ₗ[ℤ] Additive Aˣ := b.constr ℤ fun i => Additive.ofMul (ζ i : Aˣ)
    have hθb : ∀ i, θ (b i) = Additive.ofMul (ζ i : Aˣ) := fun i => by
      simp [θ]
    let χ : Multiplicative M →* Aˣ := AddMonoidHom.toMultiplicativeLeft θ.toAddMonoidHom
    let ψ : Multiplicative M →* A := (Units.coeHom A).comp χ
    have hψ : ∀ x : M, ψ (Multiplicative.ofAdd x) = ((Additive.toMul (θ x) : Aˣ) : A) :=
      fun x => rfl

    have hmθ : (m : ℤ) • θ = 0 := by
      refine b.ext fun i => ?_
      rw [LinearMap.smul_apply, hθb, LinearMap.zero_apply]
      have hζ : ((ζ i : Aˣ)) ^ m = 1 := (mem_rootsOfUnity _ _).1 (ζ i).2
      change Additive.ofMul ((ζ i : Aˣ) ^ (m : ℤ)) = Additive.ofMul 1
      rw [zpow_natCast, hζ]
    have hψm : ψ ^ m = 1 := by
      refine MonoidHom.ext fun x => ?_
      rw [hpow, MonoidHom.one_apply]
      have hx := LinearMap.congr_fun hmθ (Multiplicative.toAdd x)
      rw [LinearMap.smul_apply, LinearMap.zero_apply] at hx
      have hx' : (Additive.toMul (θ (Multiplicative.toAdd x)) : Aˣ) ^ (m : ℤ) = 1 :=
        congrArg Additive.toMul hx
      rw [zpow_natCast] at hx'
      have := congrArg (fun u : Aˣ => (u : A)) hx'
      simp [Units.val_pow_eq_pow_val] at this
      exact this
    refine ⟨⟨ψ, hψm⟩, funext fun i => ?_⟩
    apply Subtype.ext
    apply Units.ext
    rw [hF]
    change ψ (Multiplicative.ofAdd (b i)) = _
    rw [hψ, hθb]
    rfl

  rw [Nat.card_eq_of_bijective F ⟨hinj, hsurj⟩, Nat.card_pi, Finset.prod_const, Finset.card_univ,
    HasEnoughRootsOfUnity.natCard_rootsOfUnity A m, Module.finrank_eq_card_basis b]

end Count

theorem main
    (k : Type u) [CommRing k] (M : Type v) [AddCommGroup M] [Module.Free ℤ M] [Module.Finite ℤ M]
    (A : Type w) [CommRing A] [Algebra k A]
    (m : ℕ) [NeZero m] [HasEnoughRootsOfUnity A m] :
    Nat.card {φ : WithConv (AddMonoidAlgebra k M →ₐ[k] A) // φ ^ m = 1} =
      m ^ Module.finrank ℤ M := by
  let e := convEquivChar k M A
  have he : {φ : WithConv (AddMonoidAlgebra k M →ₐ[k] A) // φ ^ m = 1} ≃
      {ψ : Multiplicative M →* A // ψ ^ m = 1} :=
    e.toEquiv.subtypeEquiv fun φ => by
      change φ ^ m = 1 ↔ e φ ^ m = 1
      rw [← map_pow, e.map_eq_one_iff]
  rw [Nat.card_congr he, natCard_char_pow_eq_one M A m]

end SplitTorusTorsionCount

universe u v w

theorem solution
    (k : Type u) [CommRing k] (M : Type v) [AddCommGroup M] [Module.Free ℤ M] [Module.Finite ℤ M]
    (A : Type w) [CommRing A] [Algebra k A]
    (m : ℕ) [NeZero m] [HasEnoughRootsOfUnity A m] :
    Nat.card {φ : WithConv (AddMonoidAlgebra k M →ₐ[k] A) // φ ^ m = 1} =
      m ^ Module.finrank ℤ M :=
  SplitTorusTorsionCount.main k M A m

end S_AddMonoidAlgebra_natCard_withConv_algHom_pow_eq_one
end P2MW

-- merged from Theorems/Thm_AddMonoidAlgebra_natCard_withConv_algHom_pow_eq_one.lean
section
set_option autoImplicit false

universe u v w

theorem AddMonoidAlgebra.natCard_withConv_algHom_pow_eq_one
    (k : Type u) [CommRing k] (M : Type v) [AddCommGroup M] [Module.Free ℤ M] [Module.Finite ℤ M]
    (A : Type w) [CommRing A] [Algebra k A]
    (m : ℕ) [NeZero m] [HasEnoughRootsOfUnity A m] :
    Nat.card {φ : WithConv (AddMonoidAlgebra k M →ₐ[k] A) // φ ^ m = 1} =
      m ^ Module.finrank ℤ M := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidAlgebra_natCard_withConv_algHom_pow_eq_one.solution

end
