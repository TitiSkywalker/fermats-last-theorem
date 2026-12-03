import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.IntegralClosure.GoingDown
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.Algebra.Ideal
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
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

namespace P2MW.S_ValuationSubring_exists_ringHom_comp_eq_of_moduleFinite_of_flat

set_option autoImplicit false

noncomputable section

namespace ValuationSubring
p2m_export "ValuationSubring" "comap mem_comap algebraMap_apply ext mk algebra valuation"
p2m_open "ValuationSubring"
namespace LiftFlatPoint

open TensorProduct

variable {R : Type*} [CommRing R]
variable {B : Type*} [CommRing B] [Algebra R B]
variable {K : Type*} [Field K] (O : ValuationSubring K)
variable {k : Type*} [Field k]

theorem ker_eq_maximalIdeal (π : O →+* k) (hπ : Function.Surjective π) :
    RingHom.ker π = IsLocalRing.maximalIdeal O :=
  IsLocalRing.eq_maximalIdeal (RingHom.ker_isMaximal_of_surjective π hπ)

theorem algebraMap_surjective_of_isIntegral [IsAlgClosed K] {D : Type*} [CommRing D] [IsDomain D]
    [Algebra O D] [FaithfulSMul O D] [Algebra.IsIntegral O D] :
    Function.Surjective (algebraMap O D) := by
  haveI : FaithfulSMul O K := (faithfulSMul_iff_algebraMap_injective O K).mpr Subtype.val_injective
  haveI : Algebra.IsAlgebraic O D := Algebra.IsIntegral.isAlgebraic

  let f : D →ₐ[O] K := IsAlgClosed.lift
  have hf : Function.Injective f := by
    rw [injective_iff_map_eq_zero]
    intro d hd
    have hker : (RingHom.ker f.toRingHom).comap (algebraMap O D) = ⊥ := by
      ext x
      simp only [Ideal.mem_comap, RingHom.mem_ker, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom,
        AlgHom.commutes, Ideal.mem_bot]
      exact ⟨fun h => by exact_mod_cast (map_eq_zero_iff _ Subtype.val_injective).mp h,
        fun h => by simp [h]⟩
    haveI : (RingHom.ker f.toRingHom).IsPrime := RingHom.ker_isPrime _
    have hbot := Ideal.eq_bot_of_comap_eq_bot (R := O) hker
    have hmem : d ∈ RingHom.ker f.toRingHom := hd
    rw [hbot, Ideal.mem_bot] at hmem
    exact hmem

  intro d
  have hint : IsIntegral O (f d) := (Algebra.IsIntegral.isIntegral d).map f
  obtain ⟨o, ho⟩ := (IsIntegrallyClosed.isIntegral_iff (R := O) (K := K)).mp hint
  refine ⟨o, hf ?_⟩
  rw [AlgHom.commutes, ho]

variable [IsAlgClosed K] [Algebra R O] [Module.Finite R B] [Module.Flat R B]

theorem exists_ringHom_comp_eq (π : O →+* k) (hπ : Function.Surjective π) (φ₀ : B →+* k)
    (hcomp : φ₀.comp (algebraMap R B) = π.comp (algebraMap R O)) :
    ∃ φ : B →+* O, φ.comp (algebraMap R B) = algebraMap R O ∧ π.comp φ = φ₀ := by
  classical

  letI : Algebra O k := π.toAlgebra
  letI : Algebra R k := (π.comp (algebraMap R O)).toAlgebra
  haveI : IsScalarTower R O k := IsScalarTower.of_algebraMap_eq (fun _ => rfl)

  let g : B →ₐ[R] k :=
    { toRingHom := φ₀
      commutes' := fun r => by
        change φ₀ (algebraMap R B r) = π (algebraMap R O r)
        exact congrArg (fun h : R →+* k => h r) hcomp }

  let ψ₀ : (O ⊗[R] B) →ₐ[O] k :=
    Algebra.TensorProduct.lift (Algebra.ofId O k) g (fun _ _ => Commute.all _ _)
  let 𝔪 : Ideal (O ⊗[R] B) := RingHom.ker ψ₀
  haveI h𝔪 : 𝔪.IsPrime := RingHom.ker_isPrime _
  have hunder : 𝔪.under O = IsLocalRing.maximalIdeal O := by
    rw [← ker_eq_maximalIdeal O π hπ]
    ext x
    simp only [Ideal.under, Ideal.mem_comap, RingHom.mem_ker, 𝔪]
    rw [show ψ₀ (algebraMap O (O ⊗[R] B) x) = π x from ψ₀.commutes x]
  haveI : 𝔪.LiesOver (IsLocalRing.maximalIdeal O) := ⟨hunder.symm⟩

  obtain ⟨P, hP𝔪, hP, hPover⟩ :=
    Ideal.exists_ideal_le_liesOver_of_le (p := (⊥ : Ideal O)) (q := IsLocalRing.maximalIdeal O) 𝔪
      bot_le

  let D := (O ⊗[R] B) ⧸ P
  have hinj : Function.Injective (algebraMap O D) := by
    rw [injective_iff_map_eq_zero]
    intro o ho
    have : o ∈ P.under O := by
      rw [Ideal.under, Ideal.mem_comap, ← Ideal.Quotient.eq_zero_iff_mem]
      exact ho
    rwa [← hPover.over, Ideal.mem_bot] at this
  haveI : FaithfulSMul O D := (faithfulSMul_iff_algebraMap_injective O D).mpr hinj
  haveI : Module.Finite O D :=
    Module.Finite.of_surjective (Ideal.Quotient.mkₐ O P).toLinearMap Ideal.Quotient.mk_surjective
  haveI : Algebra.IsIntegral O D := inferInstance
  have hsurj : Function.Surjective (algebraMap O D) := algebraMap_surjective_of_isIntegral O

  let e : O ≃+* D := RingEquiv.ofBijective (algebraMap O D) ⟨hinj, hsurj⟩

  let φ : B →+* O :=
    (e.symm : D →+* O).comp ((Ideal.Quotient.mk P).comp
      (Algebra.TensorProduct.includeRight (R := R) (A := O) (B := B)).toRingHom)
  have hφ : ∀ b : B, algebraMap O D (φ b) = Ideal.Quotient.mk P ((1 : O) ⊗ₜ[R] b) := by
    intro b
    change e (e.symm _) = _
    rw [RingEquiv.apply_symm_apply]
    rfl
  refine ⟨φ, ?_, ?_⟩
  ·
    refine RingHom.ext fun r => ?_
    apply hinj
    rw [RingHom.comp_apply, hφ]
    change Ideal.Quotient.mk P (Algebra.TensorProduct.includeRight (algebraMap R B r)) =
      Ideal.Quotient.mk P (algebraMap O (O ⊗[R] B) (algebraMap R O r))
    rw [AlgHom.commutes, ← IsScalarTower.algebraMap_apply]
  ·
    refine RingHom.ext fun b => ?_
    rw [RingHom.comp_apply]
    have hmemP : (1 : O) ⊗ₜ[R] b - algebraMap O (O ⊗[R] B) (φ b) ∈ P := by
      rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero, ← hφ b]
      rfl
    have hmem𝔪 : (1 : O) ⊗ₜ[R] b - algebraMap O (O ⊗[R] B) (φ b) ∈ 𝔪 := hP𝔪 hmemP
    have h1 : ψ₀ ((1 : O) ⊗ₜ[R] b) = φ₀ b := by
      change Algebra.TensorProduct.lift _ _ _ _ = _
      rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
      rfl
    have h2 : ψ₀ (algebraMap O (O ⊗[R] B) (φ b)) = π (φ b) := ψ₀.commutes (φ b)
    have h3 : ψ₀ ((1 : O) ⊗ₜ[R] b - algebraMap O (O ⊗[R] B) (φ b)) = 0 := hmem𝔪
    rw [map_sub, h1, h2, sub_eq_zero] at h3
    exact h3.symm

end LiftFlatPoint
end ValuationSubring

end

theorem solution
    {R : Type*} [CommRing R] {B : Type*} [CommRing B] [Algebra R B]
    [Module.Finite R B] [Module.Flat R B]
    {K : Type*} [Field K] [IsAlgClosed K] (O : ValuationSubring K) [Algebra R ↥O]
    {k : Type*} [Field k] (π : ↥O →+* k) (hπ : Function.Surjective π)
    (φ₀ : B →+* k) (hcomp : φ₀.comp (algebraMap R B) = π.comp (algebraMap R ↥O)) :
    ∃ φ : B →+* ↥O, φ.comp (algebraMap R B) = algebraMap R ↥O ∧ π.comp φ = φ₀ :=
  ValuationSubring.LiftFlatPoint.exists_ringHom_comp_eq O π hπ φ₀ hcomp

end S_ValuationSubring_exists_ringHom_comp_eq_of_moduleFinite_of_flat
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_ringHom_comp_eq_of_moduleFinite_of_flat.lean
section
theorem ValuationSubring.exists_ringHom_comp_eq_of_moduleFinite_of_flat
    {R : Type*} [CommRing R] {B : Type*} [CommRing B] [Algebra R B]
    [Module.Finite R B] [Module.Flat R B]
    {K : Type*} [Field K] [IsAlgClosed K] (O : ValuationSubring K) [Algebra R ↥O]
    {k : Type*} [Field k] (π : ↥O →+* k) (hπ : Function.Surjective π)
    (φ₀ : B →+* k) (hcomp : φ₀.comp (algebraMap R B) = π.comp (algebraMap R ↥O)) :
    ∃ φ : B →+* ↥O, φ.comp (algebraMap R B) = algebraMap R ↥O ∧ π.comp φ = φ₀ := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_ringHom_comp_eq_of_moduleFinite_of_flat.solution

end
