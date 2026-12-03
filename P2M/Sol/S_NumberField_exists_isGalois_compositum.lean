import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_exists_isGalois_compositum

set_option autoImplicit false

theorem solution
    (E F L : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Field L] [NumberField L]
    [Algebra E F] [Algebra E L] [IsGalois E F] [IsGalois E L] :
    ∃ (N : Type) (_ : Field N) (_ : NumberField N) (_ : Algebra E N) (_ : Algebra F N) (_ : Algebra L N)
      (_ : IsScalarTower E F N) (_ : IsScalarTower E L N),
      IsGalois E N ∧
      ∀ σ : N ≃ₐ[E] N, (∀ x : F, σ (algebraMap F N x) = algebraMap F N x) →
        (∀ y : L, σ (algebraMap L N y) = algebraMap L N y) → σ = 1 := by
  classical

  haveI : Module.Finite E F := Module.Finite.of_restrictScalars_finite ℚ E F
  haveI : Module.Finite E L := Module.Finite.of_restrictScalars_finite ℚ E L

  let Ω : Type := AlgebraicClosure E
  let φ : F →ₐ[E] Ω := IsAlgClosed.lift
  let ψ : L →ₐ[E] Ω := IsAlgClosed.lift
  let K₁ : IntermediateField E Ω := φ.fieldRange
  let K₂ : IntermediateField E Ω := ψ.fieldRange
  let S : IntermediateField E Ω := K₁ ⊔ K₂

  let ι₁ : F →ₐ[E] ↥K₁ := φ.codRestrict K₁.toSubalgebra (fun x => AlgHom.mem_fieldRange.mpr ⟨x, rfl⟩)
  let ι₂ : L →ₐ[E] ↥K₂ := ψ.codRestrict K₂.toSubalgebra (fun x => AlgHom.mem_fieldRange.mpr ⟨x, rfl⟩)
  have hι₁ : Function.Bijective ι₁ := by
    refine ⟨fun a b h => φ.injective (congrArg Subtype.val h), fun y => ?_⟩
    obtain ⟨x, hx⟩ := AlgHom.mem_fieldRange.mp y.2
    exact ⟨x, Subtype.ext hx⟩
  have hι₂ : Function.Bijective ι₂ := by
    refine ⟨fun a b h => ψ.injective (congrArg Subtype.val h), fun y => ?_⟩
    obtain ⟨x, hx⟩ := AlgHom.mem_fieldRange.mp y.2
    exact ⟨x, Subtype.ext hx⟩
  haveI : IsGalois E ↥K₁ := IsGalois.of_algEquiv (AlgEquiv.ofBijective ι₁ hι₁)
  haveI : IsGalois E ↥K₂ := IsGalois.of_algEquiv (AlgEquiv.ofBijective ι₂ hι₂)
  haveI : FiniteDimensional E ↥K₁ := (AlgEquiv.ofBijective ι₁ hι₁).toLinearEquiv.finiteDimensional
  haveI : FiniteDimensional E ↥K₂ := (AlgEquiv.ofBijective ι₂ hι₂).toLinearEquiv.finiteDimensional
  haveI : FiniteDimensional E ↥S := IntermediateField.finiteDimensional_sup K₁ K₂
  haveI : IsGalois E ↥S := inferInstance
  haveI : NumberField ↥S := NumberField.of_module_finite E ↥S

  let jF : F →ₐ[E] ↥S := (IntermediateField.inclusion le_sup_left).comp ι₁
  let jL : L →ₐ[E] ↥S := (IntermediateField.inclusion le_sup_right).comp ι₂
  letI algF : Algebra F ↥S := jF.toRingHom.toAlgebra
  letI algL : Algebra L ↥S := jL.toRingHom.toAlgebra
  haveI tF : IsScalarTower E F ↥S := IsScalarTower.of_algebraMap_eq fun x => (jF.commutes x).symm
  haveI tL : IsScalarTower E L ↥S := IsScalarTower.of_algebraMap_eq fun x => (jL.commutes x).symm
  refine ⟨↥S, inferInstance, inferInstance, inferInstance, algF, algL, tF, tL, inferInstance, ?_⟩

  intro σ hF hL
  have h1 : ∀ (z : Ω) (hz : z ∈ S), σ ⟨z, hz⟩ = ⟨z, hz⟩ →
      z ∈ IntermediateField.lift (IntermediateField.fixedField (Subgroup.zpowers σ)) := by
    intro z hz h
    refine (IntermediateField.mem_lift ⟨z, hz⟩).mpr ((IntermediateField.mem_fixedField_iff _ _).mpr ?_)
    intro f hf
    have hσ : σ ∈ MulAction.stabilizer (↥S ≃ₐ[E] ↥S) (⟨z, hz⟩ : ↥S) := h
    exact Subgroup.zpowers_le.mpr hσ hf
  have key : IntermediateField.lift (IntermediateField.fixedField (Subgroup.zpowers σ)) = S := by
    apply le_antisymm (IntermediateField.lift_le _)
    refine sup_le ?_ ?_
    · intro z hz
      obtain ⟨x, rfl⟩ := AlgHom.mem_fieldRange.mp hz
      exact h1 _ (le_sup_left (b := K₂) hz) (hF x)
    · intro z hz
      obtain ⟨y, rfl⟩ := AlgHom.mem_fieldRange.mp hz
      exact h1 _ (le_sup_right (a := K₁) hz) (hL y)
  have hFix : IntermediateField.fixedField (Subgroup.zpowers σ) = ⊤ :=
    IntermediateField.lift_injective S (by rw [key, IntermediateField.lift_top])
  have hbot : Subgroup.zpowers σ = ⊥ := by
    rw [← IntermediateField.fixingSubgroup_fixedField (Subgroup.zpowers σ), hFix,
      IntermediateField.fixingSubgroup_top]
  exact Subgroup.zpowers_eq_bot.mp hbot

end S_NumberField_exists_isGalois_compositum
end P2MW

-- merged from Theorems/Thm_NumberField_exists_isGalois_compositum.lean
section
set_option autoImplicit false

theorem NumberField.exists_isGalois_compositum
    (E F L : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Field L] [NumberField L]
    [Algebra E F] [Algebra E L] [IsGalois E F] [IsGalois E L] :
    ∃ (N : Type) (_ : Field N) (_ : NumberField N) (_ : Algebra E N) (_ : Algebra F N) (_ : Algebra L N)
      (_ : IsScalarTower E F N) (_ : IsScalarTower E L N),
      IsGalois E N ∧
      ∀ σ : N ≃ₐ[E] N, (∀ x : F, σ (algebraMap F N x) = algebraMap F N x) →
        (∀ y : L, σ (algebraMap L N y) = algebraMap L N y) → σ = 1 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_exists_isGalois_compositum.solution

end
